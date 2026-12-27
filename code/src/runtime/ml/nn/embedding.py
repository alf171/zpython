from ml.eval import evaluate

"""
y[i, j] = weight[tokens[i], j]
where tokens: [seq_len]
weight: [vocab_size, hidden_size]
y: [seq_len, hidden_size]
"""
class Embedding[T, N]:
    def __init__(self, weight: Tensor[T, N]) -> None:
        self.weight: Tensor[T, N] = weight

    # FIXME: arange, reshape, unsqueeze
    def forward(self, tokens: list[i32]) -> Tensor[T, N]:
        weight = evaluate(self.weight.uop)
        gpu_wait(weight.data)
        rows = len(tokens)
        cols = self.weight.uop.shape[1]
        out: array[T] = array_empty(rows * cols)
        for row in range(rows):
            for col in range(cols):
                out[row * cols + col] = weight.load(tokens[row], col)
        return Tensor(out, weight.shape.replace(0, rows))

