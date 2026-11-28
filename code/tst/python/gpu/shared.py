

@gpu
def f(out: array[int]) -> None:
    arr: lds_ptr[int] = lds_alloc(256)
    arr[0] = 25
    # FIXME: diagnostics on arr.load(0)
    out[0] = arr[0]

out: array[int] = [0]
f(out, (1,1,1))
print(out[0])
