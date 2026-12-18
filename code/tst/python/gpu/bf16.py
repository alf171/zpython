@gpu
def fill(out: list[bf16]) -> None:
    row = global_id(0)
    col = global_id(1)
    i = row * 5 + col
    out[i] = bf16(f32(i + 256))

out: list[bf16] = [0.0] * 25

fill(out, (5, 5, 1))
for i in range(25):
    print(f32(out[i]), end=" ")
print("\n", end="")
