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
from ml.loader.safe_tensor import SafeTensor

file = File("model/llama-3.2-1b/tokenizer.json")
weights = SafeTensor("model/llama-3.2-1b/model.safetensors")
embed = Embedding(weights.load[bf16]("model.embed_tokens.weight"))
text = file.read_all()
file.close()

prompt = "hello. how are you?"
tokenizer = Tokenizer(text)
tokens = tokenizer.tokenize(prompt)
x = embed.forward(tokens)

norm_weight = weights.load[bf16]("model.layers.0.input_layernorm.weight")
norm = RmsNorm(norm_weight, f32(0.00001))
h = norm.forward(x)

Wq = weights.load[bf16]("model.layers.0.self_attn.q_proj.weight")
Wk = weights.load[bf16]("model.layers.0.self_attn.k_proj.weight")
Wv = weights.load[bf16]("model.layers.0.self_attn.v_proj.weight")

q = h @ Wq.transpose()
k = h @ Wk.transpose()
v = h @ Wv.transpose()

rope = Rope[bf16, 2](64, 500_000)
q = rope.forward(q, 0)
k = rope.forward(k, 0)

# cleanup
weights.close()
