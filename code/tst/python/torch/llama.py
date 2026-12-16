# https://huggingface.co/meta-llama/Llama-3.2-1B
'''
# layers
tokenize -> embed -> attention -> MLP -> Output

# tokenize
- turns prompt into token ids (use llamas `tokenizer.json`)

# embed
- for each token id (t), fetch its vector with embedding[t]
- essentially a learned feature of a token

# rms_norm + attention
- compute `z = weight * x / sqrt(mean(x**2) + eps)`
- project z into Q, K, and V and apply ROPE to Q and K
- compute `h = x + output_proj(softmax(QK^T / sqrt(head_dim) + mask)V)`

# rms_norm + mlp
- normalize `h` to get `z` then compute `y = h + down(silu(gate(z)) * up(z))`
- where `silu(v) = v / (1 + exp(-v))`

# output
- after 16 blocks, normalize the last token vector
- compute `logit = embedding @ normalized_vector`
- pick token with id with argmax(logit) and decode it
'''
from ml.nn.rms_norm import RmsNorm

# x_data: array[f32] = [
#   3.0, 4.0, 0.0, 0.0,
#   0.0, 0.0, 6.0, 8.0,
#   0.0, 0.0, 0.0, 0.0,
# ]
# weight_data: array[f32] = [1.0, 0.5, 2.0, 1.0]
# eps: f32 = 0.00001
#
# x = Tensor(x_data, (3, 4))
# weights = Tensor(weight_data, (1, 4))
# norm = RmsNorm(weights, eps)
# y = norm.forward(x)
# y.print_shape()
# print(y)

file = File("model/llama-3.2-1b/tokenizer.json")
text = file.read_all()
file.close()

prompt = "hello. how are you?"
tokenizer = Tokenizer(text)

tokens = tokenizer.tokenize(prompt)
print(tokens)
