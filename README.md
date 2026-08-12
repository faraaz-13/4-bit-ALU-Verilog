<div align="center">

# ⚡ 4-BIT ALU USING VERILOG HDL

### 🧠 Arithmetic • Logic • MUX • RTL • Verification

<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&size=22&pause=1000&color=00C9FF&center=true&vCenter=true&width=700&lines=My+First+VLSI+RTL+Design+Project;Designed+with+Verilog+HDL;Simulated+with+Icarus+Verilog;Verified+with+16%2F16+Tests+Passed;Waveform+Verified+using+EPWave" />

<br>

![Verilog](https://img.shields.io/badge/Verilog-HDL-blue)
![RTL Design](https://img.shields.io/badge/Design-RTL-orange)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Waveform-EPWave-purple)
![Tests](https://img.shields.io/badge/Tests-16%2F16%20PASSED-success)

<br><br>

### 👩‍💻 Shaik Zaiba Faraaz

**B.Tech Electronics & Communication Engineering**

</div>

---

## 🧩 PROJECT AT A GLANCE

```text
╔══════════════════════════════════════════════════════════════╗
║                       4-BIT ALU                             ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  INPUTS                    CONTROL                 OUTPUT    ║
║                                                              ║
║  A[3:0] ───────┐                              ┌────────────┐ ║
║                │                              │            │ ║
║  B[3:0] ───────┼──────►  4-BIT ALU  ─────────► RESULT[3:0]│ ║
║                │                              │            │ ║
║  OP[2:0] ──────┘                              └─────┬──────┘ ║
║                                                     │        ║
║                                           CARRY_BORROW        ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  000 → ADD       001 → SUB       010 → AND                 ║
║  011 → OR        100 → XOR                                  ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
