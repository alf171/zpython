
class SharedMemory[T]:
    @inline
    def __init__(self) -> None:
        self.data: array[T] = lds_alloc(256)

    @inline
    def load(self, index: i32) -> T:
        return self.data[index]

    @inline
    def store(self, index: i32, value: T) -> None:
        self.data[index] = value
