from ml.uop import Uop
from ml.ops import Ops

class KernelKind(Enum):
    UNFUSED = 0
    SUB_MUL = 1
    WHERE_GT = 2
    ADD_MATMUL = 3
    TILE_MATMUL = 4
    ADD_TILE_MATMUL = 5

class KernelPlan[T, N: i32]:
    def __init__(self, root: Uop[T, N], kind: KernelKind, inputs: list[Uop]) -> None:
        self.root: Uop[T, N] = root
        self.kind: KernelKind = kind
        self.inputs: list[Uop] = inputs

def same_shape[T, N: i32](a: Uop[T, N], b: Uop[T, N]) -> bool:
    for i in range(N):
        if a.shape[i] != b.shape[i]:
            return False
    return True

def schedule[T, N: i32](root: Uop[T, N]) -> KernelPlan[T, N]:
    if root.op == Ops.SUB:
        a = cast(Uop[T, N], root.src[0])
        bc = cast(Uop[T, N], root.src[1])
        if bc.op == Ops.MUL and len(bc.buffers) == 0:
            b = cast(Uop[T, N], bc.src[0])
            c = cast(Uop[T, N], bc.src[1])
            if same_shape(root, a) and same_shape(root, bc) and same_shape(root, b) and same_shape(root, c):
                return KernelPlan(root, KernelKind.SUB_MUL, [a, b, c])
    if root.op == Ops.WHERE:
        bc = cast(Uop[bool, N], root.src[0])
        if bc.op == Ops.GT and len(bc.buffers) == 0:
            a = bc.src[0]
            b = bc.src[1]
            x = root.src[1]
            y = root.src[2]
            return KernelPlan(root, KernelKind.WHERE_GT, [a, b, x, y])
    if root.op == Ops.ADD:
        matmul = cast(Uop[T, N], root.src[0])
        c = cast(Uop[T, N], root.src[1])
        if matmul.op == Ops.MATMUL and len(matmul.buffers) == 0:
            if same_shape(root, matmul) and same_shape(matmul, c):
                a = matmul.src[0]
                b = cast(Uop[T, N], matmul.src[1])
                # TILE when possible!
                if root.shape[0] % 8 == 0 and root.shape[1] % 8 == 0 and b.shape[0] % 8 == 0:
                    return KernelPlan(root, KernelKind.ADD_TILE_MATMUL, [a, b, c])
                return KernelPlan(root, KernelKind.ADD_MATMUL, [a, b, c])
    if root.op == Ops.MATMUL:
        a = cast(Uop[T, N], root.src[0])
        b = cast(Uop[T, N], root.src[1])
        if root.shape[0] % 8 == 0 and root.shape[1] % 8 == 0 and b.shape[0] % 8 == 0:
            return KernelPlan(root, KernelKind.TILE_MATMUL, [a, b])

    return KernelPlan(root, KernelKind.UNFUSED, root.src)
