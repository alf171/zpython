from ml.eval import evaluate

class SGD[T, N: i32]:
    def __init__(self, params: list[Tensor[T, N]], lr: T) -> None:
        self.params: list[Tensor[T, N]] = params
        self.rates: list[Tensor[T, N]] = []
        for param in params:
            self.rates.append(Tensor.fill(param.uop.shape, lr))

    def zero_grad(self) -> None:
        for param in self.params:
            param.grad = None

    def step(self) -> None:
        updates: list[tuple[i32, TensorData[T, N]]] = []
        for i in range(len(self.params)):
            param = self.params[i]
            grad = param.grad
            if grad is not None:
                rate = self.rates[i]
                g = cast(Tensor[T, N], grad)
                updates.append((i, evaluate(g.uop)))

        # HACK: for array reuse. this is essentially for perf
        for update in updates:
            i = update[0]
            param = evaluate(self.params[i].uop)
            rate = evaluate(self.rates[i].uop)
            param.sub_mul_inplace(rate, update[1])
