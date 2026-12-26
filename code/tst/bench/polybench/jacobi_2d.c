#include <stdio.h>
#define N 256
#define STEPS 5000
static double a[N*N],b[N*N];

int main() {
  // init grid
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) {
      a[i * N + j] = (double)(i * (j + 2) + 2) / (double)(N);
      b[i * N + j] = (double)(i * (j + 3) + 3) / (double)(N);
    }
  }
  // jacobi iterations
  for (int t = 0; t < STEPS; t++) {
    for (int i = 1; i < N-1; i++) {
      for (int j = 1; j < N-1; j++) {
        b[i * N + j] = 0.2 * (a[i*N+j] + a[(i-1)*N+j] + a[(i+1)*N+j] + a[i*N+(j-1)] + a[i*N+(j+1)]);
      }
    }
    for (int i = 1; i < N-1; i++) {
      for (int j = 1; j < N-1; j++) {
        a[i * N + j] = 0.2 * (b[i*N+j] + b[(i-1)*N+j] + b[(i+1)*N+j] + b[i*N+(j-1)] + b[i*N+(j+1)]);
      }
    }
  }
  double checksum = 0.0;
  for (int i = 0; i < N*N; i++) {
    checksum += a[i];
  }
  printf("%.12f\n", checksum);
  return 0;
}

