# from tvm.script import ir as I
# from tvm.script import tir as T

@I.ir_module
class Module:
    @T.prim_func
    def engram_gate_bwd_kernel(grad_out_handle: T.handle, hidden_states_handle: T.handle, k_handle: T.handle, v_handle: T.handle, weight_fused_handle: T.handle, dot_in_handle: T.handle, gate_in_handle: T.handle, rstd_x_in_handle: T.handle, rstd_k_in_handle: T.handle, grad_x_handle: T.handle, grad_k_handle: T.handle, grad_v_handle: T.handle, grad_w_partial_handle: T.handle):
        T.func_attr({"target": T.target({"host": {"keys": ["cpu"], "kind": "c", "tag": ""}, "keys": [], "kind": "riscv", "tag": ""})})
        num_tokens = T.int32()
        grad_out = T.match_buffer(grad_out_handle, (num_tokens, 4, 1024), "bfloat16", strides=(4096, 1024, 1))
        hidden_states = T.match_buffer(hidden_states_handle, (num_tokens, 4, 1024), "bfloat16", strides=(4096, 1024, 1))
        k = T.match_buffer(k_handle, (num_tokens, 4, 1024), "bfloat16", strides=(4096, 1024, 1))
        v = T.match_buffer(v_handle, (num_tokens, 1024), "bfloat16", strides=(1024, 1))
        weight_fused = T.match_buffer(weight_fused_handle, (4, 1024), strides=(1024, 1))
        dot_in = T.match_buffer(dot_in_handle, (num_tokens, 4), strides=(4, 1))
        gate_in = T.match_buffer(gate_in_handle, (num_tokens, 4), strides=(4, 1))
        rstd_x_in = T.match_buffer(rstd_x_in_handle, (num_tokens, 4), strides=(4, 1))
        rstd_k_in = T.match_buffer(rstd_k_in_handle, (num_tokens, 4), strides=(4, 1))
        grad_x = T.match_buffer(grad_x_handle, (num_tokens, 4, 1024), "bfloat16", strides=(4096, 1024, 1))
        grad_k = T.match_buffer(grad_k_handle, (num_tokens, 4, 1024), "bfloat16", strides=(4096, 1024, 1))
        grad_v = T.match_buffer(grad_v_handle, (num_tokens, 1024), "bfloat16", strides=(1024, 1))
        grad_w_partial = T.match_buffer(grad_w_partial_handle, (2, 4, 1024), strides=(4096, 1024, 1))
        # with T.block("root"):
        T.attr(0 < num_tokens, "tl.assume", "Buffer shape should be greater than 0: shape `num_tokens` from buffer `grad_out`, `hidden_states`, `k`, `v`, `dot_in`, `gate_in`, `rstd_x_in`, `rstd_k_in`, `grad_x`, `grad_k`, `grad_v`")
        bx = T.launch_thread("blockIdx.x", 2)
        tid = T.launch_thread("threadIdx.x", 256)
        ty = T.launch_thread("threadIdx.y", 1)
        tz = T.launch_thread("threadIdx.z", 1)
        with T.block("tilelang_root"):
            t_start = T.int32()
            t_end = T.int32()
            T.reads(v[t_start:t_start + (t_end + 1 - t_start), 0], grad_out[t_start:t_start + (t_end + 1 - t_start), 0, 0:513], gate_in[t_start:t_start + (t_end - t_start), 0:4], rstd_x_in[t_start:t_start + (t_end - t_start), 0:4], rstd_k_in[t_start:t_start + (t_end - t_start), 0:4], dot_in[t_start:t_start + (t_end - t_start), 0:4], hidden_states[t_start:t_start + (t_end - t_start), 0, 0:513], k[t_start:t_start + (t_end - t_start), 0, 0:513], weight_fused[0, 0:513])
            T.writes(grad_v[t_start:t_start + (t_end - t_start), tid * 4:tid * 4 + 4], grad_x[t_start:t_start + (t_end - t_start), 0:4, 0:1024], grad_k[t_start:t_start + (t_end - t_start), 0:4, 0:1024], grad_w_partial[bx, 0:4, 0:1024])
            go_local = T.alloc_buffer((8,), scope="local")
            v_local = T.alloc_buffer((8,), scope="local")
            go_v_local = T.alloc_buffer((4,), scope="local")
            go_x_local = T.alloc_buffer((4,), scope="local")
            x_local = T.alloc_buffer((4,), scope="local")
            k_local = T.alloc_buffer((4,), scope="local")
            w_fused_local = T.alloc_buffer((4,), scope="local")
            grad_v_partial = T.alloc_buffer((4,), scope="local")
            grad_w_local = T.alloc_buffer((16,), scope="local")
            dldg_local = T.alloc_buffer((1,), scope="local")
            dldg_r = T.alloc_buffer((1,), scope="local")
            gate_local = T.alloc_buffer((4,), scope="local")
            gate_local_hc = T.alloc_buffer((1,), scope="local.var")
            rstd_x_local = T.alloc_buffer((1,), scope="local.var")
            rstd_k_local = T.alloc_buffer((1,), scope="local.var")
            dot_in_local = T.alloc_buffer((1,), scope="local.var")
            dot_x_local = T.alloc_buffer((1,), scope="local.var")
            dot_k_local = T.alloc_buffer((1,), scope="local.var")
            go_smem = T.alloc_buffer((4, 1024), "bfloat16", scope="shared.dyn")
            v_smem = T.alloc_buffer((1024,), "bfloat16", scope="shared.dyn")
            x_smem = T.alloc_buffer((2, 4, 512), "bfloat16", scope="shared.dyn")
            k_smem = T.alloc_buffer((2, 4, 512), "bfloat16", scope="shared.dyn")
            w_smem = T.alloc_buffer((2, 4, 512), scope="shared.dyn")
            dldg_smem = T.alloc_buffer((4, 2), scope="shared.dyn")
            T.fill(T.region(grad_w_local[0], 2, 16), 0)
            for i_s in range(T.min((num_tokens + 1) // 2 * bx, num_tokens), T.min((num_tokens + 1) // 2 * bx, num_tokens) + (T.min((num_tokens + 1) // 2 * (bx + 1), num_tokens) - T.min((num_tokens + 1) // 2 * bx, num_tokens))):
                if i_s == T.min((num_tokens + 1) // 2 * bx, num_tokens):
                    T.async_copy(T.region(v[i_s, 0], 1, 1, 1024), T.region(v_smem[0], 2, 1024))
                    T.async_copy(T.region(grad_out[i_s, 0, 0], 1, 1, 4, 512), T.region(go_smem[0, 0], 2, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][0])
                    T.ptx_wait_group(1)
                    T.tvm_storage_sync("shared")
                T.copy(T.region(gate_in[i_s, 0], 1, 1, 4), T.region(gate_local[0], 2, 4))
                gate_local_hc[0] = gate_in[i_s, T.get_warp_idx() // 2]
                rstd_x_local[0] = rstd_x_in[i_s, T.get_warp_idx() // 2]
                rstd_k_local[0] = rstd_k_in[i_s, T.get_warp_idx() // 2]
                dot_in_local[0] = dot_in[i_s, T.get_warp_idx() // 2]
                T.fill(T.region(dldg_local[0], 2, 1), 0)
                for i_b in range(1, 2):
                    T.async_copy(T.region(grad_out[i_s, 0, 512], 1, 1, 4, 512), T.region(go_smem[0, 512], 2, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][0])
                    T.ptx_wait_group(1)
                    for i_sub in range(1):
                        for i_k in T.vectorized(8):
                            go_local[i_k] = T.Cast("float32", go_smem[T.get_warp_idx() // 2, T.get_warp_idx() % 2 * 256 + T.get_lane_idx() * 8 + i_k])
                            v_local[i_k] = T.Cast("float32", v_smem[T.get_warp_idx() % 2 * 256 + T.get_lane_idx() * 8 + i_k])
                        for i_k in range(8):
                            dldg_local[0] = dldg_local[0] + go_local[i_k] * v_local[i_k]
                T.ptx_wait_group(0)
                for i_sub in range(1):
                    for i_k in T.vectorized(8):
                        go_local[i_k] = T.Cast("float32", go_smem[T.get_warp_idx() // 2, T.get_warp_idx() % 2 * 256 + T.get_lane_idx() * 8 + i_k + 512])
                        v_local[i_k] = T.Cast("float32", v_smem[T.get_warp_idx() % 2 * 256 + T.get_lane_idx() * 8 + i_k + 512])
                    for i_k in range(8):
                        dldg_local[0] = dldg_local[0] + go_local[i_k] * v_local[i_k]
                dldg_local[0] = T.warp_reduce_sum(dldg_local[0])
                if T.get_lane_idx() == 0:
                    dldg_smem[T.get_warp_idx() // 2, T.get_warp_idx() % 2] = dldg_local[0]
                T.tvm_storage_sync("shared")
                if i_s + 1 < (num_tokens + 1) // 2 * (bx + 1) and i_s + 1 < num_tokens:
                    T.async_copy(T.region(v[i_s + 1, 0], 1, 1, 1024), T.region(v_smem[0], 2, 1024))
                T.async_copy(T.region(hidden_states[i_s, 0, 0], 1, 1, 4, 512), T.region(x_smem[0, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                T.async_copy(T.region(k[i_s, 0, 0], 1, 1, 4, 512), T.region(k_smem[0, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                T.async_copy(T.region(weight_fused[0, 0], 1, 4, 512), T.region(w_smem[0, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                dldg_r[0] = dldg_smem[T.get_warp_idx() // 2, 0] + dldg_smem[T.get_warp_idx() // 2, 1]
                dldg_r[0] = T.Select(T.fabs(dot_in_local[0]) * T.float32(0.050000000000000003) * rstd_x_local[0] * rstd_k_local[0] < T.float32(9.9999999999999995e-07), T.float32(0.0), dldg_r[0] * gate_local_hc[0] * (T.float32(1.0) - gate_local_hc[0]) * T.float32(0.5) * T.sqrt(T.float32(0.050000000000000003) * rstd_x_local[0] * rstd_k_local[0] / T.fabs(dot_in_local[0])))
                for i in range(1):
                    T.fill(T.region(grad_v_partial[0], 2, 4), 0)
                    for i_h in T.unroll(4, annotations={"pragma_unroll_explicit": False}):
                        for i_k in T.vectorized(4):
                            go_v_local[i_k] = T.Cast("float32", go_smem[i_h, tid * 4 + i_k])
                        for i_k in T.vectorized(4):
                            grad_v_partial[i_k] = grad_v_partial[i_k] + go_v_local[i_k] * gate_local[i_h]
                    for i_k in T.vectorized(4):
                        grad_v[i_s, tid * 4 + i_k] = T.Cast("bfloat16", grad_v_partial[i_k])
                dot_x_local[0] = dot_in_local[0] * rstd_x_local[0] * rstd_x_local[0] / T.float32(1024.0)
                dot_k_local[0] = dot_in_local[0] * rstd_k_local[0] * rstd_k_local[0] / T.float32(1024.0)
                for i_b in T.unroll(1, 2, annotations={"pragma_unroll_explicit": False}):
                    T.async_copy(T.region(hidden_states[i_s, 0, 512], 1, 1, 4, 512), T.region(x_smem[1, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                    T.async_copy(T.region(k[i_s, 0, 512], 1, 1, 4, 512), T.region(k_smem[1, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                    T.async_copy(T.region(weight_fused[0, 512], 1, 4, 512), T.region(w_smem[1, 0, 0], 2, 1, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][1])
                    T.ptx_wait_group(3)
                    for i_sub in T.unroll(2, annotations={"pragma_unroll_explicit": False}):
                        for i_k in T.vectorized(4):
                            go_x_local[i_k] = T.Cast("float32", go_smem[T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k])
                            x_local[i_k] = T.Cast("float32", x_smem[0, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k])
                            k_local[i_k] = T.Cast("float32", k_smem[0, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k])
                            w_fused_local[i_k] = w_smem[0, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k]
                        for i_k in T.vectorized(4):
                            if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k >= 0:
                                if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k < 1024:
                                    grad_x[i_s, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k] = T.Cast("bfloat16", go_x_local[i_k] + dldg_r[0] * (k_local[i_k] * w_fused_local[i_k] - x_local[i_k] * dot_x_local[0]))
                            if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k >= 0:
                                if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k < 1024:
                                    grad_k[i_s, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k] = T.Cast("bfloat16", dldg_r[0] * (x_local[i_k] * w_fused_local[i_k] - k_local[i_k] * dot_k_local[0]))
                        for i_k in range(4):
                            grad_w_local[i_sub * 4 + i_k] = grad_w_local[i_sub * 4 + i_k] + dldg_r[0] * x_local[i_k] * k_local[i_k]
                T.ptx_wait_group(0)
                T.tvm_storage_sync("shared")
                if i_s + 1 < (num_tokens + 1) // 2 * (bx + 1) and i_s + 1 < num_tokens:
                    T.async_copy(T.region(grad_out[i_s + 1, 0, 0], 1, 1, 4, 512), T.region(go_smem[0, 0], 2, 4, 512), parallel_loop_layout=metadata["tl.Fragment"][0])
                for i_sub in T.unroll(2, annotations={"pragma_unroll_explicit": False}):
                    for i_k in T.vectorized(4):
                        go_x_local[i_k] = T.Cast("float32", go_smem[T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512])
                        x_local[i_k] = T.Cast("float32", x_smem[1, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k])
                        k_local[i_k] = T.Cast("float32", k_smem[1, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k])
                        w_fused_local[i_k] = w_smem[1, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k]
                    for i_k in T.vectorized(4):
                        if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512 >= 0:
                            if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512 < 1024:
                                grad_x[i_s, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512] = T.Cast("bfloat16", go_x_local[i_k] + dldg_r[0] * (k_local[i_k] * w_fused_local[i_k] - x_local[i_k] * dot_x_local[0]))
                        if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512 >= 0:
                            if i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512 < 1024:
                                grad_k[i_s, T.get_warp_idx() // 2, i_sub * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k + 512] = T.Cast("bfloat16", dldg_r[0] * (x_local[i_k] * w_fused_local[i_k] - k_local[i_k] * dot_k_local[0]))
                    for i_k in range(4):
                        grad_w_local[i_sub * 4 + i_k + 8] = grad_w_local[i_sub * 4 + i_k + 8] + dldg_r[0] * x_local[i_k] * k_local[i_k]
            for i_reg in T.unroll(4, annotations={"pragma_unroll_explicit": False}):
                for i_k in T.vectorized(4):
                    if i_reg * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k >= 0:
                        if i_reg * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k < 1024:
                            grad_w_partial[bx, T.get_warp_idx() // 2, i_reg * 256 + T.get_warp_idx() % 2 * 128 + T.get_lane_idx() * 4 + i_k] = grad_w_local[i_reg * 4 + i_k]

# Metadata omitted. Use show_meta=True in script() method to show it.