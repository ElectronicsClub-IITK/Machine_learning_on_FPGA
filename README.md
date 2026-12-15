# Machine_Learning_on_FPGA
The target of this project is to train a neural network using the MNIST dataset, and implement the inference pipeline on an FPGA. The final demonstration should allow a user to draw a digit and receive a prediction computed by the FPGA. 
# ML on FPGA

A mentored learning and implementation project progressing from Verilog fundamentals to an FPGA-based CNN accelerator for MNIST handwritten digit recognition.

## Objective

Train a CNN on a laptop, export quantized weights and biases, implement inference in FPGA hardware, and classify handwritten digits through a laptop drawing interface.

## Project Roadmap

| Week | Learning session | Implementation work | Deliverable / gate |
| :--- | :--- | :--- | :--- |
| **Current / Week 01** | Sequential vs combinational logic, FSM, RAM, MAC, training vs inference | Your existing Verilog basics + neuron experiments | Preserve as prerequisites; clean comments and README |
| **Week 02 — Real MNIST ML** | Tensors, batches, epochs, cross-entropy, convolution, pooling, train/validation/test, confusion matrix | Implement linear baseline, then exact target CNN; train MNIST; inspect wrong predictions | `train_mnist.py`, `evaluate.py`, saved model, plots, confusion matrix; CNN dimensions explainable from memory |
| **Week 03 — Hardware numbers** | Two's complement, signed multiply, overflow, accumulator bounds, fixed/integer quantization, scales | Export CNN weights; write integer-only Python CNN; create deterministic traces | `numeric_contract.md`; parameter `.mem`/`.hex`; integer accuracy close to float; golden traces |
| **Week 04 — RTL math kernels** | Signed Verilog, widening, truncation, combinational vs pipelined arithmetic, valid handshakes | 3×3 dot product, bias, ReLU, max4, argmax10; Python vector generator | ≥1,000 bit-exact randomized test vectors; no CNN integration yet |
| **Week 05 — Data movement** | Sliding windows, line buffers, BRAM/ROM, address generation, latency, flatten order | One-filter convolution → ReLU → pool; then expand filters; inspect waveforms | One complete image's conv/pool outputs match golden trace exactly |
| **Week 06 — CNN controller** | Datapath vs control, counters, memory scheduling, time multiplexing, latency/resource tradeoffs | Dense engine, accumulator, argmax, top-level FSM; full CNN simulation | 100–1,000 MNIST images match integer golden model in simulation |
| **Week 07 — Board + UART** | Synthesis vs simulation, DSP/BRAM inference, timing constraints, UART sampling, metastability basics | Blink/7-seg, UART RX/TX loopback, packet receiver, 784-byte memory test, first synthesis reports | Zero UART errors in stress test; timing passes; known image survives PC→FPGA byte-for-byte |
| **Week 08 — End-to-end MVP** | System integration and hardware/software contracts | Connect UART buffer → CNN → UART TX; build Python client; test real board | PC sends official MNIST image and receives exactly same digit as integer golden model |
| **Week 09 — Drawing application** | Domain shift and preprocessing consistency | Drawing GUI, centering/cropping/resizing, response display; test hand-written digits | Laptop drawing → FPGA → returned prediction, with latency measurement |
| **Week 10 — Architecture study** | Parallelism, pipelining, memory banking, throughput, area/time tradeoffs | Compare `LANES=1/4/8/16` or equivalent; synthesize variants | Table of DSP/BRAM/LUT, $f_{\max}$, cycles, total latency and accuracy |


## Repository Structure

- `learning_codes/` — Weekly learning sessions and implementations.
- `assignments/` — Progressive hardware and software assignments.
- `final_project/` — MNIST CNN accelerator.

## Tools and Technologies

Verilog · Python · PyTorch (planned) · Icarus Verilog · GTKWave · FPGA

## Current Progress

Week 1 — Digital logic fundamentals and introductory neural network implementations.

**Status:** Under development.
