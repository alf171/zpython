
class str:
    def __init__(self, data: array[char]) -> None:
        self.data: array[char] = data
        # exclude trailing \0
        self.size: i32 = len(self.data) - 1

    @inline
    def __getitem__(self, i: int) -> char:
        return self.data[i]

    @inline
    def __setitem__(self, i: int, c: char) -> None:
        self.data[i] = c

    @inline
    def __len__(self) -> i32:
        return self.size

    def __eq__(self, other: str) -> bool:
        if self.size != other.size:
            return False

        for i in range(self.size):
            if self.data[i] != other.data[i]:
                return False

        return True

    def __hash__(self) -> int:
        res: int = 0
        for i in range(len(self.data) - 1):
            # FIXME: replace with 2**31 - 1
            res = (res * 31 + int(self.data[i])) % (2147483647)
        return res

    # NOTE: should establish a better way to do this
    def __write__(self, fd: int, count: int) -> None:
        write(fd, self.data, count)

    def __openat__(self, dirfd: i32, flags: i32, mode: i32) -> i32:
        return openat(dirfd, self.data, flags, mode)

    def __print__(self, end:str = "\n") -> None:
        write(1, self, len(self))
        write(1, end, len(end))

    def __add__(self, other: str) -> str:
        left = len(self)
        right = len(other)
        data: array[char] = array_empty(left + right + 1)

        for i in range(left):
            data[i] = self[i]
        for j in range(right):
            data[left + j] = other[j]

        # FIXME: this shouldve been inferred
        terminator: char = '\0'
        data[left + right] = terminator
        return str(data)

    def __atoi__(self) -> i32:
        # ugly cast to move past header
        return atoi(cast(int, self.data) + 8)

    def partition(self, sep: str) -> tuple[str, str, str]:
        n = len(self)
        m = len(sep)
        # assert m > 0
        for i in range(n - m + 1):
            j = 0
            while j < m and self.data[i + j] == sep.data[j]:
                j += 1
            if j == m:
                left = self._slice(0, i)
                right = self._slice(i+m, n)
                return (left, sep, right)

        return (self, "", "")

    def _slice(self, start: int, end: int) -> str:
        size = end - start
        data: array[char] = array_empty(size + 1)
        for i in range(size):
            data[i] = self.data[start + i]
        data[size] = char(0)
        return str(data)

    # @inline
    def isalpha(self) -> bool:
        if self.size == 0:
            return False
        for i in range(self.size):
            b = self.data[i]
            # A-Z
            upper = 65 <= b and b <= 90
            # a-z
            lower = 97 <= b and b <= 122
            if not upper and not lower:
                return False
        return True

    # @inline
    def isdigit(self) -> bool:
        if self.size == 0:
            return False
        for i in range(self.size):
            b = self.data[i]
            # 0-9
            if b < 48 or 57 < b:
                return False
        return True

    # @inline
    def isspace(self) -> bool:
        if self.size == 0:
            return False
        for i in range(self.size):
            b = self.data[i]
            # space, tab, etc
            if b != 32 and (b < 9 or 13 < b):
                return False
        return True
