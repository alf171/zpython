from ml.tensor import Tensor
from ml.ops import Ops
from ml.eval import evaluate

# FIXME: support tagged unions to remove args like axis
class Uop[T, N: i32]():
    def __init__(self, src: list[Uop], op: Ops, shape: vec[i32, N], axis: i32) -> None:
        self.src: list[Uop] = src
        self.buffers: list[TensorData[T, N]] = []
        self.op: Ops = op
        self.shape: vec[i32, N] = shape
        self.axis: i32 = axis
        # FIXME: communicate this with `all_tensors` global
        self.owners: list[Tensor[T, N]] = []

    @staticmethod
    def from_data[T, N: i32](data: TensorData[T, N]) -> Uop[T, N]:
        sources: list[Uop[T, N]] = []
        node: Uop[T, N] = Uop(sources, Ops.BUFFER, data.shape, 0)
        node.buffers.append(data)
        return node

    def toposort(self) -> list[Uop]:
        visited: dict[Uop, bool] = {}
        order: list[Uop] = []
        Uop._visit(self, visited, order)
        return order

    @staticmethod
    def _visit(self: Uop, visited: dict[Uop, bool], order: list[Uop]) -> None:
        if self in visited:
            return

        for source in self.src:
            Uop._visit(source, visited, order)

        visited[self] = True
        order.append(self)

    @staticmethod
    def fill[T, N: i32](shape: vec[i32, N], value: T) -> Uop[T, N]:
        data = TensorData.fill(shape, value)
        return Uop.from_data(data)

    def __print__(self, end:str="\n") -> None:
        realized = evaluate(self)
        gpu_wait(realized.data)
        print(realized, end=end)

    def __gt__(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.GT, self.shape, 0)

    def __ge__(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.GE, self.shape, 0)

    def __lt__(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.LT, self.shape, 0)

    def __le__(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.LE, self.shape, 0)

    def eq(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.EQ, self.shape, 0)

    def ne(self, other: Uop[T, N]) -> Uop[bool, N]:
        return Uop([self, other], Ops.NE, self.shape, 0)

    def transpose(self) -> Uop[T, N]:
        shape = self.shape.swap(N-2, N-1) if N>=2 else self.shape
        # (self.shape[1], self.shape[0])
        return Uop([self], Ops.TRANSPOSE, shape, 0)

    def broadcast_to(self, shape: vec[i32, N]) -> Uop[T, N]:
        return Uop([self], Ops.BROADCAST, shape, 0)

    def reshape[M: i32](self, shape: vec[i32, M]) -> Uop[T, M]:
        return Uop([self], Ops.RESHAPE, shape, 0)

    @staticmethod
    def where[T, N: i32](condition: Uop[bool, N], lhs: Uop[T, N], rhs: Uop[T, N]) -> Uop[T, N]:
        return Uop([condition, lhs, rhs], Ops.WHERE, lhs.shape, 0)

    def __add__(self, other: Uop[T, N]) -> Uop[T, N]:
        return Uop([self, other], Ops.ADD, self.shape, 0)

    def __sub__(self, other: Uop[T, N]) -> Uop[T, N]:
        return Uop([self, other], Ops.SUB, self.shape, 0)

    def __mul__(self, other: Uop[T, N]) -> Uop[T, N]:
        return Uop([self, other], Ops.MUL, self.shape, 0)

    def __truediv__(self, other: Uop[T, N]) -> Uop[T, N]:
        return Uop([self, other], Ops.DIV, self.shape, 0)

    def __pow__(self, other: Uop[T, N]) -> Uop[T, N]:
        return Uop([self, other], Ops.POW, self.shape, 0)

    def __matmul__(self, other: Uop[T, N]) -> Uop[T, N]:
        shape = self.shape.replace(N-1, other.shape[N-1])
        return Uop([self, other], Ops.MATMUL, shape, 0)

    def tile_matmul(self, other: Uop[T, N]) -> Uop[T, N]:
        shape = self.shape.replace(N-1, other.shape[N-1])
        return Uop([self, other], Ops.TILE_MATMUL, shape, 0)

    def __neg__(self) -> Tensor[T, N]:
        minus_one_t: T = -1
        minus_one = Uop.fill(self.shape, minus_one_t)
        return self * minus_one

    def sum(self, axis: i32) -> Uop[T, N]:
        shape = self.shape.replace(axis, 1)
        return Uop([self], Ops.SUM, shape, axis)

    def max(self, axis: i32) -> Uop[T, N]:
        shape = self.shape.replace(axis, 1)
        return Uop([self], Ops.MAX, shape, axis)

    def argmax(self, axis: i32) -> Uop[T, N]:
        shape = self.shape.replace(axis, 1)
        return Uop([self], Ops.ARGMAX, shape, axis)
