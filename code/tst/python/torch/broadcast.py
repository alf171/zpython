x_data: array[f32] = [10.0,20.0]
x1 = Tensor(x_data, vec[i32, 2]([1,2]))

y = x1.broadcast_to(vec[i32, 2]([3,2]))
print(y)

x2 = Tensor(x_data, vec[i32, 2]([2,1]))

y = x2.broadcast_to(vec[i32, 2]([2,3]))
print(y)

z = x2.reshape(vec[i32, 2]([1,2])).broadcast_to(vec[i32, 2]([3,2]))
print(z)
print(z.uop.shape)
