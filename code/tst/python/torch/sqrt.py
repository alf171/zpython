nine: f32 = 9.0
tensor = Tensor.fill((3,3), nine)

three = tensor.sqrt()
print(three[0, 0])
