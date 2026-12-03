from ml.nn.module import Module
from ml.tensor import Tensor

# https://docs.pytorch.org/docs/2.15/generated/torch.nn.RMSNorm.html
class RmsNorm(Module):
    def __init__(self, weights: Tensor[f32], eps: f32) -> None:
        self.weights: Tensor[f32] = weights
        self.eps: f32 = eps
        # super().__init__()
    """
    rms[i] = sqrt(sum_j(x[i, j]^2) / hidden_size + eps)
    x: [num_rows, num_cols]
    weight: [hidden_size]
    rms: [num_rows, 1]
    y: [num_rows, hidden_state]
    eps: scalar added for stability
    """
    def forward(self, x: Tensor[f32]) -> Tensor[f32]:
        (rows, cols) = x.uop.shape
        # FIXME: x**2 should also work
        sum_j = (x * x).sum(1)
        mean_square = sum_j / Tensor.fill((rows, 1), f32(cols))
        rms = (mean_square + Tensor.fill((rows, 1), self.eps)).sqrt()
        return (x / rms.broadcast_to((rows, cols))) * self.weights.broadcast_to((rows, cols))
