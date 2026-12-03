from ml.nn.module import Module
from ml.tensor import Tensor

class Linear[T](Module):
    def __init__(self, weights: Tensor[T], bias: Tensor[T]) -> None:
        self.weights: Tensor[T] = weights
        self.bias: Tensor[T] = bias
        # super().__init__()
    """
    y = x*weights^T + bias
    where x: [batch_size, in_features]
    weights: [out_features, in_features]
    bias: [out_features]
    """
    def forward(self, x: Tensor[T]) -> Tensor[T]:
        projected = x @ self.weights.transpose()
        bias = self.bias.broadcast_to((x.uop.shape[0], self.bias.uop.shape[1]))
        return projected + bias
