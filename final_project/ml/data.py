from torchvision import datasets, transforms
import matplotlib.pyplot as plt

# Download the MNIST training dataset and convert images into tensors.
train_data = datasets.MNIST(
    root="data",
    train=True,
    download=True,
    transform=transforms.ToTensor()
)
#Note: PyTorch tensor is a numerical data structure that a neural network can process.
#Originally, MNIST pixel intensities are integers between 0 and 255. ToTensor() divides them by 255, 
# converting them into floating-point numbers between 0 and 1.
# example, 1 is white(original color value 255) and 0.753 is a light grey (192 in mnist) 


# Download the separate testing dataset.
test_data = datasets.MNIST(
    root="data",
    train=False,
    download=True,
    transform=transforms.ToTensor()
) 
# download=True tells Torchvision to download the dataset only if it isn'tyet installed... 
#so we can run this code even 10 times and it will install the data just once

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

#You can un-comment and run the code below to see the tensor form of the image (basically a matrix of numbers)

# image, label = train_data[0]

# print("Image shape:", image.shape) # 28 rows and columns and only 1 color palette (greyscale). not RGB (it has 3,28,28)
# print("Data type:", image.dtype)
# print("Minimum pixel value:", image.min())
# print("Maximum pixel value:", image.max())
# print("Image is of the number:", label)
# print(image)

plt.show()




#note
#Later, during quantization, we will convert numerical values 
# into suitable integer representations for efficient FPGA inference.