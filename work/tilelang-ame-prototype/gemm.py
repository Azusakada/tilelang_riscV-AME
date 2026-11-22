"""A small tiled FP32 GEMM for the tilelang-riscv CPU backend."""

import tilelang.language as T


def make_gemm(M=8, N=8, K=8, tile=4):
    """Return a TileLang PrimFunc computing C[M, N] = A[M, K] @ B[K, N]."""

    @T.prim_func
    def gemm(
        A: T.Tensor((M, K), "float32"),
        B: T.Tensor((K, N), "float32"),
        C: T.Tensor((M, N), "float32"),
    ):
        # Each logical block computes one tile of the output.
        # threads=1 keeps this first CPU example easy to follow.
        with T.Kernel(T.ceildiv(N, tile), T.ceildiv(M, tile), threads=1) as (bx, by):
            A_tile = T.alloc_shared((tile, tile), "float32")
            B_tile = T.alloc_shared((tile, tile), "float32")
            C_tile = T.alloc_fragment((tile, tile), "float32")
            T.clear(C_tile)

            # Accumulate along K. Copies pad partial input tiles with zeros.
            for ko in T.serial(T.ceildiv(K, tile)):
                T.copy(A[by * tile, ko * tile], A_tile)
                T.copy(B[ko * tile, bx * tile], B_tile)
                T.gemm(A_tile, B_tile, C_tile)

            # Only in-bounds output elements are written for partial tiles.
            T.copy(C_tile, C[by * tile, bx * tile])

    return gemm.with_attr("global_symbol", f"gemm_m{M}_n{N}_k{K}_t{tile}")
