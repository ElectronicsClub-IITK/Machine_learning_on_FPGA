# Assignment 1: Neural Networks (Python & Verilog)

## Assignment 1a: XOR Neural Network (Python)
- **Architecture:** 2 → 2 → 1 fully connected network with `Sigmoid` activations (`MSELoss`, `Adam` optimizer, 10,000 epochs).
- **Loss Curve:**
  ![Loss Curve](loss_curve.png)
- **Final Learned Weights & Biases:**
  - `W1`: `[paste W1]` | `b1`: `[paste b1]`
  - `W2`: `[paste W2]` | `b2`: `[paste b2]`
- **Predictions & Fixed-Weight Verification:**
  Both the PyTorch model and the standalone NumPy fixed-weight forward pass produced matching outputs for all four XOR inputs:
  - `(0,0) -> ~0`, `(0,1) -> ~1`, `(1,0) -> ~1`, `(1,1) -> ~0`

---

## Assignment 1b: Hardware Neuron (Verilog)

### Number Representation
Used **16-bit Signed Fixed-Point (Q8.8)** in two's complement (1 sign bit, 7 integer bits, 8 fractional bits, scale factor $2^8 = 256$).
- **Justification:** Floating-point hardware (IEEE 754) requires complex exponent alignment and normalization circuits. Signed fixed-point uses standard integer multipliers and adders, reducing area and latency while maintaining ~0.0039 precision.
- **Mapped Parameters (from Layer 2):** `w1 = 1610`, `w2 = 1608`, `b = -2326`.

### Bit-Width Documentation
| Signal | Format | Width | Purpose |
| :--- | :--- | :--- | :--- |
| `x1`, `x2` | Signed Q8.8 | 16-bit | Neuron inputs |
| `w1`, `w2`, `b` | Signed Q8.8 | 16-bit | Fixed parameters |
| `p1`, `p2` | Signed Q16.16 | 32-bit | Products (`x1*w1`, `x2*w2`) |
| `b_aligned` | Signed Q16.16 | 32-bit | Bias shifted left by 8 (`b << 8`) |
| `sum` | Signed Q18.16 | 34-bit | `p1 + p2 + b_aligned` (prevents overflow) |
| `y` | Signed Q8.8 | 16-bit | Final activated output |

### Activation Function
Implemented a **Piecewise-Linear (PWL) Sigmoid** approximation:
- $y = 0$ for $z \le -2$
- $y = 0.25z + 0.5$ for $-2 < z < 2$ (computed via `(sum >>> 10) + 128`)
- $y = 1$ for $z \ge 2$

### Verification (Verilog vs. Python)
Simulated using Icarus Verilog (`iverilog -o Veriml_sim Veriml.v Veriml_tb.v && vvp Veriml_sim`):

| `x1` | `x2` | Verilog `y` (Q8.8) | Verilog `y` (Dec) | Python Sigmoid |
| :--- | :--- | :--- | :--- | :--- |
| 1.00 | 1.00 | 256 | 1.0000 | [paste] |
| 0.75 | 0.75 | [paste] | [paste] | [paste] |
| 1.00 | 0.25 | [paste] | [paste] | [paste] |
| -1.00 | 0.50 | 0 | 0.0000 | [paste] |
| 0.00 | 0.00 | 0 | 0.0000 | [paste] |e