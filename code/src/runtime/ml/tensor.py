from ml.data import TensorData
from ml.ops import Ops
from ml.uop import Uop
from ml.eval import evaluate
from ml.backward import grad_rule

class Tensor[T]:
    def __init__(self, data: array[T], shape: tuple[i32, i32]) -> None:
        td: TensorData[T] = TensorData(data, shape)
        self.uop: Uop[T] = Uop.from_data(td)
        self.uop.owners.append(self)
        # optional gradient
        self.grad: Tensor[T] | None = None

    @staticmethod
    def _init[U](uop: Uop[U]) -> Tensor[U]:
        result: Tensor[U] = Tensor.__new__(Tensor)
        result.uop: Uop[U] = uop
        uop.owners.append(result)
        zero: U = 0
        result.grad: Tensor[U] | None = None
        return result

    @staticmethod
    def fill[U](shape: tuple[i32, i32], value: U) -> Tensor[U]:
        return Tensor._init(Uop.fill(shape, value))

    @staticmethod
    def randn[T](shape: tuple[i32, i32]) -> Tensor[T]:
        data = TensorData.randn[T](shape)
        uop: Uop[T] = Uop.from_data(data)
        return Tensor._init(uop)

    def assign(self, value: Tensor[T]) -> Tensor[T]:
        data = evaluate(value.uop)
        uop: Uop[T] = Uop.from_data(data)
        self.uop = uop
        uop.owners.append(self)
        return self

    def backward(self, incoming_grad: Tensor[T]) -> None:
        uops = self.uop.toposort()
        grads: dict[Uop[T], Uop[T]] = {self.uop: incoming_grad.uop}
        i = len(uops)
        while i > 0:
            i -= 1
            node = cast(Uop[T], uops[i])
            # skip non differentiable stuff
            # FIXME: get continue working better
            if node in grads:
                contributions = grad_rule(node, grads[node])
                # assert len(contributions) == len(node.src)
                for j in range(len(contributions)):
                    contribution = contributions[j]
                    # FIXME: get continue working better
                    if contribution is not None:
                        incoming = cast(Uop[T], contribution)
                        source = cast(Uop[T], node.src[j])

                        if source in grads:
                            acc: Uop[T] = Uop([grads[source], incoming], Ops.ADD, source.shape, 0)
                            grads[source] = acc
                        else:
                            grads[source] = incoming

        targets: list[Tensor[T]] = []
        for enode in uops:
            node = cast(Uop[T], enode)
            for owner in node.owners:
                targets.append(owner)

        for tensor in targets:
            if tensor.uop in grads:
                tensor.grad = Tensor._init(grads[tensor.uop])

    def broadcast_to(self, shape: tuple[i32, i32]) -> Tensor[T]:
        return Tensor._init(self.uop.broadcast_to(shape))

    def transpose(self) -> Tensor[T]:
        return Tensor._init(self.uop.transpose())

    def __getitem__(self, idxs: tuple[i32, i32]) -> T:
        data = evaluate(self.uop)
        gpu_wait(data.data)
        return data[idxs]

    def __setitem__(self, idxs: tuple[i32, i32], value: T) -> None:
        data = evaluate(self.uop) 
        gpu_wait(data.data)
        data[idxs] = value

    def __gt__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop > other.uop)

    def __ge__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop >= other.uop)

    def __lt__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop < other.uop)

    def __le__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop <= other.uop)

    def __eq__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop.eq(other.uop))

    def __ne__(self, other: Tensor[T]) -> Tensor[bool]:
        return Tensor._init(self.uop.ne(other.uop))

    def __add__(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop + other.uop)

    def __sub__(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop - other.uop)

    def __mul__(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop * other.uop)

    def __truediv__(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop / other.uop)

    def __matmul__(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop @ other.uop)

    def tile_matmul(self, other: Tensor[T]) -> Tensor[T]:
        return Tensor._init(self.uop.tile_matmul(other.uop))

    def __neg__(self) -> Tensor[T]:
        return Tensor._init(-self.uop)

    @staticmethod
    def where[U](condition: Tensor[bool], lhs: Tensor[U], rhs: Tensor[U]) -> Tensor[U]:
        return Tensor._init(Uop.where(condition.uop, lhs.uop, rhs.uop))

    def relu(self) -> Tensor[T]:
        zero: T = 0
        zeros = Tensor.fill(self.uop.shape, zero)
        return Tensor.where(self > zeros, self, zeros)

    def exp(self) -> Tensor[T]:
        uop: Uop[T] = Uop([self.uop], Ops.EXP, self.uop.shape, 0)
        return Tensor._init(uop)

    def sqrt(self) -> Tensor[T]:
        uop: Uop[T] = Uop([self.uop], Ops.SQRT, self.uop.shape, 0)
        return Tensor._init(uop)

    #y=1/(1+exp(-x))
    def sigmoid(self) -> Tensor[T]:
        one: T = 1
        ones = Tensor.fill(self.uop.shape, one)
        return ones / (ones + (-self).exp())

    def silu(self) -> Tensor[T]:
        return self * self.sigmoid()

    def sum(self, axis: i32) -> Tensor[T]:
        return Tensor._init(self.uop.sum(axis))

    def max(self, axis: i32) -> Tensor[T]:
        return Tensor._init(self.uop.max(axis))

    # HACK: eager
    def argmax(self, axis: i32) -> Tensor[i32]:
        values = evaluate(self.uop)
        indicies = values.argmax(axis)
        return Tensor._init(Uop.from_data(indicies))

    def __print__(self, end:str="\n") -> None:
        print(self.uop, end=end)

    def print_shape(self) -> None:
        print("(", end = "")
        realized = evaluate(self.uop)
        gpu_wait(realized.data)
        print(realized.rows, end=", ")
        print(realized.cols, end="")
        print(")", end="\n")

