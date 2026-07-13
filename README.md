# Verilog 8-Bit Arithmetic Logic Unit (ALU)

A modular 8-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL as part of the **Modern Digital System Design** course at **Texas Tech University**. This project demonstrates modular digital design principles, hardware description language (HDL) programming, functional verification using testbenches, and simulation of arithmetic and logic operations.

---

## Project Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** capable of performing multiple arithmetic, logical, and bit manipulation operations. Each operation was implemented as an independent Verilog module, allowing for a modular and scalable architecture.

A top-level module integrates all operation modules using a multiplexer-based selection mechanism, while individual testbenches verify the correctness of each module through simulation.

---

## Features

- Modular Verilog HDL implementation
- Separate logic module for every ALU operation
- Independent testbench for each module
- Top-level ALU integration module
- Simulation waveform generation
- Clean hierarchical digital design

---

## Supported Operations

| Operation | Description |
|-----------|-------------|
| Addition | 8-bit Addition |
| Subtraction | 8-bit Subtraction |
| AND | Bitwise AND |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| INVERT | Bitwise NOT |
| Shift Left | Logical Left Shift |
| Shift Right | Logical Right Shift |
| NOP | No Operation |

---

# ALU Architecture

The ALU is organized using a modular design approach.

```
                 +-------------------+
                 |     opA (8-bit)   |
                 +-------------------+
                          │
                          │
                 +-------------------+
                 |     opB (8-bit)   |
                 +-------------------+
                          │
                          │
                +---------------------+
                |    Operation Modules|
                |
                |  Add
                |  Subtract
                |  AND
                |  OR
                |  XOR
                |  Invert
                |  Shift Left
                |  Shift Right
                |  NOP
                +---------------------+
                          │
                          ▼
                 +-------------------+
                 |    Multiplexer    |
                 +-------------------+
                          │
                          ▼
                    Result (8-bit)
```

---

## Repository Structure

```text
verilog-8bit-alu/
│
├── README.md
│
├── src/
│   ├── add.v
│   ├── sub.v
│   ├── and.v
│   ├── or.v
│   ├── xor.v
│   ├── invert.v
│   ├── shift_left.v
│   ├── shift_right.v
│   ├── nop.v
│   ├── mux.v
│   └── top.v
│
├── testbench/
│   ├── add.test.v
│   ├── sub.test.v
│   ├── and.test.v
│   ├── or.test.v
│   ├── xor.test.v
│   ├── invert.test.v
│   ├── shift_left.test.v
│   ├── shift_right.test.v
│   ├── nop.test.v
│   ├── mux.test.v
│   └── top.test.v
│
├── simulation/
│   └── alu.vcd
│
└── docs/
    └── alu-project-requirements.pdf
```

---

## Inputs and Outputs

| Signal | Width | Description |
|---------|------|-------------|
| opA | 8 bits | First operand |
| opB | 8 bits | Second operand |
| opS | Operation Select | Selects the ALU operation |
| Result | 8 bits | Output result |

---

## Functional Verification

Each logic module includes an independent testbench to verify functionality before integration into the top-level ALU.

Verification covered:

- Addition correctness
- Subtraction correctness
- Bitwise logic operations
- Shift operations
- Multiplexer functionality
- Top-level ALU integration

Simulation waveforms are included in:

```
simulation/alu.vcd
```

---

## Technologies Used

- Verilog HDL
- Digital Logic Design
- Hardware Description Language (HDL)
- Digital Circuit Simulation

---

## Skills Demonstrated

- Verilog Programming
- Modular Hardware Design
- Digital Logic Design
- Arithmetic Logic Unit Design
- Multiplexer Design
- Testbench Development
- Functional Verification
- Hierarchical Hardware Architecture
- Computer Architecture Fundamentals

---

## Assignment Requirements

This project was completed following the course specification, which required:

- Implementation of an 8-bit ALU
- Separate module for each operation
- Dedicated multiplexer module
- Single top-level integration module
- Individual testbench for every logic module
- Successful project demonstration

---

## Academic Context

**Course:** Modern Digital System Design

**Institution:** Texas Tech University

---

## Project Status

**Completed**

The ALU was successfully implemented in Verilog, verified using individual module testbenches, integrated into a top-level design, and demonstrated according to the course requirements.

---

## Future Improvements

Potential enhancements include:

- Overflow and carry flag support
- Zero and negative status flags
- Arithmetic Shift Right
- Rotate Left / Rotate Right
- Parameterized ALU width (N-bit implementation)
- FPGA implementation and hardware verification

---

## Author

**Abdullah Bin Sharif**

Computer Engineering  
Texas Tech University

---

## License

This repository is intended for educational and portfolio purposes.
