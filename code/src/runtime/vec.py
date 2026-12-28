
@struct
class vec[T, N: i32]:
    def __init__(self, data: array[T, N]) -> None:
        self.data: array[T, N] = data

    @inline
    def __getitem__(self, index: i32) -> T:
        return self.data[index]

    def __setitem__(self, index: i32, value: T) -> None:
        self.data[index] = value

    def __len__(self) -> i32:
        return N

    def replace(self, index: i32, value: T) -> vec[T, N]:
        data: array[T, N] = array_empty(N)
        for i in range(N):
            data[i] = value if i == index else self.data[i]
        return vec[T, N](data)

    def swap(self, a: i32, b: i32) -> vec[T, N]:
        data: array[T, N] = array_empty(N)
        for i in range(N):
            data[i] = self.data[i]
        data[a] = self.data[b]
        data[b] = self.data[a]
        return vec[T, N](data)

    def product(self) -> T:
        result: T = 1
        for i in range(N):
            result *= self.data[i]
        return result

    def __print__(self, end:str="") -> None:
        print('[', end="")
        for i in range(N):
            if i > 0:
                print(", ", end="")
            print(self.data[i], end="")
        print(']', end=end)
