
class Vec[T, N: i32]:
    def __init__(self, data: array[T]) -> None:
        self.data = data

    def __getitem__(self, index: i32) -> T:
        return self.data[index]

    def __setitem__(self, index: i32, value: T) -> None:
        self.data[index] = value

    def __len__(self) -> i32:
        return N

