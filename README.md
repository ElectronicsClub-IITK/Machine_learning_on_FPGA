# Machine_Learning_on_FPGA
The target of this project is to train a neural network using the MNIST dataset, and implement the inference pipeline on an FPGA. The final demonstration should allow a user to draw a digit and receive a prediction computed by the FPGA. 
# ML on FPGA

A mentored learning and implementation project progressing from Verilog fundamentals to an FPGA-based CNN accelerator for MNIST handwritten digit recognition.

## Objective

Train a CNN on a laptop, export quantized weights and biases, implement inference in FPGA hardware, and classify handwritten digits through a laptop drawing interface.

## Project Roadmap

| Week | Primary implementation 
| :--- | :--- 
| 01 | Verilog, MAC, RAM, FSM, Python neuron 
| 02 | Train and evaluate MNIST CNN
| 03 | Quantization and integer-only CNN inference 
| 04 | RTL arithmetic, convolution and pooling modules
| 05 | Dense layer, memory and full CNN controller
| 06 | Complete accelerator verification and FPGA synthesis
| 07 | Physical FPGA integration and live digit recognition


## Repository Structure

- `learning_codes/` — Weekly learning sessions and implementations.
- `assignments/` — Progressive hardware and software assignments.
- `final_project/` — MNIST CNN accelerator.

## Tools and Technologies

Verilog · Python · PyTorch (planned) · Icarus Verilog · GTKWave · FPGA

## Current Progress

Week 1 — Digital logic fundamentals and introductory neural network implementations.

## MNIST Dataset

The MNIST dataset consists of 70,000 grayscale handwritten digit images of size 28 × 28 pixels.

- Training samples: 60,000
- Testing samples: 10,000
- Classes: 10 (digits 0–9)

![MNIST Samples](final_project/ml/mnist_samples.png)