# ⚡ 4-Bit ALU — Verilog HDL

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:141E30,100:243B55&height=200&section=header&text=4-Bit%20ALU&fontSize=55&fontColor=ffffff&animation=fadeIn&fontAlignY=35" width="100%">
</p>

<p align="center">
  <b>Arithmetic Logic Unit designed and verified using Verilog HDL</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue">
  <img src="https://img.shields.io/badge/Simulator-Icarus%20Verilog-orange">
  <img src="https://img.shields.io/badge/Waveform-EPWave-green">
  <img src="https://img.shields.io/badge/Tests-16%2F16%20Passed-success">
  <img src="https://img.shields.io/badge/Status-Verified-brightgreen">
</p>

---

## 📌 Project Overview

This project implements a **4-bit Arithmetic Logic Unit (ALU)** using Verilog HDL.

The ALU accepts two 4-bit binary inputs and performs arithmetic and logical operations according to a 3-bit operation-selection input.

The design was simulated using **Icarus Verilog** and verified using an automated functional testbench. Waveforms were analyzed using **EPWave**.

---

## 🎯 Objectives

- Design a 4-bit ALU using Verilog HDL
- Implement arithmetic operations
- Implement logical operations
- Use operation-selection logic for selecting the required function
- Create a functional verification testbench
- Generate simulation waveforms
- Perform automatic PASS/FAIL verification
- Verify all implemented operations through multiple test cases

---

## ⚙️ Features

| Feature | Status |
|---|---|
| 4-bit Addition | ✅ |
| 4-bit Subtraction | ✅ |
| 4-bit AND | ✅ |
| 4-bit OR | ✅ |
| 4-bit XOR | ✅ |
| Operation Selection | ✅ |
| Carry Output | ✅ |
| Functional Testbench | ✅ |
| Automatic PASS/FAIL | ✅ |
| Waveform Verification | ✅ |

---

## 🧠 ALU Operation Selection

The `OP` input selects the operation performed by the ALU.

| OP | Operation | Description |
|---|---|---|
| `000` | ADD | A + B |
| `001` | SUB | A - B |
| `010` | AND | A & B |
| `011` | OR | A \| B |
| `100` | XOR | A ^ B |

---

## 🏗️ ALU Architecture

```text
                 ┌─────────────────────┐
        A[3:0] ─►│                     │
                 │                     │
        B[3:0] ─►│      4-BIT ALU      │──► RESULT[3:0]
                 │                     │
        OP[2:0] ─►│ Operation Selection │
                 │                     │
                 └──────────┬──────────┘
                            │
                            ▼
                      CARRY_BORROW
