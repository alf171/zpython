# Python Compiler Written in ZIG

The goal of this project is to learn more about compilers from a lower level. Previously implemented transpiler flavor of compiler.

## Run Commands

`zig build integration-test -- tst/python/simple.py /tmp/host.s`
- run python program and output asm
`clang /tmp/host.s -o /tmp/out`
- generate executable
`/tmp/out`
- run file

`zig build integration-test -- tst/python/simple.py /tmp/host.s --run`
- do all three steps above together
`--optim`
- run optimization passes of the compiler
`--dump-ir`
- dump ir in different phases for debugging
`--dump-stats`
- dump assmebly stats useful for comparing perf
`--host`
- x86 or arm to indicate host platform to run program on
`--device`

`zig build snapshot-test --`
- run snapshot testing against all tests written
`--host`
- x86 or arm to indicate host platform to run program on
`--regen`
- regenerate all snapshot results based on current output
`-Doptimize=ReleaseFast`
- zig flag for the best performance
  - example) `zig build snapshot-test -Doptimize=ReleaseFast --`

## Short term goals

### Compiler
- [ ] [critical edge splitting](https://nickdesaulniers.github.io/blog/2023/01/27/critical-edge-splitting/)
- [ ] support arbitrary transformations like `map`
- [ ] tuples elems not always being 8 bytes
- [ ] strings as tuples (stack allocation!)
- [ ] better type inference on y
```
  xs: list[i32] = [0]
  y = 123 # infer i64
  xs[0] = y
```
- [ ] [code sinking](https://llvm.org/docs/Passes.html#sink-code-sinking)
- [0.5] dictionaries, resizing arrays (define in runtime?)
- [ ] linear or affine types for heap allocations
- [ ] [llvm docs](https://llvm.org/docs/CodeGenerator.html#handling-two-address-instructions)
  - two address instruction handling in llvm

### Assembler/Linker
- [ ] remove clang on linux/x86
- [ ] replace bespoke c scripts

### MiniTorch
- [micrograd](https://github.com/karpathy/micrograd/blob/master/micrograd/engine.py) 
- a tiny ml framework leveraging language
1. forward/backward pass
2. common matrix operations like relu(), transpose(), matmul(), etc
  - [x] relu
  - [x] ewise sub/mul
  - [x] Tensor * scalar (div too)?
  - [x] transpose
  - [x] exp
  - [1/2] sum/max (axis=1, keepdim=True)
  - [x] broadcasting
  - [ ] reject invalid broadcast shapes
  ```python
  assert(self.rows == rows or self.rows == 1)
  assert(self.cols == cols or self.cols == 1)
  ```
  - [x] inheritence && `class Module`
  - [x] stable softmax
  - [x] backwards pass
  - [x] move to uops approach for grads
  - [x] mnist model: `Input (784) -> Linear (784->128) -> ReLU -> Linear (128->10) -> Softmax`
  - [x] operator fusion (profile!)
  - [ ] scheduler for fusion / tiling etc
3. [x] read/write weights to a file
4. build some models (ideas under)
  - 1k param: linear classifier of sorts?
  - 10k param: mnist
  - 100k param: audio model
  - 10-100M million param: lane follow maybe?
  - 1B small LLM
  - 10B strong local assistant

### RDNA3
- [ ] hoist global_idx (AI SLOP UNDER)
  - load_offset already describes the address and destination. Add scalar-load emission for a scalar destination.
  - bit_extract is the one new operation. Lower it to s_bfe_u32 or v_bfe_u32 based on the register class.
  - binop and move already cover the rest. Add scalar mul emission. The mixed scalar/vector add is already supported, and the explicit high-half move preserves the existing zero extension. RDNA3 codegen (src/ backend/rdna3/codegen.zig:185)

