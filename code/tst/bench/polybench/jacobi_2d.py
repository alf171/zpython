
N = 256
STEPS = 5000
A: array[float] = array_empty(N * N)
B: array[float] = array_empty(N * N)

# init grid
for i in range(N):
    for j in range(N):
        A[i * N + j] = float(i * (j + 2) + 2) / float(N)
        B[i * N + j] = float(i * (j + 3) + 3) / float(N)

# jacobi iterations
for t in range(STEPS):
    
    # A -> B
    for i in range(1, N - 1):
        for j in range(1, N - 1):
            B[i * N + j] = 0.2 * (A[i*N+j] + A[(i-1)*N+j] + A[(i+1)*N+j] + A[i*N+(j-1)] + A[i*N+(j+1)])

    # B -> A
    for i in range(1, N - 1):
        for j in range(1, N - 1):
            A[i * N + j] = 0.2 * (B[i*N+j] + B[(i-1)*N+j] + B[(i+1)*N+j] + B[i*N+(j-1)] + B[i*N+(j+1)])

checksum: float = 0.0
for i in range(N*N):
    checksum += A[i]
print(checksum)
