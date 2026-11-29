# FPGA & Verilog Simulation Learning

This repository tracks simulation-driven Verilog and digital logic learning prior to synthesizing and deploying hardware designs on a **Sipeed Tang Nano 9K** FPGA.

## Learning Roadmap

| Status | Stage | Focus | Directory |
| :---: | :--- | :--- | :--- |
| `[ ]` | **01-Nandland** | Combinational & sequential Verilog fundamentals | [`01-nandland/`](01-nandland/) |
| `[ ]` | **02-HDLBits** | Verilog language, combinational, sequential, & FSM exercises | [`02-hdlbits/`](02-hdlbits/) |
| `[ ]` | **03-Shawn Hymel's Intro to FPGA** | Simulation-first FPGA workflows & testbenches | [`03-hymel-fpga-course/`](03-hymel-fpga-course/) |

Once stages 01–03 are complete, hardware synthesis and deployment will move to [`04-tang-nano-9k-capstone/`](04-tang-nano-9k-capstone/).

## Quick Reference: Icarus Verilog & GTKWave

Compile a design and its testbench into a simulation executable (`.vvp`):

```sh
iverilog -Wall -o sim.vvp design.v design_tb.v
```

Run the simulation to execute self-checks and generate a `.vcd` waveform dump:

```sh
vvp sim.vvp
```

Open the generated waveform in GTKWave:

```sh
gtkwave dump.vcd
```

### Test Your Local Setup

Try running the sample 4-bit counter in [`03-hymel-fpga-course/00-sim-template/`](03-hymel-fpga-course/00-sim-template/):

```sh
cd 03-hymel-fpga-course/00-sim-template
iverilog -Wall -o counter.vvp counter.v counter_tb.v
vvp counter.vvp
gtkwave counter_tb.vcd
```
