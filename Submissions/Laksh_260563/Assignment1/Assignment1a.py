import numpy as np
import matplotlib.pyplot as plt

np.random.seed(1)

X = np.array([[0,0],[0,1],[1,0],[1,1]])
Y = np.array([[0],[1],[1],[0]])

n_in,n_hidden,n_out = 2,4,1
w1 = np.random.randn(n_in,n_hidden)
b1 = np.random.randn(1,n_hidden) * 0.1
w2 = np.random.randn(n_hidden,n_out)
b2 = np.random.randn(1,n_out) * 0.1

def sigmoid(x):
    return 1/(1+np.exp(-x))

print(f"Architecture: {n_in} inputs -> {n_hidden} hidden -> {n_out} output. Activation function is sigmoid.")


lr = 1.0
runs = 10000
losses = []
N = len(X)

for run in range(runs):

    z1 = X@w1 + b1
    a1 = sigmoid(z1)
    z2 = a1@w2 + b2
    a2 = sigmoid(z2)

    error = 1e-12
    loss = -np.mean(Y*np.log(a2+error) + (1-Y)*np.log(1-a2+error))
    losses.append(loss)

    dz2 = (a2 - Y) / N
    dw2 = a1.T @ dz2
    db2 = dz2.sum(axis=0, keepdims=True)
    da1 = dz2 @ w2.T
    dz1 = da1 * a1 * (1 - a1)
    dw1 = X.T @ dz1
    db1 = dz1.sum(axis=0, keepdims=True)

    w1 -= lr * dw1
    b1 -= lr * db1
    w2 -= lr * dw2
    b2 -= lr * db2

    if run % 1000 == 0:
        print(f"Run {run:5d}  loss = {loss:.6f}")

plt.plot(losses)
plt.xlabel("Training iteration (epoch)")
plt.ylabel("Binary cross-entropy loss")
plt.title("XOR training loss")
plt.grid(True)
plt.savefig("loss_curve.png", dpi=150)
plt.show()

a2 = sigmoid(sigmoid(X @ w1 + b1) @ w2 + b2)
print("\nx1 x2 | target | output  | rounded")
for x, t, p in zip(X, Y, a2):
    print(f"{int(x[0])}  {int(x[1])}  |   {int(t[0])}    | {p[0]:.4f} |   {int(p[0] > 0.5)}")

print("\nW1 (input->hidden):\n", w1)
print("b1:\n", b1)
print("W2 (hidden->output):\n", w2)
print("b2:\n", b2)

np.savez("xor_weights.npz", w1=w1, b1=b1, w2=w2, b2=b2)

def infer(x1, x2, params):
    """Forward pass only. No training, no gradient updates."""
    x = np.array([[x1, x2]], dtype=float)
    h = sigmoid(x @ params["w1"] + params["b1"])
    y = sigmoid(h @ params["w2"] + params["b2"])
    return y[0, 0]

params = np.load("xor_weights.npz")   # fixed weights loaded from disk
print("\nInference with frozen weights:")
for a in (0, 1):
    for b in (0, 1):
        p = infer(a, b, params)
        print(f"XOR({a},{b}) = {p:.4f} -> {int(p > 0.5)}")