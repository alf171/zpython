# Overview

Goal of this project is to create a python like language which can write gpu/ai accelerator kernels without the hassle of things like cuda.

This is a project to learn more about the implementations of a compilers, linkers, hardware, and more!

## Design Choices
- leverage python
  - subset of its syntax
  - using annotation to invoke new functionality (@gpu, @inline, ...)
- modular
- compiled not interpreted
- function types are enforced
- deterministic

## Language Specs
- circular imports are allowed!
- additional types like `i32`, `f32`
- [WIP] type inference and compiler errors

## Example from `src/runtime/{data,kernels}.py`
```python
class TensorData[T]:
    def __init__(self, data: array[T], shape: tuple[i32, i32]) -> None:
        self.data: array[T] = data
        self.rows: i32 = shape[0]
        self.cols: i32 = shape[1]
        self.row_stride: i32 = shape[1]
        self.col_stride: i32 = 1
        ...

def tile_matmul(out: TensorData[f32], a: TensorData[f32], b: TensorData[f32]) -> None:
    TILE: i32 = 8
    col = global_id(0)
    row = global_id(1)
    lr = local_id(0)
    lc = local_id(1)
    slot = lc * TILE + lr

    tile_a: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(elem))
    tile_b: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(elem))

    acc: f32 = 0
    k0: i32 = 0
    # can this be expressed with a for loop over tile instead?
    while k0 < a.cols:
        tile_a[slot] = a.load(row, k0 + lr)
        tile_b[slot] = b.load(k0 + lc, col)
        workgroup_barrier()

        for k in range(TILE):
            acc += tile_a[lc * TILE + k] * tile_b[TILE * k + lr]

        workgroup_barrier()
        k0 += TILE

    # (i, k)
    out.store(row, col, acc)
```

## mnist results
- Model: 784 → 64 → 10, trained with SGD at learning rate 0.01
- Hardware: AMD Radeon 780M (`gfx1103`), Ryzen 9 PRO 8945HS
- Code: `tst/python/torch/mnist.py` and `src/runtime/ml/*`
- Run: batch size 8, 60,000 images, 7,500 optimizer steps
- Result (run `firecracker/232560`): 10.82 seconds, 93% accuracy on last training batch
- Profile (run `firecracker/232560`): 142,502 launches, 4.02 s total kernel time—fused tiled matmul 1.67 s (42%), tiled matmul 0.43 s (11%), fused subtract/multiply 0.93 s (23%), fused regular matmul 0.23 s (6%), all others 0.77 s (19%)
- WIP (in no order):
  - [x] lds storage + tiling
  - [x] for loop hoisting
  - [x] fewer barriers (**not** load A, wait, load B wait)
  - [x] re-benchmark
  - [ ] presistent buffer pinning i.e. `hsa_amd_memory_lock` (2.75 s across 915,012 calls)
  - [ ] queueing launches async (6.41 s across 142,503 waits)
  - [ ] WMMA
  - [ ] more fusing (matmul/add)

```
 1024×1024 FP32      Median    Range over 10 runs
----------------  ----------  --------------------
 Regular           93.81 ms      93.38-97.08 ms
----------------  ----------  --------------------
 Tiled             67.20 ms      67.02-68.30 ms
 Tiled + unrolled  62.87 ms      62.41-64.67 ms
```

## Reading Materials
- user scheduling lanuage
  - [exo1](https://dl.acm.org/doi/epdf/10.1145/3519939.3523446)
  - [exo2](https://arxiv.org/pdf/2411.07211)
- hardware
  - [gemmini](https://arxiv.org/pdf/1911.09925)
- compilers
  - [phi function vs block args](https://mlir.llvm.org/docs/Rationale/Rationale/#block-arguments-vs-phi-nodes)
  - [phi vs select](https://stackoverflow.com/questions/63048341/what-is-the-difference-between-select-and-phi-in-llvm-ir)
  - [garbage collection](https://www.microsoft.com/en-us/research/wp-content/uploads/2020/11/perceus-tr-v1.pdf)
  - [asts](https://www.cs.cornell.edu/~asampson/blog/flattening.html)
  - [escape analysis](https://cr.openjdk.org/~cslucas/escape-analysis/EscapeAnalysis.html), [wikipedia](https://en.wikipedia.org/wiki/Escape_analysis)
- GPU
  - [rdna3](https://rocm.blogs.amd.com/software-tools-optimization/amdgcn-isa/README.html)
  - [cuda memory swizzling](https://leimao.github.io/blog/CUDA-Shared-Memory-Swizzling/)
  - [more swizzling](https://mlc.ai/modern-gpu-programming-for-mlsys/chapter_data_layout/index.html#swizzle-layout)
  - [rdna3 llvm docs](https://llvm.org/docs/AMDGPUUsage.html)
- LLMs
  - [inference paper](https://arxiv.org/pdf/2607.02521)
