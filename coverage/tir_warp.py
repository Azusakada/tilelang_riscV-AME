"""Logical execution of one 32-lane warp with explicit copy groups and waits."""
from collections import deque
import numpy as np

from tir_reference import (Memory, Unsupported, dimensions, expression, indices_of,
                           offset, region, require, statement)


def one_value(values):
    first = values[0]
    require(all(v == first for v in values[1:]), "nonuniform collective or loop")
    return first


def warp_statement(node):
    kind = type(node).__name__
    if kind == "SeqStmt":
        steps = [warp_statement(s) for s in node.seq]
        def seq(lanes, pending):
            for step in steps:
                step(lanes, pending)
        return seq
    if kind == "AttrStmt":
        require(node.attr_key == "thread_extent" and int(node.value) == 1, "nested multi-lane axis")
        body, var = warp_statement(node.body), node.node.var
        def unit(lanes, pending):
            for env in lanes:
                env[var] = np.int32(0)
            body(lanes, pending)
        return unit
    if kind == "BlockRealize":
        require(not node.iter_values, "block bindings")
        pred, block = expression(node.predicate), warp_statement(node.block)
        def realize(lanes, pending):
            active = [env for env in lanes if pred(env)]
            if active:
                block(active, pending)
        return realize
    if kind == "Block":
        require(not node.iter_vars and not node.annotations and node.init is None
                and not node.match_buffers, "annotated warp block")
        alloc = [(b, dimensions(b.shape), np.dtype(str(b.dtype)), b.scope()) for b in node.alloc_buffers]
        body = warp_statement(node.body)
        def block(lanes, pending):
            for buf, shape, dtype, scope in alloc:
                require(scope in ("local", "shared.dyn"), "warp storage scope")
                if scope == "shared.dyn":
                    memory = Memory(np.empty(shape, dtype=dtype), False)
                    for env in lanes:
                        env[buf] = memory
                else:
                    for env in lanes:
                        env[buf] = Memory(np.empty(shape, dtype=dtype), False)
            body(lanes, pending)
        return block
    if kind == "For":
        require(int(node.kind) in (0, 1, 2) and node.thread_binding is None, "warp loop type")
        begin, count, var = expression(node.min), expression(node.extent), node.loop_var
        body = warp_statement(node.body)
        def loop(lanes, pending):
            lo = int(one_value([begin(e) for e in lanes]))
            n = int(one_value([count(e) for e in lanes]))
            for i in range(lo, lo+n):
                for env in lanes:
                    env[var] = np.int32(i)
                body(lanes, pending)
        return loop
    if kind == "IfThenElse":
        pred, yes = expression(node.condition), warp_statement(node.then_case)
        no = None if node.else_case is None else warp_statement(node.else_case)
        def branch(lanes, pending):
            take, skip = [], []
            for env in lanes:
                (take if pred(env) else skip).append(env)
            if take:
                yes(take, pending)
            if no and skip:
                no(skip, pending)
        return branch
    if kind == "Evaluate" and node.value.op.name == "tl.tileop.async_copy":
        args = node.value.args
        require(len(args) == 2 and not getattr(node.value, "annotations", {}),
                "annotated async copy")
        source, destination = region(args[0], 1), region(args[1], 2)
        def issue(lanes, pending):
            require(len(lanes) == 32, "divergent async copy")
            src, start, ss = one_value([source(e) for e in lanes])
            dst, target, ds = one_value([destination(e) for e in lanes])
            require(src.input and not dst.external and src.data.dtype == dst.data.dtype,
                    "expected a global-to-shared copy")
            # This fixture removes leading singleton axes when copying into shared memory.
            require(tuple(n for n in ss if n != 1) == tuple(n for n in ds if n != 1),
                    "nonconforming async copy")
            group = []
            for i,j in zip(np.ndindex(ss),np.ndindex(ds),strict=True):
                at = offset(target,j)
                require(dst.inside(at) and at not in dst.pending, "overlapping pending copy")
                value = src.read(offset(start,i))
                dst.pending.add(at)
                group.append((dst, at, value))
            pending.append(group)
        return issue
    if kind == "Evaluate" and node.value.op.name == "tir.ptx_wait_group":
        remaining, = dimensions(node.value.args)
        def wait(lanes, pending):
            require(len(lanes) == 32 and remaining >= 0, "divergent or invalid wait")
            while len(pending) > remaining:
                for dst, at, value in pending.popleft():
                    dst.pending.remove(at)
                    dst.write(at, value)
        return wait
    if kind == "BufferStore" and type(node.value).__name__ == "Call" and node.value.op.name == "tl.warp_reduce_sum":
        arg, = node.value.args
        source, at, dest = expression(arg), indices_of(node.indices), node.buffer
        def reduce(lanes, pending):
            require(len(lanes) == 32, "divergent warp reduction")
            values = np.array([source(e) for e in lanes], dtype=np.float32)
            for stride in (16, 8, 4, 2, 1):
                values[:stride] += values[stride:2*stride]
            for env in lanes:
                env[dest].write(at(env), values[0])
        return reduce
    if kind in ("BufferStore", "Evaluate"):
        op = statement(node)
        def independent(lanes, pending):
            for env in lanes:
                op(env)
        return independent
    raise Unsupported(kind)


def warp_launch(body, var, extent):
    require(extent == 32, "only one full warp is supported")
    run = warp_statement(body)
    def launch(env):
        pending = deque()
        run([{**env, var: np.int32(i)} for i in range(extent)], pending)
        require(not pending, "outstanding async copies at warp exit")
    return launch
