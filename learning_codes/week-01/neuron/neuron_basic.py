def neuron(x1, x2, w1=4, w2=-2, b=1):  # Define neuron with default weights.
    z = w1*x1 + w2*x2 + b  # Weighted sum and bias.
    return max(0, z)  # ReLU activation.

for x1, x2 in [(2,3), (0,0), (1,5), (-2,-3), (127,-128)]:  

    #This is like Python equivalent of a Verilog testbench.
    # The list contains five tuples, each representing a pair of inputs.
    # During each iteration, Python unpacks the tuple into x1 and x2, 
    # calls the neuron function and prints the result.

    print(x1, x2, neuron(x1,x2)) 
print(neuron(2,3,w1=1))  # Demonstrate changing a weight.

# some learning
# An artificial neuron is a mathematical computational unit inspired loosely by biological neurons.
# It receives inputs, assigns "importance" to those inputs through weights, 
# adds a bias and applies an activation function.

#This is where MAC becomes useful! 
# We can break the weighted sum into successive multiply-accumulate operations.

#note, our current Python code implements inference using manually selected weights..
# There is no training happening. Right now, neuron.py only performs inference we r manually providing weights and biases, 
# and it calculates an output. Nothing is actually being learned yet :)