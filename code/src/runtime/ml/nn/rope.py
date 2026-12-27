"""
freq[i] = theta^(-2i / head_dim)
angle = (start_pos + pos) * scale(freq[i])

a = x[pos, head * head_dim + i]
b = x[pos, head * head_dim + i + head_dim/2]

y[pos, head * head_dim + i] = a*cos(angle) - b*sin(angle)
y[pos, head * head_dim + i + head_dim/2] = a*sin(angle) + b*cos(angle)

where x: [seq_len, num_heads * head_dim]
freq: [head_dim/2]
cos: [seq_len, head_dim/2]
sin: [seq_len, head_dim/2]
y: [seq_len, num_heads * head_dim]
i: [0, head_dim/2)
"""
class Rope[T, N: i32](Module):
    def __init__(self, head_dim: i32, theta: i32) -> None:
        self.head_dim = head_dim
        self.theta = theta

    # calculate frequency on cpu and rotations on the gpu
    def forward(self, x: Tensor[T, N], start_pos: i32) -> Tensor[T, N]:
        pass
