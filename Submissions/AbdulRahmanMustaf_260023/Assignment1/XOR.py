import numpy as np
import matplotlib.pyplot as plt

#Simple data
X= np.array([[0, 0], [0, 1], [1, 0], [1, 1]])
y=np.array([[0], [1], [1], [0]])

#activation functions
def sigmoid(x):
    return 1 / (1 + np.exp(-x))

def sigmoid_derivative(x):
    return x * (1 - x)

#Weights and biases
np.random.seed(42)
W1 = np.random.uniform(-1, 1, (2, 2))  # Weights: Input -> Hidden
b1 = np.zeros((1, 2))                  # Biases: Hidden
W2 = np.random.uniform(-1, 1, (2, 1))  # Weights: Hidden -> Output
b2 = np.zeros((1, 1))                  # Biases: Output

learning_rate = 0.5
epochs = 10000
losses = []

#Training
for epoch in range(epochs):
    # Forward Propagation
    hidden_output = sigmoid(np.dot(X, W1) + b1)
    final_output = sigmoid(np.dot(hidden_output, W2) + b2)

    # Loss (Mean Squared Error)
    error = y - final_output
    loss = np.mean(error ** 2)
    losses.append(loss)

    # Backpropagation (Learning the weights)
    d_output = error * sigmoid_derivative(final_output)
    d_hidden = d_output.dot(W2.T) * sigmoid_derivative(hidden_output)

    # Update Weights and Biases
    W2 += hidden_output.T.dot(d_output) * learning_rate
    b2 += np.sum(d_output, axis=0, keepdims=True) * learning_rate
    W1 += X.T.dot(d_hidden) * learning_rate
    b1 += np.sum(d_hidden, axis=0, keepdims=True) * learning_rate

#Loss vs Training
plt.plot(losses)
plt.title("Loss vs. Training Iterations")
plt.xlabel("Epochs")
plt.ylabel("Mean Squared Error")
plt.grid(True)
plt.show()

#Predictions for all 4 XOR combinations
print("=== Predictions After Training ===")
for i in range(len(X)):
    print(f"Input: {X[i]} | Expected: {y[i][0]} | Predicted: {final_output[i][0]:.4f} (Rounded: {round(final_output[i][0])})")

#Final Learned Weights and Biases
print("\n=== Final Learned Parameters ===")
print("W1 (Input -> Hidden):\n", np.round(W1, 4))
print("b1 (Hidden Biases):\n", np.round(b1, 4))
print("W2 (Hidden -> Output):\n", np.round(W2, 4))
print("b2 (Output Bias):\n", np.round(b2, 4))

#Software Inference using Fixed Weights
def predict_xor(x_input, w1, bias1, w2, bias2):
    """Pure inference function: no training, just fixed math."""
    h = sigmoid(np.dot(x_input, w1) + bias1)
    out = sigmoid(np.dot(h, w2) + bias2)
    return 1 if out >= 0.5 else 0

print("\n=== Software Inference Check ===")
test_input = np.array([[1, 0]])
result = predict_xor(test_input, W1, b1, W2, b2)
print(f"Inference for [1, 0] using fixed weights -> {result}")