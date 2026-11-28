# from tvm.script import ir as I
# from tvm.script import tir as T

@I.ir_module
class Module:
    @T.prim_func
    def engram_gate_fwd_kernel(hidden_states_handle: T.handle, k_handle: T.handle, v_handle: T.handle, weight_fused_handle: T.handle, output_handle: T.handle, dot_out_handle: T.handle, gate_score_handle: T.handle, rstd_x_handle: T.handle, rstd_k_handle: T.handle):
        T.func_attr({"target": T.target({"host": {"keys": ["cpu"], "kind": "c", "tag": ""}, "keys": [], "kind": "riscv", "tag": ""})})
        num_tokens = T.int32()
        hidden_states = T.match_buffer(hidden_states_handle, (num_tokens, 4, 512), "bfloat16", strides=(2048, 512, 1))
        k = T.match_buffer(k_handle, (num_tokens, 4, 512), "bfloat16", strides=(2048, 512, 1))
        v = T.match_buffer(v_handle, (num_tokens, 512), "bfloat16", strides=(512, 1))
        weight_fused = T.match_buffer(weight_fused_handle, (4, 512), strides=(512, 1))
        output = T.match_buffer(output_handle, (num_tokens, 4, 512), "bfloat16", strides=(2048, 512, 1))
        dot_out = T.match_buffer(dot_out_handle, (num_tokens, 4), strides=(4, 1))
        gate_score = T.match_buffer(gate_score_handle, (num_tokens, 4), strides=(4, 1))
        rstd_x = T.match_buffer(rstd_x_handle, (num_tokens, 4), strides=(4, 1))
        rstd_k = T.match_buffer(rstd_k_handle, (num_tokens, 4), strides=(4, 1))
        # with T.block("root"):
        T.attr(0 < num_tokens, "tl.assume", "Buffer shape should be greater than 0: shape `num_tokens` from buffer `hidden_states`, `k`, `v`, `output`, `dot_out`, `gate_score`, `rstd_x`, `rstd_k`")
        bx = T.launch_thread("blockIdx.x", 4)
        by = T.launch_thread("blockIdx.y", 1)
        thread_idx = T.launch_thread("threadIdx.x", 32)
        ty = T.launch_thread("threadIdx.y", 1)
        tz = T.launch_thread("threadIdx.z", 1)
        with T.block("tilelang_root"):
            t_start = T.int32()
            t_end = T.int32()
            T.reads(hidden_states[t_start:t_start + (t_end + 1 - t_start), bx, 0:257], k[t_start:t_start + (t_end + 1 - t_start), bx, 0:257], weight_fused[bx, thread_idx * 8:thread_idx * 8 + 264], v[t_start:t_start + (t_end - t_start), 0:769])
            T.writes(dot_out[t_start:t_start + (t_end - t_start), bx], rstd_x[t_start:t_start + (t_end - t_start), bx], rstd_k[t_start:t_start + (t_end - t_start), bx], gate_score[t_start:t_start + (t_end - t_start), bx], output[t_start:t_start + (t_end - t_start), bx, thread_idx * 8:thread_idx * 8 + 264])
            x_local = T.alloc_buffer((8,), scope="local")
            k_local = T.alloc_buffer((8,), scope="local")
            w_local = T.alloc_buffer((8,), scope="local")
            v_local = T.alloc_buffer((8,), scope="local")
            gate_score_local = T.alloc_buffer((1,), scope="local")
            rstd_x_local = T.alloc_buffer((1,), scope="local")
            rstd_k_local = T.alloc_buffer((1,), scope="local")
            gate_score_reducer = T.alloc_buffer((1,), scope="local")
            rstd_x_reducer = T.alloc_buffer((1,), scope="local")
            rstd_k_reducer = T.alloc_buffer((1,), scope="local")
            x_smem = T.alloc_buffer((512,), "bfloat16", scope="shared.dyn")
            kv_smem = T.alloc_buffer((2, 256), "bfloat16", scope="shared.dyn")
            per_block: T.int32 = num_tokens + 1 - 1
            with T.LetStmt(T.min(per_block * by, num_tokens), var=t_start):
                with T.LetStmt(T.min(per_block * (by + 1), num_tokens), var=t_end):
                    for i_s in range(t_start, t_start + (t_end - t_start)):
                        if i_s == t_start:
                            T.async_copy(T.region(hidden_states[i_s, bx, 0], 1, 1, 1, 256), T.region(x_smem[0], 2, 256))
                            T.async_copy(T.region(k[i_s, bx, 0], 1, 1, 1, 256), T.region(kv_smem[0, 0], 2, 1, 256))
                        T.fill(T.region(rstd_k_local[0], 2, 1), 0)
                        T.fill(T.region(rstd_x_local[0], 2, 1), 0)
                        T.fill(T.region(gate_score_local[0], 2, 1), 0)
                        for i_b in range(1, 2):
                            phase: T.int32 = i_b % 2
                            prev_phase: T.int32 = (i_b - 1) % 2
                            T.async_copy(T.region(hidden_states[i_s, bx, i_b * 256], 1, 1, 1, 256), T.region(x_smem[i_b * 256], 2, 256))
                            T.async_copy(T.region(k[i_s, bx, i_b * 256], 1, 1, 1, 256), T.region(kv_smem[phase, 0], 2, 1, 256))
                            T.ptx_wait_group(2)
                            for i_sub in range(1):
                                sub_base: T.int32 = (i_b - 1) * 256 + i_sub * 256
                                for i_k in T.vectorized(8):
                                    x_local[i_k] = T.Cast("float32", x_smem[sub_base + thread_idx * 8 + i_k])
                                    k_local[i_k] = T.Cast("float32", kv_smem[prev_phase, i_sub * 256 + thread_idx * 8 + i_k])
                                for i_k in T.vectorized(8):
                                    w_local[i_k] = weight_fused[bx, sub_base + thread_idx * 8 + i_k]
                                for i_k in range(8):
                                    rstd_x_local[0] = rstd_x_local[0] + x_local[i_k] * x_local[i_k]
                                    rstd_k_local[0] = rstd_k_local[0] + k_local[i_k] * k_local[i_k]
                                    gate_score_local[0] = gate_score_local[0] + x_local[i_k] * w_local[i_k] * k_local[i_k]
                        T.ptx_wait_group(0)
                        T.async_copy(T.region(v[i_s, 0], 1, 1, 256), T.region(kv_smem[0, 0], 2, 1, 256))
                        for i_sub in range(1):
                            sub_base: T.int32 = 256 + i_sub * 256
                            for i_k in T.vectorized(8):
                                x_local[i_k] = T.Cast("float32", x_smem[sub_base + thread_idx * 8 + i_k])
                                k_local[i_k] = T.Cast("float32", kv_smem[1, i_sub * 256 + thread_idx * 8 + i_k])
                            for i_k in T.vectorized(8):
                                w_local[i_k] = weight_fused[bx, sub_base + thread_idx * 8 + i_k]
                            for i_k in range(8):
                                rstd_x_local[0] = rstd_x_local[0] + x_local[i_k] * x_local[i_k]
                                rstd_k_local[0] = rstd_k_local[0] + k_local[i_k] * k_local[i_k]
                                gate_score_local[0] = gate_score_local[0] + x_local[i_k] * w_local[i_k] * k_local[i_k]
                        T.async_copy(T.region(v[i_s, 256], 1, 1, 256), T.region(kv_smem[1, 0], 2, 1, 256))
                        rstd_k_reducer[0] = T.warp_reduce_sum(rstd_k_local[0])
                        rstd_x_reducer[0] = T.warp_reduce_sum(rstd_x_local[0])
                        gate_score_reducer[0] = T.warp_reduce_sum(gate_score_local[0])
                        rstd_x_reducer[0] = T.rsqrt(rstd_x_reducer[0] / T.float32(512.0) + T.float32(9.9999999999999995e-07))
                        rstd_k_reducer[0] = T.rsqrt(rstd_k_reducer[0] / T.float32(512.0) + T.float32(9.9999999999999995e-07))
                        if thread_idx == 0:
                            dot_out[i_s, bx] = gate_score_reducer[0]
                            rstd_x[i_s, bx] = rstd_x_reducer[0]
                            rstd_k[i_s, bx] = rstd_k_reducer[0]
                        gate_score_reducer[0] = gate_score_reducer[0] * rstd_x_reducer[0] * rstd_k_reducer[0] * T.float32(0.75)
                        gate_score_reducer[0] = T.sigmoid(T.copysign(T.sqrt(T.min(T.max(T.fabs(gate_score_reducer[0]), T.float32(9.9999999999999995e-07)), T.float32("inf"))), gate_score_reducer[0]))
                        if thread_idx == 0:
                            gate_score[i_s, bx] = gate_score_reducer[0]
                        for i_b in range(2):
                            tile_phase: T.int32 = i_b % 2
                            if i_b < 1:
                                T.ptx_wait_group(1)
                            else:
                                T.ptx_wait_group(0)
                                if i_s + 1 < t_end:
                                    T.async_copy(T.region(k[i_s + 1, bx, 0], 1, 1, 1, 256), T.region(kv_smem[0, 0], 2, 1, 256))
                                    T.async_copy(T.region(hidden_states[i_s + 1, bx, 0], 1, 1, 1, 256), T.region(x_smem[0], 2, 256))
                            for i_sub in range(1):
                                sub_base: T.int32 = i_b * 256 + i_sub * 256
                                for i_k in T.vectorized(8):
                                    x_local[i_k] = T.Cast("float32", x_smem[sub_base + thread_idx * 8 + i_k])
                                    v_local[i_k] = T.Cast("float32", kv_smem[tile_phase, i_sub * 256 + thread_idx * 8 + i_k])
                                for i_k in T.vectorized(8):
                                    output[i_s, bx, sub_base + thread_idx * 8 + i_k] = T.Cast("bfloat16", x_local[i_k] + gate_score_reducer[0] * v_local[i_k])
                            if i_b + 2 < 2:
                                T.async_copy(T.region(v[i_s, (i_b + 2) * 256], 1, 1, 256), T.region(kv_smem[tile_phase, 0], 2, 1, 256))