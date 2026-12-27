
class File:
    def __init__(self, path: str) -> None:
        self.fd: i32 = openat(-100, path, 0, 0)
        # assert self.fd >= 0

    def readinto[T](self, buffer: array[T]) -> int:
        # assert self.fd >= 0
        count = read(self.fd, buffer, int(len(buffer)) * sizeof(T))
        # assert count >= 0
        return count

    def close(self) -> None:
        if self.fd >= 0:
            result = close(self.fd)
            self.fd = i32(-1)
            # assert result == 0
    
    # read exhaustively
    def read_all(self) -> str:
        buffer: array[char] = array_empty(8192)
        data: list[char] = []
        count = self.readinto(buffer)
        while count > 0:
            for i in range(count):
                data.append(buffer[i])
            count = self.readinto(buffer)

        size = data.size
        data.append('\0')
        result = str(data.data)
        result.size = size
        return result

    # read a select amount
    def read_str(self, size: int) -> str:
        data: array[char] = array_empty(size+1)
        count = read(self.fd, data, size)
        # assert count == size:
        data[size] = '\0'
        return str(data)

    def seek(self, offset: int) -> int:
        position = lseek(self.fd, offset, 0)
        # assert position >= 0
        return position
