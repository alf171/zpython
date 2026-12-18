from ml.eval import evaluate
srand(42)

# f32 matmul
A = Tensor.randn[bf16]((1024, 1024))
B = Tensor.randn[bf16]((1024, 1024))
C = A @ B
D = A.tile_matmul(B)

print("REGULAR MATMUL")
# print(C[0, 0])
# print(C[1, 10])
# print(C[4, 32])
# print(C[7, 63])

print(C[0, 0])
print(C[10, 10])
print(C[100, 100])
print(C[1000, 1000])
print("TILE MATMUL")
print(D[0, 0])
print(D[10, 10])
print(D[100, 100])
print(D[1000, 1000])

for i in range(10):
  C = A.tile_matmul(B)
  D = A @ B
  if i % 2 == 0:
      evaluate(C.uop)
      evaluate(D.uop)
  else:
      evaluate(D.uop)
      evaluate(C.uop)
