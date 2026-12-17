from torchvision import datasets, transforms
import matplotlib.pyplot as plt

# Download the MNIST training dataset and convert images into tensors.
train_data = datasets.MNIST(
    root="data",
    train=True,
    download=True,
    transform=transforms.ToTensor()
)

# Download the separate testing dataset.
test_data = datasets.MNIST(
    root="data",
    train=False,
    download=True,
    transform=transforms.ToTensor()
)

print("Training images:", len(train_data))
print("Testing images:", len(test_data))

# Display five samples along with their actual labels.
fig, axes = plt.subplots(1, 5, figsize=(10, 3))

for i in range(5):
    image, label = train_data[i]
    axes[i].imshow(image.squeeze(), cmap="gray")
    axes[i].set_title(f"Label: {label}")
    axes[i].axis("off")

plt.tight_layout()
plt.savefig("final_project/ml/mnist_samples.png")
plt.show()