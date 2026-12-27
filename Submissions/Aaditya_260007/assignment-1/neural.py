from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


def sigmoid(x):
    return 1 / (1 + np.exp(-x))


rng = np.random.default_rng()

# first layer weights form a 2x2 matrix, and biases form a 2x1 column vector
w1 = rng.random((2, 2))
b1 = rng.random((2, 1))

# second layer weights form a 1x2 row vector, and a scalar bias
w2 = rng.random((1, 2))
b2 = rng.random()

# hyperparameters
lossThreshold = float(input("Target mean loss threshold: "))
learningRate = 0.5

losses = []

epoch = 0
totalLoss = float("inf")

plt.ion()
fig, ax = plt.subplots()
(line,) = ax.plot([], [], marker="o", markersize=3)
ax.set_title("XOR Training Total Loss")
ax.set_xlabel("Epoch")
ax.set_ylabel("Mean Loss")
ax.set_xlim(0, 50)
ax.set_ylim(0, 1.0)

dataset = [
    np.array([[0], [0]]),
    np.array([[0], [1]]),
    np.array([[1], [0]]),
    np.array([[1], [1]]),
]

# training loop

while totalLoss/4 > lossThreshold:
    totalLoss = 0

    for x in dataset:
        target = x[0, 0] ^ x[1, 0]

        hiddenLayerActivation = sigmoid(w1 @ x + b1)
        prediction = sigmoid((w2 @ hiddenLayerActivation).item() + b2)

        error = prediction - target
        loss = error**2
        totalLoss += loss

        # second layer weight and bias gradients
        biasGradient2 = 2 * error * prediction * (1 - prediction)
        weightGradient2 = biasGradient2 * hiddenLayerActivation.transpose()

        # first layer weight and bias gradients
        biasGradient1 = (
            biasGradient2
            * hiddenLayerActivation
            * (1 - hiddenLayerActivation)
            * w2.transpose()
        )
        weightGradient1 = biasGradient1 @ x.transpose()

        # update weights and biases
        b1 -= learningRate * biasGradient1
        w1 -= learningRate * weightGradient1

        b2 -= learningRate * biasGradient2
        w2 -= learningRate * weightGradient2

    losses.append(totalLoss/4)

    # plot

    if epoch % 50 == 0:
        xs = range(len(losses))
        line.set_data(xs, losses)
        ax.set_xlim(0, max(50, len(losses)))
        ax.set_ylim(0, max(losses) * 1.1 + 1e-6)
        ax.set_xlabel(f"Epoch\nMean Loss: {losses[-1]:.6f}")
        fig.canvas.draw_idle()
        fig.canvas.flush_events()
        plt.pause(0.001)

    epoch += 1
    rng.shuffle(dataset)

# plot

line.set_data(range(len(losses)), losses)
ax.set_xlim(0, max(50, len(losses)))
ax.set_ylim(0, max(losses) * 1.1 + 1e-6)
fig.canvas.draw_idle()

plt.ioff()
plt.show()

# save weights and biases

with open(Path(__file__).parent/"xor_weights.txt", "w", encoding="utf-8") as f:
    f.write("w1:\n")
    np.savetxt(f, w1, fmt="%.10f")
    f.write("\nb1:\n")
    np.savetxt(f, b1, fmt="%.10f")
    f.write("\nw2:\n")
    np.savetxt(f, w2, fmt="%.10f")
    f.write(f"\nb2:\n{b2:.10f}\n")

# inference and other results

dataset = [
    np.array([[0], [0]]),
    np.array([[0], [1]]),
    np.array([[1], [0]]),
    np.array([[1], [1]]),
]

print(f"Converged in {epoch} epochs (meanLoss={losses[-1]:.6f})")
for x in dataset:
    hiddenLayerActivation = sigmoid(w1 @ x + b1)
    prediction = sigmoid((w2 @ hiddenLayerActivation).item() + b2)
    print(f"{x.ravel()} -> {prediction:.4f} ({1 if prediction >= 0.5 else 0})")