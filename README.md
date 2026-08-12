# ⚡ My First VLSI Project — 4-Bit ALU Using Verilog

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:141E30,100:243B55&height=220&section=header&text=Welcome%20to%20My%20VLSI%20Project&fontSize=42&fontColor=ffffff&animation=fadeIn&fontAlignY=35" width="100%">
</p>

<h2 align="center">👋 Welcome!</h2>

<p align="center">
  <b>Hello, I'm Shaik Zaiba Faraaz.</b><br>
  Electronics & Communication Engineering Student | VLSI Enthusiast
</p>

<p align="center">
  This repository contains my <b>first VLSI design project</b>, where I designed,
  simulated, and functionally verified a <b>4-bit Arithmetic Logic Unit (ALU)</b>
  using Verilog HDL.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Project-My%20First%20VLSI%20Project-blue">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue">
  <img src="https://img.shields.io/badge/Simulator-Icarus%20Verilog-orange">
  <img src="https://img.shields.io/badge/Waveform-EPWave-green">
  <img src="https://img.shields.io/badge/Verification-16%2F16%20Passed-brightgreen">
</p>

---

# 🌟 About This Project

This project is my **first step into VLSI and Digital IC Design**.

The goal was to understand how a basic processor datapath component can be designed using **Hardware Description Language (HDL)**, simulated, and verified through a functional testbench.

I implemented a **4-bit Arithmetic Logic Unit (ALU)** capable of performing arithmetic and logical operations based on a 3-bit operation-selection input.

The complete design was simulated using **Icarus Verilog** and the waveforms were analyzed using **EPWave**.

---

# 🎯 Project Goals

Through this project, I aimed to learn and implement:

- Verilog HDL fundamentals
- RTL design concepts
- Combinational logic
- Arithmetic operations
- Logic operations
- Operation selection
- Testbench development
- Functional verification
- Simulation waveform analysis
- GitHub-based project documentation

---

# 🧠 What is an ALU?

An **Arithmetic Logic Unit (ALU)** is a fundamental digital circuit used in processors and digital systems.

It performs arithmetic and logical operations on binary data.

In this project, the ALU receives:

```text
A[3:0]  → 4-bit Input A
B[3:0]  → 4-bit Input B
OP[2:0] → Operation Selection
