<div align="center">

# ⚡ 4-BIT ALU USING VERILOG HDL

### 🧮 Arithmetic Logic Unit | 🔧 RTL Design | 🧪 Functional Verification

---

## 🚀 MY FIRST VLSI RTL PROJECT

### Designed & Verified by

# ⭐ SHAIK ZAIBA FARAAZ ⭐

**B.Tech – Electronics & Communication Engineering**

---

### 🔥 PROJECT HIGHLIGHTS

| 🧩 RTL Design | ➕ Arithmetic | 🔵 Logic | 🔀 MUX |
|:---:|:---:|:---:|:---:|
| ✅ | ✅ | ✅ | ✅ |

| 🧪 Testbench | 🤖 Auto Verification | 🌊 Waveform | 🏆 Result |
|:---:|:---:|:---:|:---:|
| ✅ | ✅ | ✅ | **16/16 PASS** |

---

</div>

# 📌 Project Status

| Item | Status |
|---|---|
| RTL Design | ✅ Completed |
| Arithmetic Operations | ✅ Completed |
| Logical Operations | ✅ Completed |
| MUX-Based Operation Selection | ✅ Completed |
| Functional Testbench | ✅ Completed |
| Automatic PASS/FAIL Verification | ✅ Completed |
| VCD Waveform Generation | ✅ Completed |
| EPWave Waveform Analysis | ✅ Completed |
| Functional Tests | 🏆 **16/16 Passed** |
| GitHub Documentation | ✅ Completed |

---

# 📖 1. Introduction

An **Arithmetic Logic Unit (ALU)** is a fundamental combinational
digital circuit used in processors, microcontrollers, CPUs and other
digital systems to perform arithmetic and logical operations.

In this project, a **4-bit ALU** was designed and verified using
**Verilog HDL**.

The ALU accepts two 4-bit operands:

- `A[3:0]`
- `B[3:0]`

and a 3-bit operation-select signal:

- `OP[2:0]`

Based on the value of `OP`, the ALU performs five operations:

1. ➕ Addition
2. ➖ Subtraction
3. 🔵 AND
4. 🟢 OR
5. 🟣 XOR

The selected operation produces:

- `RESULT[3:0]`
- `CARRY_BORROW`

The design was simulated using **Icarus Verilog** in **EDA Playground**,
and the generated VCD waveform was analyzed using **EPWave**.

---

# 🎯 2. Problem Statement

Design and simulate a **4-bit Arithmetic Logic Unit using Verilog HDL**
capable of performing arithmetic and logical operations.

The design must:

- Accept two 4-bit binary operands.
- Perform addition.
- Perform subtraction.
- Perform bitwise AND.
- Perform bitwise OR.
- Perform bitwise XOR.
- Select the required operation using a 3-bit control signal.
- Implement MUX-based operation selection.
- Provide a 4-bit result.
- Provide carry/borrow information for arithmetic operations.
- Include a functional testbench.
- Perform automatic PASS/FAIL verification.
- Generate simulation waveforms.
- Verify the design through waveform analysis.

---

# 🎯 3. Objectives

The main objectives of this project are:

- To understand the architecture of an Arithmetic Logic Unit.
- To design a 4-bit combinational RTL circuit.
- To implement arithmetic operations using Verilog HDL.
- To implement bitwise logical operations.
- To use a 3-bit operation-select signal.
- To implement MUX-based operation selection.
- To develop a functional testbench.
- To perform automatic expected-versus-actual comparison.
- To generate a VCD waveform.
- To analyze simulation signals using EPWave.
- To understand the RTL design and verification flow.
- To document the complete project on GitHub.

---

# ⚙️ 4. Design Specifications

| Parameter | Specification |
|---|---|
| Design | 4-bit ALU |
| Design Type | Combinational |
| HDL | Verilog/SystemVerilog |
| Operand A | 4 bits |
| Operand B | 4 bits |
| Operation Select | 3 bits |
| Number of Implemented Operations | 5 |
| Result | 4 bits |
| Carry/Borrow | 1 bit |
| Simulator | Icarus Verilog |
| Online Environment | EDA Playground |
| Waveform Viewer | EPWave |
| Waveform Format | VCD |
| Verification Method | Functional Testbench |
| Test Cases | 16 |
| Final Result | 🏆 **16/16 Passed** |

---

# 🔢 5. ALU Operation Table

The `OP[2:0]` signal determines which operation is performed.

| OP[2:0] | Operation | Type | Function |
|:---:|---|---|---|
| `000` | ➕ ADD | Arithmetic | `A + B` |
| `001` | ➖ SUB | Arithmetic | `A - B` |
| `010` | 🔵 AND | Logical | `A & B` |
| `011` | 🟢 OR | Logical | `A \| B` |
| `100` | 🟣 XOR | Logical | `A ^ B` |
| `101` | Reserved | — | — |
| `110` | Reserved | — | — |
| `111` | Reserved | — | — |

---

# 🧩 6. ALU Block Diagram

```text
                         ┌───────────────────────────┐
                         │                           │
             A[3:0] ────►                           │
                         │                           │
             B[3:0] ────►        4-BIT ALU          │────► RESULT[3:0]
                         │                           │
            OP[2:0] ────►   OPERATION SELECTION     │
                         │                           │
                         │                           │────► CARRY_BORROW
                         │                           │
                         └───────────────────────────┘
