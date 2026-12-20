import numpy as np
from torch import nn
from torch.optim import Adam
from torch import Tensor
import matplotlib.pyplot as plt
Xs=Tensor(np.array([[0,1],[0,0],[1,0],[1,1]]))
Ys=Tensor(np.array([[1],[0],[1],[0]]))

class XORModel(nn.Module):
    def __init__(self):
        super().__init__()
        self.layers=nn.Sequential(
            nn.Linear(2,2),
            nn.Sigmoid(),
            nn.Linear(2,1),
            nn.Sigmoid()
        )
        self.optimizer=Adam(self.parameters())
        self.loss=nn.MSELoss()
    def forward(self,X):
        return self.layers(X)
    def fit(self,X,Y):
        self.optimizer.zero_grad()
        y_pred=self.forward(X)
        loss=self.loss(Y,y_pred)
        loss.backward()
        self.optimizer.step()
        return loss.item()
xor_model = XORModel()
itr=10000
losses=[]
for i in range(itr):
    loss= xor_model.fit(Xs,Ys)
    losses.append(loss)
plt.plot(losses)
plt.xlabel("Training Iterations")
plt.ylabel("Loss")
plt.savefig("loss_curve.png")
for name, param in xor_model.named_parameters():
    print(name, param.data)

# 1. Extract the trained weights and biases from PyTorch into NumPy arrays
W1 = xor_model.layers[0].weight.detach().numpy()   # shape: (2, 2)
b1 = xor_model.layers[0].bias.detach().numpy()     # shape: (2,)
W2 = xor_model.layers[2].weight.detach().numpy()   # shape: (1, 2)
b2 = xor_model.layers[2].bias.detach().numpy()     # shape: (1,)

# 2. Define sigmoid manually
def sigmoid(z):
    return 1 / (1 + np.exp(-z))

# 3. Run the forward pass using those fixed weights
X_np = Xs.numpy()
hidden = sigmoid(np.dot(X_np, W1.T) + b1)          # Input -> Hidden
output = sigmoid(np.dot(hidden, W2.T) + b2)        # Hidden -> Output

print("Fixed-weight NumPy inference:\n", output)
print(xor_model(Xs))