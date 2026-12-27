from ml.buffer import Buffer

def le64(data: array[char]) -> int:
    value: int = 0
    for i in range(8):
        value = value * 256 + int(data[7 - i])
    return value

class SafeTensor:
    def __init__(self, path: str) -> None:
        self.file = File(path)

        # first 8 bytes contain json header
        prefix: array[char] = array_empty(8)
        bytes_read = self.file.readinto(prefix)
        # assert bytes_read == 8:
        size = le64(prefix)
        # assert size > 0 or size < 100000000
        # read json header
        self.header = Json.loads(self.file.read_str(size))
        self.data_start: int = 8 + size

    def load[T, N: i32](self, name: str) -> Tensor[T, N]:
        entry = self.header[name]
        shape = entry["shape"].as_int_list()
        offsets = entry["data_offsets"].as_int_list()
        # assert len(offsets) == 2

        # FIXME: are these eeq?
        # if len(shape) == 2:
        #     rows = i32(shape[0])
        #     cols = i32(shape[1])
        # else:
        #     rows = i32(1)
        #     cols = i32(shape[0])
        dims: array[i32, N] = array_empty(N)
        pad = N - len(dims)
        count: int = 1
        for i in range(N):
            dims[i] = 1 if i < pad else shape[i - pad]
            count *= int(dims[i])

        data: array[T] = array_empty(count)
        self.file.seek(self.data_start + offsets[0])
        self.file.readinto(data)

        return Tensor(data, vec[i32, N](dims))

    def close(self) -> None:
        self.file.close()
