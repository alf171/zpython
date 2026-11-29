from ml.eval import evaluate

class SGD[T]:
    def __init__(self, params: list[Tensor[T]], lr: T) -> None:
        self.params: list[Tensor[T]] = params
        self.rates: list[Tensor[T]] = []
        for param in params:
            self.rates.append(Tensor.fill(param.uop.shape, lr))

    def zero_grad(self) -> None:
        for param in self.params:
            param.grad = None

    def step(self) -> None:
        indicies: list[i32] = []
        grads: list[TensorData[T]] = []
        for i in range(len(self.params)):
            param = self.params[i]
            grad = param.grad
            if grad is not None:
                rate = self.rates[i]
                g = cast(Tensor[T], grad)
                indicies.append(i)
                grads.append(evaluate(g.uop))

        # HACK: leak!
        # param -= lr * grad
        for j in range(len(indicies)):
            i = indicies[j]
            param = evaluate(self.params[i].uop)
            rate = evaluate(self.rates[i].uop)
            param.sub_mul_inplace(rate, grads[j])
