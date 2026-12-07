# 64-bit RISC-V Processor | Verilog HDL

A 64-bit RISC-V processor implementation using **Verilog HDL (RTL)**. This project aims to develop a functional RV64I-based processor from individual hardware modules, progressing from basic datapath components to a complete processor architecture.

The design is being developed and verified module by module using digital simulation and synthesis tools.

## Project Overview

The objective of this project is to design a 64-bit RISC-V processor, implementing its essential datapath and control components from scratch.

The initial architecture will be a **single-cycle processor**, where each instruction completes within one clock cycle. Once the single-cycle implementation is functional, the design can be extended into a pipelined architecture.

### Key Specifications

| Parameter | Specification |
|---|---|
| Architecture | RISC-V |
| ISA Target | RV64I |
| Data Width | 64-bit |
| Register Count | 32 |
| Register Width | 64-bit |
| Instruction Width | 32-bit |
| HDL | Verilog |
| Initial Architecture | Single-cycle |
| Simulation | Icarus Verilog / Verilator |
| Waveform Analysis | GTKWave |
| Synthesis | Yosys |
| Development Environment | VS Code / VSCodium |

## Architecture

The processor is planned around the following hardware components:

| Component | Description |
|---|---|
| ALU | Performs arithmetic and logical operations |
| Register File | 32 × 64-bit registers with two read ports and one write port |
| Control Unit | Generates control signals based on instruction decoding |
| ALU Control | Determines the operation performed by the ALU |
| Program Counter | Maintains the current instruction address |
| Instruction Memory | Stores and supplies processor instructions |
| Immediate Generator | Extracts and sign-extends instruction immediates |
| Data Memory | Handles memory read and write operations |
| Branch Unit | Handles conditional branching |
| Next PC Logic | Determines the next instruction address |

## Instruction Set

The intended instruction coverage is based on the RV64I base integer instruction set.

Planned instruction categories:

**Arithmetic**
- ADD
- SUB
- ADDI

**Logical**
- AND
- OR
- XOR
- ANDI

**Shift**
- SLL
- SRL
- SRA

**Memory Access**
- LD
- SD
- LW
- SW

**Branching**
- BEQ
- BNE
- BLT
- BGE

**Jump**
- JAL
- JALR

**Upper Immediate**
- LUI
- AUIPC

Instruction coverage will be expanded and verified incrementally.

## Development Progress

The project is under active development.

- [x] ALU RTL implementation
- [ ] ALU testbench and verification
- [ ] Register File (32 × 64-bit)
- [ ] Register File testbench and verification
- [ ] ALU Control Unit
- [ ] Main Control Unit
- [ ] Immediate Generator
- [ ] Program Counter
- [ ] Instruction Memory
- [ ] Data Memory
- [ ] Branch Unit
- [ ] Next PC Logic
- [ ] Processor Top Module
- [ ] Complete processor testbench
- [ ] Functional simulation
- [ ] Yosys synthesis
- [ ] Netlist generation and analysis

## Project Directory Structure

```text
RV64I_Processor/
│
├── rtl/
│   ├── alu.v
│   ├── register_file.v
│   ├── alu_control.v
│   ├── control_unit.v
│   ├── immediate_gen.v
│   ├── program_counter.v
│   ├── instruction_memory.v
│   ├── data_memory.v
│   ├── branch_unit.v
│   └── riscv_top.v
│
├── testbench/
│   ├── alu_tb.v
│   ├── register_file_tb.v
│   └── riscv_tb.v
│
├── simulation/
│
├── synthesis/
│
└── README.md
```

## Tools & Technologies

The following tools are being used throughout development:

- **Verilog HDL:** RTL design and hardware description.
- **VS Code / VSCodium:** Code development.
- **Icarus Verilog:** RTL simulation.
- **Verilator:** RTL linting and simulation.
- **GTKWave:** Waveform visualization and debugging.
- **Yosys:** Logic synthesis and netlist generation.

## Simulation

Individual modules are simulated before integration into the complete processor.

Example simulation using Icarus Verilog:

```bash
iverilog -o alu_sim rtl/alu.v testbench/alu_tb.v
```

Run the simulation:

```bash
vvp alu_sim
```

Generate and inspect waveforms using GTKWave:

```bash
gtkwave alu.vcd
```

## Future Development

After completing and verifying the single-cycle processor, the next development objectives include:

1. Converting the single-cycle architecture into a five-stage pipeline.
2. Implementing instruction and data forwarding.
3. Developing hazard detection logic.
4. Handling control hazards and pipeline stalls.
5. Performing synthesis and examining the generated netlist.
6. Evaluating hardware resource utilization and timing.

