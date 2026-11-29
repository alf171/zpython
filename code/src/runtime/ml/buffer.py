

class Buffer[T]:
    def __init__(self, data: array[T]) -> None:
        self.data: array[T] = data

    def cpu_write(self) -> array[T]:
        gpu_wait(self.data)
        return self.data
