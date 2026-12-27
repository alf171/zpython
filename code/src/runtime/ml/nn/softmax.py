from ml.nn.module import Module
from ml.tensor import Tensor

class Softmax[T, N: i32](Module):
    def __init__(self) -> None:
        pass
        # super().__init__()
    """
    softmax(x_i) = e^(x_i) / sum_{j}(e^x_j)
    """
    def forward(self, x: Tensor[T, N]) -> Tensor[T, N]:
        # FIXME: make shape accessable on Tensor also!
        x_shifted = x - x.max(1).broadcast_to(x.uop.shape)
        x_exp = x_shifted.exp()
        x_sum = x_exp.sum(1).broadcast_to(x.uop.shape)
        return x_exp / x_sum
