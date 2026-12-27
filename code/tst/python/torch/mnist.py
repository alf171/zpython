# https://github.com/tinygrad/tinygrad/blob/master/examples/beautiful_mnist.py
srand(42)
batch_size: i32 = 8
learning_rate: bf16 = 0.01

def xavier_normal[T, N: i32](f_in: i32, f_out: i32) -> Tensor[T, N]:
    shape = vec[i32, N]([f_out, f_in])
    std: f32 = f32(sqrt(2.0 / float(f_in + f_out)))
    sample = Tensor.randn[T, N](shape)
    scale = Tensor.fill(shape, T(std))
    return sample * scale

def print_accuracy(step: i32, correct: i32, runs: i32) -> None:
    print("[step: ", end="")
    print(step, end="")
    print("] accuracy of ", end="")
    accuracy = 100.0 * float(correct)/float(runs)
    print(accuracy, end="")
    print("%")

# batch size 1
weight1 = xavier_normal[bf16, 2](784, 64)
bias1 = Tensor.fill(vec[i32, 2]([1, 64]), bf16(f32(0)))
# 16 -> 64
layer1 = Linear(weight1, bias1)
weight2 = xavier_normal[bf16, 2](64, 10)
bias2 = Tensor.fill(vec[i32, 2]([1,10]), bf16(f32(0)))
# 64 -> 10
layer2 = Linear(weight2, bias2)
# softmax
softmax = Softmax[f32, 2]()
# optim step
optimizer = SGD([weight1, bias1, weight2, bias2], learning_rate)

report_every: i32 = 6400
report_batches: i32 = (report_every + batch_size - 1) // batch_size

dataset = MNIST[bf16, 2]("data/mnist/train-images-idx3-ubyte", "data/mnist/train-labels-idx1-ubyte", batch_size)
seed = Tensor.fill(vec[i32, 2]([1,1]), bf16(f32(1) / f32(batch_size)))

runs = 60_000
correct = 0
for step in range(runs // batch_size):
    data, target = dataset.next()
    optimizer.zero_grad()
    y1 = layer1.forward(data)
    y2 = y1.relu()
    y3 = layer2.forward(y2)
    prediction = y3.argmax(1)
    expected = target.argmax(1)
    # FIXME: hack bc we cant coerce tuple to vec
    index = vec[i32, 2]([0,0])
    for row in range(batch_size):
        index[0] = row
        if prediction[index] == expected[index]:
            correct += 1
    if (step+1)%report_batches == 0:
        print_accuracy(step+1, correct, report_batches * batch_size)
        correct = 0
    diff = y3 - target
    loss = (diff*diff).sum(1).sum(0)
    loss.backward(seed)
    optimizer.step()

dataset.close()
