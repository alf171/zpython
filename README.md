# Overview

Goal of this project is to create a python like language which can write gpu/ai accelerator kernels with the power of cuda but simplicity of python.

This is a project to learn more about the implementations of a compilers, hardware, linkers, and more!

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

@gpu(sync=False)
def tile_matmul(out: TensorData[f32], a: TensorData[f32], b: TensorData[f32]) -> None:
    # should be an arg decided by the scheduler
    TILE: i32 = 8
    col = global_id(0)
    row = global_id(1)
    lr = local_id(0)
    lc = local_id(1)
    slot = lc * TILE + lr

    tile_a: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))
    tile_b: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))

    acc: f32 = 0
    for k0 in range(0, a.cols, TILE)
        # load a, store a, load b, store b. ouch
        tile_a[slot] = a.load(row, k0 + lr)
        tile_b[slot] = b.load(k0 + lc, col)
        workgroup_barrier()

        for k in range(TILE):
            acc += tile_a[lc * TILE + k] * tile_b[TILE * k + lr]

        workgroup_barrier()

    # (i, k)
    out.store(row, col, acc)
```

## mnist results
- Model: 784 → 64 → 10, trained with SGD at learning rate 0.01
- Hardware: AMD Radeon 780M (`gfx1103`), Ryzen 9 PRO 8945HS
- Code: `tst/python/torch/mnist.py` and `src/runtime/ml/*`
- Run: batch size 8, 60,000 images, 7,500 optimizer steps
- Result: 3.73 s execution (`backend_execute`), with 93.14% training batch accuracy reported at step 7,200
- PyTorch reference on the same Radeon 780M (one epoch, batch size 8): streamed batches took about **3.78 s eager** and **4.16 s with `torch.compile`**. With batches already on the GPU, times were **2.82 s eager** and **3.37 s compiled**. Compiled timings exclude warmup and compilation.
- Profile (run `firecracker/354001`): 142,502 launches, 2.22 s total kernel time. Matmuls took 1.17 s (53%), including 0.74 s for fused tiled matmul. In-place subtract/multiply took 0.77 s (35%). Other kernels took 0.28 s (13%).
- WIP (in no order):
  - [x] lds storage + tiling
  - [x] for loop hoisting
  - [x] fewer barriers (**not** load A, wait, load B wait)
  - [x] re-benchmark
  - [x] persistent buffer pinning (`hsa_amd_memory_lock`: 0.88 s across 127,515 calls)
  - [x] queueing launches async (1.10 s across 130,788 profiled signal waits)
  - [x] in-place SGD (30,000 fewer memory locks than run `firecracker/289162`)
  - [x] more fusing (matmul/add)
  - [ ] WMMA
  - [ ] lower precision (fp16, bf16)
  - [ ] less mnist hacks
  - [ ] we sometimes clear an entire queue when we require a single tensor. that's sometimes naive i think
  - [ ] still more hoists + waits which can be improved (p2)

Future;

1. [ ] Fuse matmul, bias, and ReLU into one kernel. `torch.compile` did this
2. [ ] Reuse intermediate GPU buffers after their last use. Run `354001` still spent 0.88 s in memory locking across 127,515 calls.
3. [ ] Fuse backward operations where possible. The saved Triton output includes fused reduction and ReLU backward kernels.
4. [ ] Wait only for the GPU work that uses the buffer the CPU is about to read or overwrite. Move the synchronization out of the MNIST loader and into the buffer API.
5. [ ] Benchmark GPU resident batches separately from streamed batches, as in the PyTorch comparison above.
6. [ ] Benchmark WMMA with FP16 or BF16 inputs and FP32 accumulation on the batch-size-8 matmul. The saved Triton forward assembly showed no WMMA. Add lower precision tensor storage if conversion costs justify it.
7. [ ] Revisit loop hoisting and redundant GPU waits after profiling the changes above.

## MATMUL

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
