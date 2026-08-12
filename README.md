# ⚡ 4-BIT ALU USING VERILOG HDL

<p align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0F2027,50:203A43,100:2C5364&height=220&section=header&text=4-BIT%20ALU&fontSize=50&fontColor=ffffff&animation=fadeIn&fontAlignY=35" width="100%">

</p>

<p align="center">

## 👋 WELCOME TO MY FIRST VLSI PROJECT

### **4-Bit Arithmetic Logic Unit Using Verilog HDL**

**Designed • Simulated • Verified**

### 👩‍💻 Shaik Zaiba Faraaz

</p>

<p align="center">

<img src="https://img.shields.io/badge/Project-First%20VLSI%20Project-blue?style=for-the-badge">
<img src="https://img.shields.io/badge/HDL-Verilog-purple?style=for-the-badge">
<img src="https://img.shields.io/badge/Simulation-Icarus%20Verilog-orange?style=for-the-badge">
<img src="https://img.shields.io/badge/Verification-16%2F16%20PASSED-brightgreen?style=for-the-badge">
<img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge">

</p>

---

# 📑 TABLE OF CONTENTS

- [1. Project Overview](#1-project-overview)
- [2. Problem Statement](#2-problem-statement)
- [3. Project Objectives](#3-project-objectives)
- [4. What is an ALU](#4-what-is-an-alu)
- [5. ALU Architecture](#5-alu-architecture)
- [6. Input and Output Specification](#6-input-and-output-specification)
- [7. Arithmetic Unit](#7-arithmetic-unit)
- [8. Addition](#8-addition)
- [9. Subtraction](#9-subtraction)
- [10. Logical Unit](#10-logical-unit)
- [11. AND Operation](#11-and-operation)
- [12. OR Operation](#12-or-operation)
- [13. XOR Operation](#13-xor-operation)
- [14. MUX and Operation Selection](#14-mux-and-operation-selection)
- [15. Complete Operation Table](#15-complete-operation-table)
- [16. Truth Tables](#16-truth-tables)
- [17. RTL Design](#17-rtl-design)
- [18. Testbench](#18-testbench)
- [19. Verification Methodology](#19-verification-methodology)
- [20. Verification Flowchart](#20-verification-flowchart)
- [21. Test Cases](#21-test-cases)
- [22. Automatic Verification Result](#22-automatic-verification-result)
- [23. Simulation](#23-simulation)
- [24. Waveform Verification](#24-waveform-verification)
- [25. Tools Used](#25-tools-used)
- [26. Project Structure](#26-project-structure)
- [27. Design Report](#27-design-report)
- [28. Learning Outcomes](#28-learning-outcomes)
- [29. Future Improvements](#29-future-improvements)
- [30. Project Status](#30-project-status)
- [31. About Me](#31-about-me)
- [32. Conclusion](#32-conclusion)

---

# 1. PROJECT OVERVIEW

This project presents the design and functional verification of a **4-bit Arithmetic Logic Unit (ALU)** using **Verilog HDL**.

The ALU accepts two 4-bit binary inputs and performs arithmetic and logical operations according to a 3-bit operation-selection signal.

The implemented operations are:

- Addition
- Subtraction
- AND
- OR
- XOR

The project also includes:

- MUX-based operation selection
- Functional verification
- Automatic PASS/FAIL checking
- VCD waveform generation
- EPWave waveform analysis
- GitHub-based project documentation

---

# 2. PROBLEM STATEMENT

The objective of this project is to design a compact **4-bit ALU** capable of performing multiple arithmetic and logical operations using Verilog HDL.

The design must provide:

```text
A[3:0] + B[3:0] + OP[2:0]
              ↓
           4-BIT ALU
              ↓
      RESULT[3:0]
