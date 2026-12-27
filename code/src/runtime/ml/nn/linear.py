from ml.nn.module import Module
from ml.tensor import Tensor

"""
y = x*weights^T + bias
where x: [batch_size, in_features]
weights: [out_features, in_features]
bias: [out_features]
"""
class Linear[T, N](Module):
    def __init__(self, weights: Tensor[T, N], bias: Tensor[T, N]) -> None:
        self.weights: Tensor[T, N] = weights
        self.bias: Tensor[T, N] = bias
        # super().__init__()

    def forward(self, x: Tensor[T, N]) -> Tensor[T, N]:
        projected = x @ self.weights.transpose()
        bias = self.bias.broadcast_to(projected.uop.shape)
        return projected + bias
