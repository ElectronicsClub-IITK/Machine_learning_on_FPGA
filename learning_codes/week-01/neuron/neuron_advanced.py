import math
import matplotlib.pyplot as plt

# Unlike our previous neuron.py, where we manually provided weights and biases,
# here we want the neuron to learn suitable weights and bias on its own.
# We will train a single neuron to learn the behaviour of an AND logic gate.


# -------------------- ACTIVATION FUNCTION --------------------

def sigmoid(z):

    # Sigmoid is an activation function that converts any real number
    # into a value between 0 and 1.
    # This is useful for binary classification, where we want to predict
    # whether the output belongs to class 0 or class 1.

    # math.exp(-z) calculates e raised to the power of -z.
    return 1 / (1 + math.exp(-z))


# -------------------- ARTIFICIAL NEURON --------------------

def neuron(x1, x2, w1, w2, b):

    # Each input is multiplied by its corresponding weight.
    # The weight determines how strongly and in which direction
    # an input influences the final output of the neuron.
    # The bias allows us to shift the weighted sum independently of the inputs.

    z = w1*x1 + w2*x2 + b

    # This calculation is essentially a series of MAC operations,
    # which is why MAC units are so important in neural network accelerators.

    # We pass the weighted sum through sigmoid to obtain the final prediction.
    return sigmoid(z)


# -------------------- TRAINING DATASET --------------------

# We are using the truth table of an AND gate as our training dataset.
# Each tuple contains two inputs and their corresponding correct output.
# The correct output is also called the target, label or ground truth.

dataset = [
    (0, 0, 0),
    (0, 1, 0),
    (1, 0, 0),
    (1, 1, 1)
]

# Since we are providing both the inputs and their correct outputs,
# this type of machine learning is called supervised learning.


# -------------------- INITIAL PARAMETERS --------------------

# Initially, the neuron does not know how to perform the AND operation.
# We start with some arbitrary weights and bias, which will gradually
# be modified during training to produce better predictions.

w1 = 0.1
w2 = 0.2
b = 0.0

# Weights and biases are called trainable parameters because their values
# are updated by the learning algorithm during training.


# -------------------- TRAINING SETTINGS --------------------

# The learning rate determines how large a step we take while updating
# the weights and bias after calculating the error.

lr = 0.5

# One epoch means that the neuron has gone through the entire training dataset once. 

epochs = 5000

# Unlike weights and biases, learning rate and number of epochs are
# settings that we choose before training. These are called hyperparameters.

# We create an empty list to store the average loss from every epoch,
# so that we can later visualize whether the neuron is actually learning.

loss_history = []


# -------------------- BEFORE TRAINING --------------------

print("Before training:")

# We first calculate the predictions using our initial weights and bias.
# This gives us a reference against which we can compare the trained neuron.

for x1, x2, target in dataset:
    print(x1, x2, neuron(x1, x2, w1, w2, b))


# -------------------- TRAINING LOOP --------------------

# Training is essentially a repeated process of making predictions,
# measuring how wrong those predictions are, and adjusting the parameters

for epoch in range(epochs):

    # We reset the total loss at the beginning of every epoch because
    # we want to calculate the average loss for that particular epoch.

    total_loss = 0

    # During each epoch, we go through every sample in our training dataset.
    # Python unpacks each tuple into two inputs and their expected output.

    for x1, x2, target in dataset:


        # ---------------- FORWARD PASS ----------------

        # We calculate the output of the neuron using its current weights
        # and bias. This process is called a forward pass because information
        # flows from the inputs towards the output.

        y = neuron(x1, x2, w1, w2, b)


        # ---------------- PREDICTION ERROR ----------------

        # We subtract the expected output from the predicted output
        # to determine how far our prediction is from the correct answer.

        error = y - target


        # ---------------- LOSS FUNCTION ----------------

        # We square the error so that both positive and negative errors
        # contribute positively to the loss.
        # Squaring also penalizes larger errors more strongly.

        loss = error**2

        # We add the loss of the current training sample to the total
        # loss accumulated during this epoch.

        total_loss += loss


        # ---------------- GRADIENT CALCULATION ----------------

        # A gradient tells us how the loss changes when we change
        # a particular variable or parameter.

        # Our loss function is:
        # L = (y - target)^2

        # Differentiating the loss with respect to y gives:
        # dL/dy = 2 * (y - target)

        # The derivative of the sigmoid activation function is:
        # dy/dz = y * (1 - y)

        # find how the loss changes wrt the weighted sum z
        # dL/dz = (dL/dy) * (dy/dz)

        grad = 2 * error * y * (1-y)


        # ---------------- GRADIENT DESCENT ----------------

        # Now comes the actual learning part!
        # We update the weights and bias in a direction that attempts
        # to reduce the loss.

        # The general gradient descent update equation is:
        # new_parameter = old_parameter - learning_rate * gradient

        # Since z = w1*x1 + w2*x2 + b,
        # the derivative of z wrt w1 is x1,
        # the derivative with respect to w2 is x2,
        # and the derivative wrt b is 1.

        # Therefore, we multiply grad by the corresponding input
        # to calculate the gradient for each weight.

        w1 = w1 - lr * grad * x1
        w2 = w2 - lr * grad * x2
        b = b - lr * grad

        # Notice that if x1 is zero, w1 will not change for that sample
        # because the corresponding input contributed nothing to z.

        # We update the parameters after every individual training sample.
        # This is a form of stochastic gradient descent (SGD).


    # ---------------- EPOCH LOSS ----------------

    # After processing all four samples, we divide the accumulated loss
    # by the number of samples to obtain the average training loss
    # recorded during this epoch.

    loss_history.append(total_loss / len(dataset))

    # This value is called the Mean Squared Error (MSE) averaged over
    # the predictions made during the epoch.
    # Ideally, we should observe this value decreasing during training.


# -------------------- LEARNED PARAMETERS --------------------

# After training is complete, we print the final weights and bias.
# Unlike our previous neuron.py, these values have now been learned
# from the training data instead of being manually selected by us.

print("\nFinal weights and bias:")
print("w1 =", w1)
print("w2 =", w2)
print("b  =", b)


# -------------------- AFTER TRAINING --------------------

print("\nAfter training:")

# We now perform inference using the learned weights and bias.
# Notice that we are no longer calculating gradients or updating
# the parameters because the training process is complete.

for x1, x2, target in dataset:

    y = neuron(x1, x2, w1, w2, b)

    # Sigmoid produces a continuous value between 0 and 1.
    # We round the prediction to obtain a binary class of either 0 or 1,
    # and compare it with the expected output of the AND gate.

    print(x1, x2, "Prediction:", round(y, 3),
          "Class:", round(y), "Expected:", target)


# -------------------- LOSS VISUALIZATION --------------------

# Plotting the loss against the number of epochs helps us understand
# whether the training process is improving the neuron's predictions.

# We generally expect the loss to decrease as training progresses,
# although it does not necessarily have to decrease at every single step.

plt.plot(loss_history)
plt.xlabel("Epoch")
plt.ylabel("Loss")
plt.title("Single Neuron Training")
plt.grid()
plt.show()


# -------------------- SOME LEARNING --------------------

# What exactly did our neuron learn?
# We provided examples of inputs and correct outputs, and allowed
# the neuron to adjust its parameters based on its prediction errors.

# This is the fundamental idea behind supervised machine learning.


# Training vs Inference:

# During training, we perform a forward pass, calculate the loss,
# calculate gradients and update the weights and bias.

# During inference, we only perform the forward pass using the
# already learned weights and bias. No learning takes place.


# Something to experiment with:

# 1. Change the learning rate and observe how the loss graph changes.
# 2. Reduce the number of epochs.
# 3. Change the initial weights and see whether the neuron still learns.
# 4. Try training the same neuron to learn XOR.

# Spoiler: A single sigmoid neuron cannot correctly classify all four
# XOR inputs because XOR is not linearly separable.
# This is why we need multiple neurons and hidden layers :)

##ekbaar youtube pe stochastic gradient descent, mean square error ke vid dekhlo..


#my observation:

# I initially trained the neuron with a learning rate of 0.5
# and then increased it to 0.9 while keeping the number of epochs
# and initial parameters unchanged.

# Both learning rates successfully learned the AND operation,
# but the higher learning rate produced predictions CLOSER TO ACTUAL TARGET
# to the actual target values after 5000 epochs.

# This happens because the learning rate controls the size
# of the parameter updates during gradient descent.

# Interestingly, both weights became almost equal after training,
# This reflects the fact that both "LEARNING RATE" AND "EPOCH" inputs are equally important
# in determining the output of an AND gate.

# However, we cannot conclude that increasing the learning rate
# will always improve training, since excessively large updates
# can cause instability, overshooting or activation saturation.

#if you reached here, AMAZING!! Eclub ka tempo HIGH HAI!!