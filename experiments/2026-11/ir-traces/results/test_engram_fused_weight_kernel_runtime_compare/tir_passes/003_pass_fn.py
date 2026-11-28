# from tvm.script import ir as I
# from tvm.script import tir as T

@I.ir_module
class Module:
    @T.prim_func
    def engram_fused_weight_kernel(weight_hidden_handle: T.handle, weight_embed_handle: T.handle, weight_fused_handle: T.handle):
        T.func_attr({"target": T.target({"host": {"keys": ["cpu"], "kind": "c", "tag": ""}, "keys": [], "kind": "riscv", "tag": ""})})
        weight_hidden = T.match_buffer(weight_hidden_handle, (4, 256), "bfloat16", strides=(256, 1))
        weight_embed = T.match_buffer(weight_embed_handle, (4, 256), "bfloat16", strides=(256, 1))
        weight_fused = T.match_buffer(weight_fused_handle, (4, 256), strides=(256, 1))
        # with T.block("root"):
        bx = T.launch_thread("blockIdx.x", 4)
        by = T.launch_thread("blockIdx.y", 1)
        tid = T.launch_thread("threadIdx.x", 32)
        ty = T.launch_thread("threadIdx.y", 1)
        tz = T.launch_thread("threadIdx.z", 1)
        with T.block("tilelang_root"):
            T.reads(weight_hidden[bx, by * 256 + tid * 8:by * 256 + tid * 8 + 8], weight_embed[bx, by * 256 + tid * 8:by * 256 + tid * 8 + 8])
            T.writes(weight_fused[bx, by * 256 + tid * 8:by * 256 + tid * 8 + 8])
            a_local = T.alloc_buffer((8,), scope="local")
            b_local = T.alloc_buffer((8,), scope="local")
            for i_k in T.vectorized(8):
                a_local[i_k] = T.Cast("float32", weight_hidden[bx, by * 256 + tid * 8 + i_k])
                b_local[i_k] = T.Cast("float32", weight_embed[bx, by * 256 + tid * 8 + i_k])
            for i_k in T.vectorized(8):
                weight_fused[bx, by * 256 + tid * 8 + i_k] = a_local[i_k] * b_local[i_k]