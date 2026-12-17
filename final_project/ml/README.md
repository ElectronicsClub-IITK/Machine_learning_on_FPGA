# ML Setup and MNIST Dataset

This folder contains the machine learning implementation for handwritten digit recognition on FPGA.

## Prerequisites

- Python 3.10 or newer (I am using Python 3.12).
- pip package manager.
- Internet connection for the initial dataset download.

## 1. Install Python

Download Python from https://www.python.org/downloads/ if not already installed.

Use standard Python instead of MSYS2 Python, because C extensions are not compatible with MSYS2's MinGW Python build. Also, MSYS2 uses pacman to manage packages and restricts direct system-wide pip installations. (I got externally-managed-environment error with MSYS2)

## 2. Install Required Libraries

Open a terminal in the main project folder and run:

```bash
python -m pip install torch torchvision matplotlib numpy scikit-learn
```

## 3. Download MNIST

Run:

```bash
python final_project/ml/data.py
```

The script automatically downloads the MNIST dataset and displays sample images.

On Windows, use `py -3.12` instead of `python` if needed. On Linux or macOS, use `python3` if needed.

## About MNIST

- Training images: 60,000
- Testing images: 10,000
- Image size: 28 × 28 pixels
- Classes: 10 (digits 0–9)

![MNIST Samples](mnist_samples.png)

The dataset is downloaded locally into the `data/` folder and is not uploaded to GitHub.