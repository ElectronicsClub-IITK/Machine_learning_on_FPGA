#!/usr/bin/env python3
"""
Assignment 1a: Simple Neural Network in Python (XOR)
---------------------------------------------------
"""

import math
import json
import os
import random

random.seed(42)

# -----------------------------
# XOR dataset
# -----------------------------
X = [[0.0, 0.0], [0.0, 1.0], [1.0, 0.0], [1.0, 1.0]]
Y = [[0.0], [1.0], [1.0], [0.0]]


# -----------------------------
# Activations
# -----------------------------
def sigmoid(z: float) -> float:
    if z < -500:
        z = -500
    if z > 500:
        z = 500
    return 1.0 / (1.0 + math.exp(-z))


def dsigmoid(a: float) -> float:
    # derivative using activation output a = sigmoid(z)
    return a * (1.0 - a)


def tanh(z: float) -> float:
    return math.tanh(z)


def dtanh(a: float) -> float:
    # derivative using activation output a = tanh(z)
    return 1.0 - a * a


def randn() -> float:
    # Box-Muller transform
    u1 = max(1e-12, random.random())
    u2 = random.random()
    return math.sqrt(-2.0 * math.log(u1)) * math.cos(2.0 * math.pi * u2)


# -----------------------------
# Model parameters (2-2-1)
# W1 shape conceptually: (2 inputs, 2 hidden)
# -----------------------------
W1 = [[randn() * 0.5 for _ in range(2)] for __ in range(2)]
b1 = [0.0, 0.0]
W2 = [[randn() * 0.5] for _ in range(2)]
b2 = [0.0]

lr = 0.5
epochs = 10000
losses = []


def forward(x):
    # Hidden layer: z1 = x @ W1 + b1, a1 = tanh(z1)
    z1 = [0.0, 0.0]
    a1 = [0.0, 0.0]
    for j in range(2):
        s = b1[j]
        for i in range(2):
            s += x[i] * W1[i][j]
        z1[j] = s
        a1[j] = tanh(s)

    # Output layer: z2 = a1 @ W2 + b2, a2 = sigmoid(z2)
    z2 = b2[0]
    for j in range(2):
        z2 += a1[j] * W2[j][0]
    a2 = sigmoid(z2)
    return z1, a1, z2, a2


# -----------------------------
# Training loop
# -----------------------------
for epoch in range(epochs):
    gW1 = [[0.0, 0.0], [0.0, 0.0]]
    gb1 = [0.0, 0.0]
    gW2 = [[0.0], [0.0]]
    gb2 = [0.0]
    loss_sum = 0.0

    for n in range(len(X)):
        x = X[n]
        yt = Y[n][0]
        z1, a1, z2, a2 = forward(x)

        err = a2 - yt
        loss_sum += (yt - a2) ** 2

        # Output layer delta (d/dz of MSE * sigmoid)
        dz2 = err * dsigmoid(a2)
        for j in range(2):
            gW2[j][0] += a1[j] * dz2
        gb2[0] += dz2

        # Hidden layer deltas
        dz1 = [0.0, 0.0]
        for j in range(2):
            dz1[j] = (dz2 * W2[j][0]) * dtanh(a1[j])
        for i in range(2):
            for j in range(2):
                gW1[i][j] += x[i] * dz1[j]
        for j in range(2):
            gb1[j] += dz1[j]

    loss = loss_sum / len(X)
    losses.append(loss)

    # Gradient descent update
    for j in range(2):
        W2[j][0] -= lr * gW2[j][0]
    b2[0] -= lr * gb2[0]
    for i in range(2):
        for j in range(2):
            W1[i][j] -= lr * gW1[i][j]
    for j in range(2):
        b1[j] -= lr * gb1[j]

    if epoch % 1000 == 0 or epoch == epochs - 1:
        print(f"epoch={epoch:5d} loss={loss:.8f}")


# -----------------------------
# Demonstrations
# -----------------------------
print("\n=== NETWORK ARCHITECTURE & ACTIVATIONS ===")
print("Inputs: 2 (x1, x2)")
print("Hidden layer: 2 neurons, activation = tanh")
print("Output layer: 1 neuron, activation = sigmoid")
print("Loss function: Mean Squared Error (MSE)")
print(f"Learning rate: {lr}")
print(f"Epochs: {epochs}")

print("\n=== PREDICTIONS (all 4 XOR input combinations) ===")
for n in range(len(X)):
    _, _, _, a2 = forward(X[n])
    print(
        f"input={[int(v) for v in X[n]]}  target={int(Y[n][0])}  "
        f"raw_output={a2:.6f}  rounded={int(a2 >= 0.5)}"
    )

print("\n=== FINAL LEARNED WEIGHTS AND BIASES ===")
print("W1 (input -> hidden), rows=[x1,x2], cols=[h1,h2]:")
for row in W1:
    print("  ", row)
print("b1 (hidden biases) [h1,h2]:")
print("  ", b1)
print("W2 (hidden -> output), rows=[h1,h2]:")
for row in W2:
    print("  ", row)
print("b2 (output bias):")
print("  ", b2)

# -----------------------------
# Software inference using fixed weights after training
# -----------------------------
FIXED_W1 = [row[:] for row in W1]
FIXED_b1 = b1[:]
FIXED_W2 = [row[:] for row in W2]
FIXED_b2 = b2[:]


def inference_fixed(x1: float, x2: float) -> float:
    """Inference-only function using fixed (frozen) learned parameters."""
    x = [float(x1), float(x2)]
    a1 = [0.0, 0.0]
    for j in range(2):
        s = FIXED_b1[j]
        for i in range(2):
            s += x[i] * FIXED_W1[i][j]
        a1[j] = math.tanh(s)
    z2 = FIXED_b2[0]
    for j in range(2):
        z2 += a1[j] * FIXED_W2[j][0]
    return 1.0 / (1.0 + math.exp(-z2))


print("\n=== SOFTWARE INFERENCE USING FIXED WEIGHTS ===")
for a, b in [(0, 0), (0, 1), (1, 0), (1, 1)]:
    out = inference_fixed(a, b)
    print(f"fixed_inference({a},{b}) = {out:.6f} -> class {int(out >= 0.5)}")

# -----------------------------
# Save artifacts
# -----------------------------
out_dir = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(out_dir, "loss_curve.csv"), "w", encoding="utf-8") as f:
    f.write("epoch,loss\n")
    for i, l in enumerate(losses):
        if i % 10 == 0 or i == len(losses) - 1:
            f.write(f"{i},{l:.10f}\n")

weights = {
    "architecture": "2-2-1 (tanh hidden, sigmoid output)",
    "loss": "MSE",
    "learning_rate": lr,
    "epochs": epochs,
    "final_loss": losses[-1],
    "W1": W1,
    "b1": b1,
    "W2": W2,
    "b2": b2,
}
with open(os.path.join(out_dir, "learned_weights.json"), "w", encoding="utf-8") as f:
    json.dump(weights, f, indent=2)

# Optional plot
try:
    import matplotlib

    matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    plt.figure(figsize=(7, 4))
    plt.plot(losses)
    plt.xlabel("Training iteration (epoch)")
    plt.ylabel("MSE Loss")
    plt.title("XOR Neural Network: Loss vs Training Iterations")
    plt.grid(True, alpha=0.3)
    plt.tight_layout()
    plt.savefig(os.path.join(out_dir, "loss_curve.png"), dpi=150)
    print("\nSaved: loss_curve.png")
except Exception as e:
    print(f"\n(loss_curve.png not generated: {e})")

print("Saved: loss_curve.csv, learned_weights.json")
