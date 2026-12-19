
w1 = -17651 / 4096
w2 = 16917 / 4096
b = -9249 / 4096

# Hard sigmoid function
def hard_sigmoid(x):

    if x <= -4:
        return 0

    elif x >= 4:
        return 1

    else:
        return 0.5 + x / 8

inputs = [
    (1, 0),
    (0, 1),
    (1, 1),
    (0.5, -1),
    (-1, 0.5),
    (2, -0.5),
    (-1, -1)
]

print("Python reference outputs")

for x1, x2 in inputs:

    total = w1*x1 + w2*x2 + b

    output = hard_sigmoid(total)

    print("Input:", x1, x2, "Output:", round(output, 4))
