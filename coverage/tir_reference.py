"""Interpret the logical TIR operations used by the CPU boundary fixtures.

Build closures from TVM nodes once. Never execute TVMScript, use the generated
MLIR, or select semantics by kernel name. Unimplemented operations raise.
"""
import operator

import ml_dtypes  # Registers the NumPy bfloat16 dtype.
import numpy as np


class Unsupported(ValueError):
    pass


def require(condition, message):
    if not condition:
        raise Unsupported(message)


def dimensions(nodes):
    require(all(type(n).__name__ == "IntImm" for n in nodes), "dynamic shape")
    return tuple(int(n) for n in nodes)


class Memory:
    def __init__(self, value, initialized, external=False):
        self.pending = set()
        self.external = external
        self.input = initialized and external
        self.lane_active = False
        self.data = value
        self.valid = np.full(value.shape, initialized, dtype=bool)

    def inside(self, index):
        return len(index) == self.data.ndim and all(
            0 <= n < size for n, size in zip(index, self.data.shape)
        )

    def read(self, index):
        if self.lane_active and not self.input:
            raise Unsupported("explicit lane reads from an output")
        if index in self.pending or not self.inside(index) or not self.valid[index]:
            raise ValueError(f"invalid TIR read at {index} in {self.data.shape}")
        return self.data[index]

    def write(self, index, value):
        if index in self.pending or not self.inside(index):
            raise ValueError(f"out-of-bounds TIR write at {index} in {self.data.shape}")
        if self.input:
            raise ValueError("TIR wrote an input")
        if self.lane_active and self.valid[index]:
            raise Unsupported("overlapping explicit-lane writes")
        self.data[index] = value
        self.valid[index] = True


def expression(node):
    kind = type(node).__name__
    if kind in ("IntImm", "FloatImm"):
        value = np.dtype(str(node.dtype)).type(node.value)
        return lambda env: value
    if kind == "Cast":
        source = expression(node.value)
        dtype = np.dtype(str(node.dtype)).type
        return lambda env: dtype(source(env))
    if kind == "Var":
        return lambda env: env[node]
    if kind == "BufferLoad":
        buffer = node.buffer
        indices = indices_of(node.indices)
        return lambda env: env[buffer].read(indices(env))
    binary = {"Add": operator.add, "Sub": operator.sub, "Mul": operator.mul,
              "Div": operator.truediv, "LT": operator.lt, "EQ": operator.eq, "Min": np.minimum, "Max": np.maximum, "And": operator.and_}
    if kind in binary:
        left, right, op = expression(node.a), expression(node.b), binary[kind]
        dtype = np.dtype(str(node.dtype)).type
        return lambda env: dtype(op(left(env), right(env)))
    if kind == "Call":
        args = [expression(a) for a in node.args]
        name = node.op.name
        if name == "tir.if_then_else":
            cond, yes, no = args
            return lambda env: yes(env) if cond(env) else no(env)
        if name == "tir.bitwise_and":
            return lambda env: args[0](env) & args[1](env)
        if name in ("tir.sqrt", "tir.fabs"):
            op = {"tir.sqrt":np.sqrt, "tir.fabs":np.abs}[name]
            return lambda env: op(args[0](env))
        if name == "tir.copysign":
            return lambda env: np.copysign(args[0](env), args[1](env))
        if name == "tir.sigmoid":
            return lambda env: np.float32(1)/(np.float32(1)+np.exp(-args[0](env)))
        if name == "tir.rsqrt":
            return lambda env: np.float32(1) / np.sqrt(args[0](env))
        if name == "tir.exp2":
            return lambda env: np.exp2(args[0](env))
        raise Unsupported(name)
    raise Unsupported(kind)


def indices_of(nodes):
    exprs = [expression(n) for n in nodes]
    return lambda env: tuple(int(e(env)) for e in exprs)


def region(node, expected_access):
    require(node.op.name == "tl.tileop.region", "expected region")
    load, access, *sizes = node.args
    require(type(load).__name__ == "BufferLoad" and int(access) == expected_access,
            "unexpected region base or access")
    start = indices_of(load.indices)
    shape = dimensions(sizes)
    require(len(shape) == len(load.indices), "region rank mismatch")
    return lambda env: (env[load.buffer], start(env), shape)


def offset(base, delta):
    return tuple(a + b for a, b in zip(base, delta, strict=True))


def tile_operation(call):
    name, args = call.op.name, list(call.args)
    require(not getattr(call, "annotations", {}), f"annotated {name}")
    if name == "tl.tileop.copy":
        src, dst = region(args[0], 1), region(args[1], 2)
        require(len(args) == 2, "extended copy")
        def copy(env):
            a, start, shape = src(env)
            b, target, extent = dst(env)
            require(shape == extent and a is not b, "reshaped or aliased copy")
            for pos in np.ndindex(shape):
                i, j = offset(start, pos), offset(target, pos)
                if b.inside(j):
                    b.write(j, a.read(i) if a.inside(i) else 0)
        return copy
    if name == "tl.tileop.fill":
        target, value = region(args[0], 2), expression(args[1])
        def fill(env):
            mem, base, shape = target(env)
            for pos in np.ndindex(shape):
                mem.write(offset(base, pos), value(env))
        return fill
    if name == "tl.tileop.gemm_py":
        a, b, c = [region(arg, access) for arg, access in zip(args[:3], [1, 1, 3])]
        ta, tb, m, n, k, _policy, clear, sa, sb, oa, ob, pack, wait, barrier, cy, cx = dimensions(args[3:])
        require((sa, sb, oa, ob, pack, wait, barrier, cy, cx) ==
                (m if ta else k, k if tb else n, 0, 0, 1, 0, 0, 0, 0),
                "non-dense or packed GEMM")
        def gemm(env):
            left, la, ls = a(env)
            right, rb, rs = b(env)
            out, oc, os = c(env)
            require(ls == ((k,m) if ta else (m,k)) and rs == ((n,k) if tb else (k,n))
                    and os == (m,n), "GEMM region shape")
            require(left.data.dtype == right.data.dtype == np.float16
                    and out.data.dtype == np.float32, "GEMM precision")
            for i, j in np.ndindex(m, n):
                dst = offset(oc, (i,j))
                acc = np.float32(0) if clear else out.read(dst)
                for t in range(k):
                    x = left.read(offset(la, (t,i) if ta else (i,t)))
                    y = right.read(offset(rb, (j,t) if tb else (t,j)))
                    acc += np.float32(x) * np.float32(y)
                out.write(dst, acc)
        return gemm
    if name == "tl.tileop.reduce":
        src, dst, op, axis, clear = args
        require(str(op.value) == "sum" and int(clear) == 1, "reduction type")
        for load in (src, dst):
            for expr, size in zip(load.indices, dimensions(load.buffer.shape), strict=True):
                require(type(expr).__name__ == "Ramp" and int(expr.base) == 0
                        and int(expr.stride) == 1 and int(expr.lanes) == size,
                        "partial reduction region")
        def reduce(env):
            a, b = env[src.buffer], env[dst.buffer]
            require(a.valid.all(), "uninitialized reduction input")
            value = a.data.sum(axis=int(axis), dtype=a.data.dtype)
            require(value.shape == b.data.shape, "reduction result shape")
            b.data[...] = value
            b.valid[...] = True
        return reduce
    raise Unsupported(name)


def statement(node):
    kind = type(node).__name__
    if kind == "SeqStmt":
        steps = [statement(s) for s in node.seq]
        def sequence(env):
            for step in steps:
                step(env)
        return sequence
    if kind == "BlockRealize":
        require(not node.iter_values, "block bindings")
        cond, body = expression(node.predicate), statement(node.block)
        def realize(env):
            if cond(env):
                body(env)
        return realize
    if kind == "Block":
        require(node.init is None and not node.match_buffers and not node.iter_vars,
                "block init, alias, or bindings")
        require(set(map(str, node.annotations)) <= {"layout_map"}, "block annotation")
        allocations = [(b, dimensions(b.shape), np.dtype(str(b.dtype))) for b in node.alloc_buffers]
        body = statement(node.body)
        def block(env):
            for b, shape, dtype in allocations:
                env[b] = Memory(np.empty(shape, dtype=dtype), False)
            body(env)
        return block
    if kind == "AttrStmt":
        if node.attr_key == "tl.assume":
            cond, nested = expression(node.node), statement(node.body)
            def assumed(env):
                require(cond(env), "invalid input under TIR assumption")
                nested(env)
            return assumed
        if node.attr_key == "thread_extent" and node.node.thread_tag == "threadIdx.x":
            from tilelang import tvm
            calls = set()
            def collect(n):
                if type(n).__name__ == "Call":
                    calls.add(n.op.name)
            tvm.tir.stmt_functor.post_order_visit(node.body, collect)
            if calls & {"tl.warp_reduce_sum", "tl.tileop.async_copy"}:
                from tir_warp import warp_launch
                return warp_launch(node.body, node.node.var, int(node.value))
        body = statement(node.body)
        if node.attr_key == "threadblock_swizzle_pattern":
            return body
        require(node.attr_key == "thread_extent", str(node.attr_key))
        tag, extent, var = node.node.thread_tag, int(node.value), node.node.var
        if tag.startswith("threadIdx.") and extent > 1:
            # An unused lane coordinate surrounds a collective tile. Explicit
            # independent lanes below have private scratch and disjoint outputs.
            from tilelang import tvm
            used = []
            tvm.tir.stmt_functor.post_order_visit(node.body, lambda n:
                used.append(True) if type(n).__name__ == "Var" and n.same_as(var) else None)
            if not used:
                return body
            scopes = []
            def alloc_scopes(n):
                if type(n).__name__ == "Block":
                    scopes.extend(b.scope() for b in n.alloc_buffers)
            tvm.tir.stmt_functor.post_order_visit(node.body, alloc_scopes)
            require(all(s == "local" for s in scopes), "cross-lane shared allocation")
            def independent_lanes(env):
                buffers = [m for m in env.values() if isinstance(m, Memory)]
                require(all(m.external and not m.lane_active for m in buffers),
                        "nested lanes or pre-existing scratch buffers")
                for m in buffers:
                    m.lane_active = True
                try:
                    for lane in range(extent):
                        # Each lane has fresh locals. Observable writes must be disjoint.
                        body({**env, var: np.int32(lane)})
                finally:
                    for m in buffers:
                        m.lane_active = False
            return independent_lanes
        require(tag.startswith(("blockIdx.", "threadIdx.")), str(tag))
        def launch(env):
            for index in range(extent):
                env[var] = np.int32(index)
                body(env)
        return launch
    if kind == "For":
        require(int(node.kind) in (0,1,2) and node.thread_binding is None, "loop kind")
        var = node.loop_var
        begin, count, body = expression(node.min), expression(node.extent), statement(node.body)
        def loop(env):
            start = int(begin(env))
            for i in range(start, start + int(count(env))):
                env[var] = np.dtype(str(var.dtype)).type(i)
                body(env)
        return loop
    if kind == "IfThenElse":
        cond, yes = expression(node.condition), statement(node.then_case)
        no = statement(node.else_case) if node.else_case is not None else None
        def branch(env):
            if cond(env):
                yes(env)
            elif no is not None:
                no(env)
        return branch
    if kind == "BufferStore":
        dest, idx, value = node.buffer, indices_of(node.indices), expression(node.value)
        return lambda env: env[dest].write(idx(env), value(env))
    if kind == "Evaluate" and type(node.value).__name__ == "Call":
        return tile_operation(node.value)
    raise Unsupported(kind)


def evaluator(func):
    body = statement(func.body)
    params = [func.buffer_map[p] for p in func.params]
    def run(inputs, templates):
        env = {}
        for i, (param, arr) in enumerate(zip(params, inputs + templates, strict=True)):
            require(len(param.shape) == arr.ndim, "buffer rank")
            for dim, size in zip(param.shape, arr.shape):
                if type(dim).__name__ == "Var" and dim not in env:
                    env[dim] = np.dtype(str(dim.dtype)).type(size)
            shape = tuple(int(expression(dim)(env)) for dim in param.shape)
            require(shape == arr.shape and str(param.dtype) == str(arr.dtype), "buffer signature")
            require(int(param.elem_offset) == 0 and (not param.strides or
                    dimensions(param.strides) == tuple(s // arr.itemsize for s in arr.strides)),
                    "buffer strides or offset")
            env[param] = Memory(arr.copy() if i < len(inputs) else np.empty_like(arr), i < len(inputs), external=True)
        body(env)
        for param, original in zip(params, inputs):
            np.testing.assert_array_equal(env[param].data, original)
        outputs = [env[p] for p in params[len(inputs):]]
        require(all(b.valid.all() for b in outputs), "TIR left output elements unwritten")
        return [b.data for b in outputs]
    return run
