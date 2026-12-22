
class Foo[T, N: i32]:
    # FIXME: shouldnt be required
    def __init__(self) -> None:
        pass
    def size(self) -> i32:
        return N

# intentially missing self
def size[N: i32]() -> i32:
    return N

print(size[3]())
foo = Foo[i32, 6]()
print(foo.size())
