from ml.data import TensorData
from ml.indexing import index_2d

@gpu(sync=False)
def gt[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) > b.load(row, col))

@gpu(sync=False)
def ge[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) >= b.load(row, col))

@gpu(sync=False)
def lt[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) < b.load(row, col))

@gpu(sync=False)
def le[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) <= b.load(row, col))

@gpu(sync=False)
def eq[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) == b.load(row, col))

@gpu(sync=False)
def ne[U, N: i32](out: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) != b.load(row, col))

@gpu(sync=False)
def add[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) + b.load(row, col))

@gpu(sync=False)
def sub[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) - b.load(row, col))

@gpu(sync=False)
def mul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) * b.load(row, col))

@gpu(sync=False)
# column major
def sub_mul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N], c: TensorData[U, N]) -> None:
    col = global_id(0)
    row = global_id(1)
    out.store(row, col, a.load(row, col) - (b.load(row, col) * c.load(row, col)))

@gpu
def div[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    out.store(row, col, a.load(row, col) / b.load(row, col))

@gpu(sync=False)
# (i, j) @ (j,k) = (i,k)
# column major
def matmul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    k = global_id(0)
    i = global_id(1)

    acc: f32 = 0
    for j in range(a.shape[1]):
        acc += f32(a.load(i, j)) * f32(b.load(j, k))

    # (i, k)
    out.store(i, k, U(acc))

@gpu(sync=False)
# (i, j) @ (j,k) = (i,k)
def tile_matmul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    TILE: i32 = 8
    col = global_id(0)
    row = global_id(1)
    lr = local_id(0)
    lc = local_id(1)
    slot = lc * TILE + lr

    # TILE x TILE in shared memory
    tile_a: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))
    tile_b: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))

    acc: f32 = 0
    k0: i32 = 0
    # FIXME: support for k in range(0, a.cols, TILE):
    # FIXME: while k0 < a.cols is slower than saving a.cols in a variable.. need to improve hoist
    cols = a.shape[1]
    while k0 < cols:
        # load a, b
        a_val = a.load(row, k0 + lr)
        b_val = b.load(k0 + lc, col)
        # store a, b
        tile_a[slot] = f32(a_val)
        tile_b[slot] = f32(b_val)
        workgroup_barrier()

        # FIXME: manually unroll this loop
        # for k in range(TILE):
        #     acc += tile_a[lc * TILE + k] * tile_b[TILE * k + lr]
        acc += tile_a[lc * TILE + 0] * tile_b[TILE * 0 + lr]
        acc += tile_a[lc * TILE + 1] * tile_b[TILE * 1 + lr]
        acc += tile_a[lc * TILE + 2] * tile_b[TILE * 2 + lr]
        acc += tile_a[lc * TILE + 3] * tile_b[TILE * 3 + lr]
        acc += tile_a[lc * TILE + 4] * tile_b[TILE * 4 + lr]
        acc += tile_a[lc * TILE + 5] * tile_b[TILE * 5 + lr]
        acc += tile_a[lc * TILE + 6] * tile_b[TILE * 6 + lr]
        acc += tile_a[lc * TILE + 7] * tile_b[TILE * 7 + lr]

        workgroup_barrier()
        k0 += TILE

    # (i, k)
    out.store(row, col, U(acc))

@gpu(sync=False)
# (i, j) @ (j,k) = (i,k)
# column major
def add_matmul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N], c: TensorData[U, N]) -> None:
    k = global_id(0)
    i = global_id(1)

    acc: U = 0
    for j in range(a.shape[1]):
        acc += a.load(i, j) * b.load(j, k)

    # (i, k)
    out.store(i, k, acc + c.load(i, k))

@gpu(sync=False)
# (i, j) @ (j,k) = (i,k)
def add_tile_matmul[U, N: i32](out: TensorData[U, N], a: TensorData[U, N], b: TensorData[U, N], c: TensorData[U, N]) -> None:
    TILE: i32 = 8
    col = global_id(0)
    row = global_id(1)
    lr = local_id(0)
    lc = local_id(1)
    slot = lc * TILE + lr

    # support expression to allow for TILE * TILE * sizeof(elem)
    tile_a: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))
    tile_b: lds_ptr[f32] = lds_alloc(TILE * TILE * sizeof(f32))

    acc: f32 = 0
    k0: i32 = 0
    # FIXME: support for k in range(0, a.cols, TILE):
    # FIXME: while k0 < a.cols is slower than saving a.cols in a variable.. need to improve hoist
    cols = a.shape[1]
    while k0 < cols:
        # load a, b
        a_val = a.load(row, k0 + lr)
        b_val = b.load(k0 + lc, col)
        # store a, b
        tile_a[slot] = f32(a_val)
        tile_b[slot] = f32(b_val)
        workgroup_barrier()

        # FIXME: manually unroll this loop
        # for k in range(TILE):
        #     acc += tile_a[lc * TILE + k] * tile_b[TILE * k + lr]
        acc += tile_a[lc * TILE + 0] * tile_b[TILE * 0 + lr]
        acc += tile_a[lc * TILE + 1] * tile_b[TILE * 1 + lr]
        acc += tile_a[lc * TILE + 2] * tile_b[TILE * 2 + lr]
        acc += tile_a[lc * TILE + 3] * tile_b[TILE * 3 + lr]
        acc += tile_a[lc * TILE + 4] * tile_b[TILE * 4 + lr]
        acc += tile_a[lc * TILE + 5] * tile_b[TILE * 5 + lr]
        acc += tile_a[lc * TILE + 6] * tile_b[TILE * 6 + lr]
        acc += tile_a[lc * TILE + 7] * tile_b[TILE * 7 + lr]

        workgroup_barrier()
        k0 += TILE

    # (i, k)
    out.store(row, col, U(acc + f32(c.load(row, col))))

@gpu(sync=False)
def where[U, N: i32](out: TensorData[U, N], mask: TensorData[bool, N], a: TensorData[U, N], b: TensorData[U, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    value = a.load(row, col) if mask.load(row, col) else b.load(row, col)
    out.store(row, col, value)

@gpu(sync=False)
def where_gt[T, U, N: i32](out: TensorData[T, N], a: TensorData[U, N], b: TensorData[U, N], x: TensorData[T, N], y: TensorData[T, N]) -> None:
    row = global_id(0)
    col = global_id(1)
    condition = a.load(row, col) > b.load(row, col)
    value = x.load(row, col) if condition else y.load(row, col)
    out.store(row, col, value)

@gpu(sync=False)
# a bit hacky for rdna3 :)
def exp[U, N: i32](out: array[U], a: array[U]) -> None:
    i = global_id(0)
    log2_e: f32 = 1.4426950408889634
    out[i] = exp2(a[i] * log2_e)

@gpu(sync=False)
def sqrt[U, N: i32](out: array[U], a: array[U]) -> None:
    i = global_id(0)
    out[i] = sqrt(a[i])

# FIXME: use generics for f32 representation
@gpu(sync=False)
def sum_cols[U, N: i32](out: array[U], a: TensorData[U, N]) -> None:
    col = global_id(0)
    total: f32 = 0

    for row in range(a.shape[0]):
        total += f32(a.load(row, col))

    out[col] = U(total)

@gpu(sync=False)
def sum_rows[U, N: i32](out: array[U], a: TensorData[U, N]) -> None:
    row = global_id(0)
    total: f32 = 0

    for col in range(a.shape[1]):
        total += f32(a.load(row, col))

    out[row] = U(total)

@gpu(sync=False)
def max_cols[U, N: i32](out: array[U], a: TensorData[U, N]) -> None:
    col = global_id(0)
    best: U = a.load(0, col)

    for row in range(1, a.shape[0]):
        best = max(best, a.load(row, col))

    out[col] = best

@gpu(sync=False)
def max_rows[U, N: i32](out: array[U], a: TensorData[U, N]) -> None:
    row = global_id(0)
    best: U = a.load(row, 0)

    for col in range(1, a.shape[1]):
        best = max(best, a.load(row, col))

    out[row] = best

@gpu(sync=False)
def argmax_cols[U, N: i32](out: array[i32], a: TensorData[U, N]) -> None:
    col = global_id(0)
    best: U = a.load(0, col)
    best_index: i32 = 0

    for row in range(1, a.shape[0]):
        value = a.load(row, col)
        # FIXME: or we could use if statement?
        better = value > best
        best = value if better else best
        best_index = row if better else best_index

    out[col] = best_index

@gpu(sync=False)
def argmax_rows[U, N: i32](out: array[i32], a: TensorData[U, N]) -> None:
    row = global_id(0)
    best: U = a.load(row, 0)
    best_index: i32 = 0

    for col in range(1, a.shape[1]):
        value = a.load(row, col)
        # FIXME: or we could use if statement?
        better = value > best
        best = value if better else best
        best_index = col if better else best_index

    out[row] = best_index
