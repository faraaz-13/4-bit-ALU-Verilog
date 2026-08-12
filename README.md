<div align="center">

# ⚡ 4-BIT ALU USING VERILOG HDL

### Arithmetic Logic Unit | RTL Design | Functional Verification

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=24&duration=2500&pause=700&center=true&vCenter=true&width=800&lines=Welcome+to+my+VLSI+Project;My+First+RTL+Design+Project;4-Bit+Arithmetic+Logic+Unit;ADD+%7C+SUB+%7C+AND+%7C+OR+%7C+XOR;16%2F16+Functional+Tests+Passed" />

<br><br>

**Designed & Verified by**

# SHAIK ZAIBA FARAAZ

**B.Tech – Electronics & Communication Engineering**

</div>

---

## 📌 Project Status

| Item | Status |
|---|---|
| RTL Design | ✅ Completed |
| Arithmetic Operations | ✅ Completed |
| Logical Operations | ✅ Completed |
| MUX Selection | ✅ Completed |
| Testbench | ✅ Completed |
| Automatic Verification | ✅ Completed |
| Waveform Simulation | ✅ Completed |
| 16/16 Tests | ✅ Passed |
| GitHub Documentation | ✅ Completed |
# 📖 1. Introduction

An Arithmetic Logic Unit (ALU) is a fundamental combinational circuit
used in processors and digital systems to perform arithmetic and logical
operations.

In this project, a 4-bit ALU was designed using Verilog HDL.

The ALU accepts two 4-bit operands:

- A[3:0]
- B[3:0]

and a 3-bit operation-select input:

- OP[2:0]

Based on the value of OP, the ALU performs one of five operations:

1. Addition
2. Subtraction
3. AND
4. OR
5. XOR

The selected result is provided through:

- RESULT[3:0]

For arithmetic operations, an additional:

- CARRY_BORROW

output is provided.
# 🎯 2. Problem Statement

Design and simulate a 4-bit Arithmetic Logic Unit using Verilog HDL.

The design must:

- Accept two 4-bit binary operands.
- Perform arithmetic operations.
- Perform logical operations.
- Select the required operation using a multiplexer-based control.
- Provide a 4-bit result.
- Provide carry/borrow information for arithmetic operations.
- Be verified using a functional testbench.
- Generate simulation waveforms.
- Verify the design using automatic PASS/FAIL checking.
- # 🎯 3. Objectives

The main objectives of this project are:

- To understand the architecture of an ALU.
- To design a 4-bit combinational RTL circuit.
- To implement arithmetic operations using Verilog.
- To implement bitwise logical operations.
- To implement operation selection using a 3-bit control signal.
- To develop a functional testbench.
- To perform automatic result comparison.
- To generate VCD simulation waveforms.
- To analyze signals using EPWave.
- To document the complete RTL design and verification process.
- # ⚙️ 4. Design Specifications

| Parameter | Specification |
|---|---|
| Design Type | Combinational ALU |
| Data Width | 4 bits |
| Operand A | 4 bits |
| Operand B | 4 bits |
| Operation Select | 3 bits |
| Number of Operations | 5 |
| Result | 4 bits |
| Carry/Borrow | 1 bit |
| HDL | Verilog/SystemVerilog |
| Simulator | Icarus Verilog |
| Waveform Viewer | EPWave |
| Verification | Functional Testbench |
# 🔢 5. ALU Operation Table

| OP[2:0] | Operation | Type | Function |
|:---:|---|---|---|
| `000` | ADD | Arithmetic | `A + B` |
| `001` | SUB | Arithmetic | `A - B` |
| `010` | AND | Logical | `A & B` |
| `011` | OR | Logical | `A \| B` |
| `100` | XOR | Logical | `A ^ B` |
| `101` | Reserved | — | — |
| `110` | Reserved | — | — |
| `111` | Reserved | — | — |
# 🧩 6. ALU Block Diagram

```text
                 ┌──────────────────────┐
                 │                      │
      A[3:0] ───►│                      │
                 │                      │
      B[3:0] ───►│       4-BIT ALU      │──────► RESULT[3:0]
                 │                      │
     OP[2:0] ───►│  Operation Selector  │
                 │                      │──────► CARRY_BORROW
                 │                      │
                 └──────────────────────┘

---

# 8. INTERNAL ARCHITECTURE

```markdown
# 🏗️ 7. Internal Architecture

The ALU can be viewed as three major sections:

### 1. Arithmetic Unit

Performs:

- Addition
- Subtraction

### 2. Logical Unit

Performs:

- AND
- OR
- XOR

### 3. Operation Selection

The 3-bit OP signal determines which operation result is connected to
the final RESULT output.

```text
                         A[3:0]
                            │
              ┌─────────────┴─────────────┐
              │                           │
              ▼                           ▼
       ┌──────────────┐            ┌──────────────┐
       │  ARITHMETIC  │            │    LOGIC     │
       │     UNIT     │            │     UNIT     │
       ├──────────────┤            ├──────────────┤
B ────►│ ADD          │            │ AND          │
       │ SUB          │            │ OR           │
       └──────┬───────┘            │ XOR          │
              │                    └──────┬───────┘
              │                           │
              └────────────┬──────────────┘
                           │
                           ▼
                    ┌──────────────┐
 OP[2:0] ──────────►│     MUX      │
                    │   SELECTOR   │
                    └──────┬───────┘
                           │
                           ▼
                       RESULT[3:0]

---

# 9. MUX EXPLANATION

```markdown
# 🔀 8. MUX-Based Operation Selection

A 3-bit OP signal is used as the selection input.

The operation-selection logic behaves like a multiplexer because only
one operation result is selected and connected to RESULT at a time.

```text
       ADD_RESULT ──────┐
       SUB_RESULT ──────┤
       AND_RESULT ──────┤
       OR_RESULT  ──────┤──► MUX ───► RESULT
       XOR_RESULT ──────┘
                           ▲
                           │
                         OP[2:0]

---

# 10. EACH OPERATION

Now explain each operation separately.

## ADD

```markdown
# ➕ 9.1 Addition

### Selection

`OP = 000`

### Equation

`RESULT = A + B`

### Example

```text
A = 0011
B = 0010

   0011
 + 0010
 -------
   0101
# 🧪 12. Functional Testbench

The verification code is implemented in:

`testbench.sv`

The testbench:

1. Drives input A.
2. Drives input B.
3. Selects an operation using OP.
4. Calculates the expected result.
5. Compares it with the DUT output.
6. Reports PASS or FAIL.
7. Counts all tests.
8. Produces the final verification summary.
9. Generates a VCD waveform.
                 TESTBENCH
                     │
          ┌──────────┼──────────┐
          │          │          │
          ▼          ▼          ▼
        A[3:0]     B[3:0]     OP[2:0]
          │          │          │
          └──────────┼──────────┘
                     │
                     ▼
                 ┌───────┐
                 │  DUT  │
                 │  ALU  │
                 └───┬───┘
                     │
                     ▼
              RESULT[3:0]
                     │
                     ▼
              EXPECTED RESULT
                     │
                     ▼
                 COMPARATOR
                  /       \
               PASS       FAIL
# 🏆 13. Verification Results

The ALU was tested using 16 functional test cases.

Simulation result:

```text
===========================================
         VERIFICATION SUMMARY
===========================================

TOTAL TESTS : 16
PASSED      : 16
FAILED      : 0
RESULT      : ALL TESTS PASSED

===========================================

---

# 16. WAVEFORM

Don't just say waveform exists. Show what the reader should see.

```markdown
# 🌊 14. Waveform Verification

A VCD waveform was generated during simulation.

### Signals observed

| Signal | Width | Purpose |
|---|---:|---|
| `A[3:0]` | 4 | First operand |
| `B[3:0]` | 4 | Second operand |
| `OP[2:0]` | 3 | Operation selection |
| `RESULT[3:0]` | 4 | ALU result |
| `CARRY_BORROW` | 1 | Arithmetic carry/borrow |

The waveform was inspected using EPWave.

### Waveform Evidence

![ALU Waveform](screenshots/waveform.png)
# 📸 15. Project Evidence

## EDA Playground

![EDA Playground](screenshots/eda_playground.png)

## Automatic Verification

![PASS FAIL Result](screenshots/pass_fail.png)

# 🚀 21. Future Improvements

The ALU can be extended with:

- NOT operation
- NAND operation
- NOR operation
- XNOR operation
- Multiplication
- Division
- Increment/decrement
- Shift operations
- Comparison operations
- Zero flag
- Overflow flag
- Negative flag

The design can also be synthesized and implemented on an FPGA board.
# ✅ 22. Conclusion

A functional 4-bit Arithmetic Logic Unit was successfully designed and
verified using Verilog HDL.

The ALU implements five operations:

| OP | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |

A functional testbench was developed and 16 test cases were executed.

Final verification:

```text
TOTAL TESTS : 16
PASSED      : 16
FAILED      : 0
RESULT      : ALL TESTS PASSED

---

# 25. ABOUT ME — LAST SECTION

```markdown
# 👩‍💻 About the Developer

## SHAIK ZAIBA FARAAZ

B.Tech – Electronics & Communication Engineering

Interested in:

- VLSI
- RTL Design
- Digital Electronics
- Verilog HDL
- FPGA
- Embedded Systems

This project is part of my hands-on learning journey in VLSI and
digital hardware design.

---

<div align="center">

# ⚡ BUILD • SIMULATE • VERIFY • LEARN ⚡

### My First VLSI RTL Project

**SHAIK ZAIBA FARAAZ**

⭐ If you find this project useful, consider starring the repository.

</div>
