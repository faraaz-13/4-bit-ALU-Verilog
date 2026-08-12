# ⚡ 4-BIT ALU USING VERILOG HDL

<p align="center">

# 🔷 4-BIT ARITHMETIC LOGIC UNIT

### My First VLSI RTL Design Project

**Designed • Simulated • Verified**

### 👩‍💻 Shaik Zaiba Faraaz

</p>

---

## 📌 PROJECT OVERVIEW

This project implements a **4-bit Arithmetic Logic Unit (ALU)** using Verilog HDL.

The ALU performs both arithmetic and logical operations based on a
3-bit operation-selection input.

### Implemented Operations

- ➕ Addition
- ➖ Subtraction
- 🔗 AND
- 🔗 OR
- 🔗 XOR

The project also includes:

- MUX-based operation selection
- Functional verification
- Automatic PASS/FAIL checking
- 16 functional test cases
- VCD waveform generation
- EPWave waveform verification
- GitHub documentation
- Design report

---

# 📑 TABLE OF CONTENTS

1. [Problem Statement](#1-problem-statement)
2. [Project Objectives](#2-project-objectives)
3. [What is an ALU](#3-what-is-an-alu)
4. [System Block Diagram](#4-system-block-diagram)
5. [ALU Architecture](#5-alu-architecture)
6. [Input and Output Specification](#6-input-and-output-specification)
7. [ALU Operation Selection](#7-alu-operation-selection)
8. [Arithmetic Operations](#8-arithmetic-operations)
9. [Addition](#9-addition)
10. [Subtraction](#10-subtraction)
11. [Logical Operations](#11-logical-operations)
12. [AND Operation](#12-and-operation)
13. [OR Operation](#13-or-operation)
14. [XOR Operation](#14-xor-operation)
15. [Truth Tables](#15-truth-tables)
16. [Complete Operation Table](#16-complete-operation-table)
17. [ALU Working Flow Diagram](#17-alu-working-flow-diagram)
18. [RTL Design](#18-rtl-design)
19. [Testbench](#19-testbench)
20. [Verification Flow Diagram](#20-verification-flow-diagram)
21. [Functional Test Cases](#21-functional-test-cases)
22. [Automatic Verification](#22-automatic-verification)
23. [Simulation Flow](#23-simulation-flow)
24. [Waveform Verification](#24-waveform-verification)
25. [Tools Used](#25-tools-used)
26. [Project Structure](#26-project-structure)
27. [Design Report](#27-design-report)
28. [Learning Outcomes](#28-learning-outcomes)
29. [Future Improvements](#29-future-improvements)
30. [Project Status](#30-project-status)
31. [Conclusion](#31-conclusion)
32. [About Me](#32-about-me)

---

# 1. PROBLEM STATEMENT

Design and simulate a **4-bit Arithmetic Logic Unit (ALU)** capable of
performing arithmetic and logical operations.

The ALU must support:

- 4-bit addition
- 4-bit subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- MUX-based operation selection
- Functional verification
- Simulation waveform verification

---

# 2. PROJECT OBJECTIVES

The main objectives of this project are:

```text
┌─────────────────────────────────────────────┐
│              PROJECT OBJECTIVES             │
├─────────────────────────────────────────────┤
│                                             │
│ ✓ Design a 4-bit ALU                       │
│                                             │
│ ✓ Implement Addition                        │
│                                             │
│ ✓ Implement Subtraction                     │
│                                             │
│ ✓ Implement AND                             │
│                                             │
│ ✓ Implement OR                              │
│                                             │
│ ✓ Implement XOR                             │
│                                             │
│ ✓ Use OP[2:0] for operation selection       │
│                                             │
│ ✓ Develop a functional testbench            │
│                                             │
│ ✓ Perform automatic PASS/FAIL checking      │
│                                             │
│ ✓ Generate simulation waveforms             │
│                                             │
│ ✓ Verify the design using EPWave            │
│                                             │
└─────────────────────────────────────────────┘
