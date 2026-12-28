from ml.uop import Uop
from ml.data import TensorData
from ml.ops import Ops
from ml.schedule import schedule
from ml.schedule import KernelPlan
from ml.schedule import KernelKind

def evaluate[T, N: i32](node: Uop[T, N]) -> TensorData[T, N]:
    if len(node.buffers) > 0:
        return node.buffers[0]

    plan = schedule(node)
    res = execute(plan)
    # execute plan here for now
    node.buffers.append(res)
    return res

def execute[T, N: i32](plan: KernelPlan[T, N]) -> TensorData[T, N]:
    if plan.kind == KernelKind.SUB_MUL:
        a = evaluate(cast(Uop[T, N], plan.inputs[0]))
        b = evaluate(cast(Uop[T, N], plan.inputs[1]))
        c = evaluate(cast(Uop[T, N], plan.inputs[2]))
        return a.sub_mul(b, c)
    if plan.kind == KernelKind.WHERE_GT:
            a = evaluate(cast(Uop[T, N], plan.inputs[0]))
            b = evaluate(cast(Uop[T, N], plan.inputs[1]))
            x = evaluate(cast(Uop[T, N], plan.inputs[2]))
            y = evaluate(cast(Uop[T, N], plan.inputs[3]))
            return TensorData.where_gt(a, b, x, y)
    if plan.kind == KernelKind.ADD_MATMUL:
        a = evaluate(cast(Uop[T, N], plan.inputs[0]))
        b = evaluate(cast(Uop[T, N], plan.inputs[1]))
        c = evaluate(cast(Uop[T, N], plan.inputs[2]))
        return a.add_matmul(b, c)
    if plan.kind == KernelKind.ADD_TILE_MATMUL:
        a = evaluate(cast(Uop[T, N], plan.inputs[0]))
        b = evaluate(cast(Uop[T, N], plan.inputs[1]))
        c = evaluate(cast(Uop[T, N], plan.inputs[2]))
        return a.add_tile_matmul(b, c)
    if plan.kind == KernelKind.TILE_MATMUL:
        a = evaluate(cast(Uop[T, N], plan.inputs[0]))
        b = evaluate(cast(Uop[T, N], plan.inputs[1]))
        # FIXME: better diagnostics for tile_matmul(b, c)
        return a.tile_matmul(b)
    node = plan.root
    return evaluate_uncached(node)

def evaluate_uncached[T, N: i32](node: Uop[T, N]) -> TensorData[T, N]:
    if node.op == Ops.BUFFER:
        return node.buffers[0]
    elif node.op == Ops.ADD:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs + rhs
    elif node.op == Ops.SUB:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs - rhs
    elif node.op == Ops.MUL:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs * rhs
    elif node.op == Ops.DIV:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs / rhs
    elif node.op == Ops.MATMUL:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs @ rhs
    elif node.op == Ops.TILE_MATMUL:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        rhs = evaluate(cast(Uop[T, N], node.src[1]))
        return lhs.tile_matmul(rhs)
    elif node.op == Ops.WHERE:
        condition = evaluate(cast(Uop[bool, N], node.src[0]))
        lhs = evaluate(cast(Uop[T, N], node.src[1]))
        rhs = evaluate(cast(Uop[T, N], node.src[2]))
        return TensorData.where(condition, lhs, rhs)
    elif node.op == Ops.GT:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs > rhs
    elif node.op == Ops.GE:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs >= rhs
    elif node.op == Ops.LT:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs < rhs
    elif node.op == Ops.LE:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs <= rhs
    elif node.op == Ops.EQ:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs == rhs
    elif node.op == Ops.NE:
        lhs = evaluate(cast(Uop[f32, N], node.src[0]))
        rhs = evaluate(cast(Uop[f32, N], node.src[1]))
        return lhs != rhs
    elif node.op == Ops.EXP:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.exp()
    elif node.op == Ops.SQRT:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.sqrt()
    elif node.op == Ops.SUM:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.sum(node.axis)
    elif node.op == Ops.MAX:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.max(node.axis)
    elif node.op == Ops.ARGMAX:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.argmax(node.axis)
    elif node.op == Ops.BROADCAST:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.broadcast_to(node.shape)
    elif node.op == Ops.RESHAPE:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.reshape(node.shape)
    elif node.op == Ops.TRANSPOSE:
        lhs = evaluate(cast(Uop[T, N], node.src[0]))
        return lhs.transpose()
