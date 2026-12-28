from ml.indexing import index_2d
from ml.kernels import gt as _gt_gpu
from ml.kernels import ge as _ge_gpu
from ml.kernels import lt as _lt_gpu
from ml.kernels import le as _le_gpu
from ml.kernels import eq as _eq_gpu
from ml.kernels import ne as _ne_gpu
from ml.kernels import add as _add_gpu
from ml.kernels import sub as _sub_gpu
from ml.kernels import mul as _mul_gpu
from ml.kernels import sub_mul as _sub_mul_gpu
from ml.kernels import div as _div_gpu
from ml.kernels import matmul as _matmul_gpu
from ml.kernels import tile_matmul as _tile_matmul_gpu
from ml.kernels import add_tile_matmul as _add_tile_matmul_gpu
from ml.kernels import add_matmul as _add_matmul_gpu
from ml.kernels import where as _where_gpu
from ml.kernels import where_gt as _where_gt_gpu
from ml.kernels import exp as _exp_gpu
from ml.kernels import sqrt as _sqrt_gpu
from ml.kernels import sum_rows as _sum_rows_gpu
from ml.kernels import sum_cols as _sum_cols_gpu
from ml.kernels import max_rows as _max_rows_gpu
from ml.kernels import max_cols as _max_cols_gpu
from ml.kernels import argmax_rows as _argmax_rows_gpu
from ml.kernels import argmax_cols as _argmax_cols_gpu
from random import randn

class TensorData[T, N: i32]:
    def __init__(self, data: array[T], shape: vec[i32, N], stride: vec[i32, N]) -> None:
        self.data: array[T] = data
        self.shape: vec[i32, N] = shape
        self.stride: vec[i32, N] = stride

    @staticmethod
    def from_data[T, N: i32](data: array[T], shape: vec[i32, N]) -> TensorData[T, N]:
        stride: array[i32, N] = array_empty(N)
        step: i32 = 1
        for i in range(N):
            axis = N - 1 - i
            stride[axis] = step
            step *= shape[axis]
        res = TensorData[T, N](data, shape, vec[i32, N](stride))
        return res

    def broadcast_to[M: i32](self, shape: vec[i32, M]) -> TensorData[T, M]:
        # assert M >= N
        stride: array[i32, M] = array_empty(M)
        for i in range(M):
            axis = i - (M - N)
            if axis < 0:
                stride[i] = 0
            elif self.shape[axis] == 1 and shape[i] != 1:
                stride[i] = 0
            else:
                # assert self.shape[axis] == shape[i]
                stride[i] = self.stride[axis]
        return TensorData[T, M](self.data, shape, vec[i32, M](stride))

    def reshape[M: i32](self, shape: vec[i32, M]) -> TensorData[T, M]:
        # assert self.shape.product() == shape.product()
        return TensorData.from_data(self.data, shape)

    def transpose(self) -> TensorData[T, N]:
        axes: array[i32, N] = array_empty(N)
        for i in range(N):
            axes[i] = i
        if N >= 2:
            axes[N - 2] = N - 1
            axes[N - 1] = N - 2
        return self.permute(vec[i32, N](axes))

    def permute(self, axes: vec[i32, N]) -> TensorData[T, N]:
        shape: array[i32, N] = array_empty(N)
        stride: array[i32, N] = array_empty(N)
        for i in range(N):
            axis = axes[i]
            shape[i] = self.shape[axis]
            stride[i] = self.stride[axis]
        return TensorData(self.data, vec[i32, N](shape), vec[i32, N](stride))

    @inline
    def __getitem__(self, idxs: vec[i32, N]) -> T:
        return self.load(idxs[0], idxs[1])

    # HACK: tuple on gpu doesn't work b/c it requires a function call to malloc
    @inline
    def load(self, row: i32, col: i32) -> T:
        index = index_2d(row, col, self.stride[0], self.stride[1])
        return self.data[index]

    @inline
    def __setitem__(self, idxs: tuple[i32, i32], value: T) -> None:
        self.store(idxs[0], idxs[1], value)

    # HACK: tuple on gpu doesn't work b/c it requires a function call to malloc
    @inline
    def store(self, row: i32, col: i32, value: T) -> None:
        index = index_2d(row, col, self.stride[0], self.stride[1])
        self.data[index] = value

    def __gt__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _gt_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __ge__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _ge_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __lt__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _lt_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __le__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _le_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __eq__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _eq_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __ne__(self, other: TensorData[T, N]) -> TensorData[bool, N]:
        res = TensorData.empty(self.shape, False)
        _ne_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    @inline
    def numel(self) -> i32:
        count: int = 0
        for i in range(N):
            count += self.shape[i]
        return count

    # full
    @staticmethod
    def fill[T, N](shape: vec[i32, N], value: T) -> TensorData[T, N]:
        count = shape.product()
        data: array[T] = array_empty(count)
        for i in range(count):
            data[i] = value
        return TensorData.from_data(data, shape)

    # empty
    @staticmethod
    def empty[U, N](shape: vec[i32, N], t: U) -> TensorData[U, N]:
        count = shape.product()
        data: array[U] = array_empty(count)
        return TensorData.from_data(data, shape)

    @staticmethod
    def randn[T, N](shape: vec[i32, N]) -> TensorData[T, N]:
        count = shape.product()
        data: array[T] = array_empty(count)
        for i in range(count):
            data[i] = T(randn())
        return TensorData.from_data(data, shape)

    def __add__(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _add_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __sub__(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _sub_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __mul__(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _mul_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    # res = a - (b * c)
    def sub_mul(self, b: TensorData[T, N], c: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _sub_mul_gpu(res, self, b, c, (self.shape[0], self.shape[1], 1))
        return res

    # can we do this abstraction better...
    def sub_mul_inplace(self, b: TensorData[T, N], c: TensorData[T, N]) -> None:
        zero: T = 0
        _sub_mul_gpu(self, self, b, c, (self.shape[1], self.shape[0], 1))

    def __truediv__(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _div_gpu(res, self, other, (self.shape[0], self.shape[1], 1))
        return res

    def __matmul__(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        # (i, k)
        res = TensorData.empty(self.shape.replace(N-1, other.shape[N-1]), zero)
        _matmul_gpu(res, self, other, (other.shape[1], self.shape[0], 1))
        return res

    def tile_matmul(self, other: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        # (i, k)
        res = TensorData.empty(self.shape.replace(N-1, other.shape[N-1]), zero)
        _tile_matmul_gpu(res, self, other, (other.shape[1], self.shape[0], 1), (8, 8, 1))
        return res

    def add_tile_matmul(self, b: TensorData[T, N], c: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        # (i, k)
        res = TensorData.empty(self.shape.replace(N-1, b.shape[N-1]), zero)
        _add_tile_matmul_gpu(res, self, b, c, (b.shape[1], self.shape[0], 1), (8, 8, 1))
        return res

    def add_matmul(self, b: TensorData[T, N], c: TensorData[T, N]) -> TensorData[T, N]:
        zero: T = 0
        # (i, k)
        res = TensorData.empty(self.shape.replace(N-1, b.shape[N-1]), zero)
        _add_matmul_gpu(res, self, b, c, (b.shape[1], self.shape[0], 1))
        return res

    @staticmethod
    def where[U, N](condition: TensorData[bool, N], lhs: TensorData[U, N], rhs: TensorData[U, N]) -> TensorData[U, N]:
        zero: U = 0
        res = TensorData.empty(condition.shape, zero)
        _where_gpu(res, condition, lhs, rhs, (lhs.shape[0], lhs.shape[1], 1))
        return res

    @staticmethod
    def where_gt[U, V, N](a: TensorData[V, N], b: TensorData[V, N], x: TensorData[U, N], y: TensorData[U, N]) -> TensorData[U, N]:
        zero: U = 0
        res = TensorData.empty(a.shape, zero)
        _where_gt_gpu(res, a, b, x, y, (a.shape[0], a.shape[1], 1))
        return res

    def exp(self) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _exp_gpu(res.data, self.data, (self.shape[0], 1, 1))
        return res

    def sqrt(self) -> TensorData[T, N]:
        zero: T = 0
        res = TensorData.empty(self.shape, zero)
        _sqrt_gpu(res.data, self.data, (self.shape[0] * self.shape[1], 1, 1))
        return res

    # NOTE: consider support axes: array[i32]
    # keep_dims could also be supported once shape is more generic than just 2d always
    def sum(self, axis: i32) -> TensorData[T, N]:
        zero: T = 0
        out = TensorData.fill(self.shape.replace(axis, 1), zero)
        if axis == 0:
            _sum_cols_gpu(out.data, self, (self.shape[1], 1, 1))
        else:
            _sum_rows_gpu(out.data, self, (self.shape[0], 1, 1))
        return out

    def max(self, axis: i32) -> TensorData[T, N]:
        zero: T = 0
        out = TensorData.fill(self.shape.replace(axis, 1), zero)
        if axis == 0:
            _max_cols_gpu(out.data, self, (self.shape[1], 1, 1))
        else:
            _max_rows_gpu(out.data, self, (self.shape[0], 1, 1))
        return out

    def argmax(self, axis: i32) -> TensorData[i32, N]:
        zero: i32 = 0
        out = TensorData.fill(self.shape.replace(axis, 1), zero)
        if axis == 0:
            _argmax_cols_gpu(out.data, self, (self.shape[1], 1, 1))
        else:
            _argmax_rows_gpu(out.data, self, (self.shape[0], 1, 1))
        return out

    def __print__(self, end:str="\n") -> None:
        for i in range(self.shape[0]):
            for j in range(self.shape[1]):
                print(self.load(i, j), end=" ")
        print(end, end="")

