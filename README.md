# Digital Circuits in Verilog

A collection of digital logic circuits designed and implemented using **Verilog HDL**. This repository documents my journey of learning digital design, starting from basic logic gates and progressing towards more complex combinational and sequential circuits.

The objective is to understand how digital circuits work, implement them using Verilog, and verify their functionality through simulation.

## Repository Overview

This repository is organized into different categories of digital circuits:

### 1. Basic Logic Gates
- AND Gate
- OR Gate
- NOT Gate
- NAND Gate
- NOR Gate
- XOR Gate
- XNOR Gate

### 2. Combinational Circuits
- Half Adder
- Full Adder
- Half Subtractor
- Full Subtractor
- Multiplexers
- Demultiplexers
- Encoders and Decoders
- Comparators
- Arithmetic Circuits
- ALU

### 3. Sequential Circuits
- Latches and Flip-Flops
- Registers
- Shift Registers
- Counters
- Finite State Machines (FSMs)

*More circuits will be added as the project progresses.*

## Tools and Technologies

The following tools are used in this project:

| Tool | Purpose |
|---|---|
| Verilog HDL | Hardware description language |
| Icarus Verilog | Compiling and simulating Verilog code |
| GTKWave | Visualizing simulation waveforms |
| VS Code | Writing and editing Verilog code |
| Git and GitHub | Version control and project management |

## Installation and Setup

### 1. Install Icarus Verilog

Icarus Verilog is an open-source Verilog compiler and simulator. It is used to compile Verilog designs and execute their testbenches.

**Windows installation:**

1. Visit the [Icarus Verilog Windows download page](https://bleyer.org/icarus/).
2. Download the appropriate Windows installer (64-bit for most modern computers).
3. Run the installer.
4. Select the full installation if available.
5. Make sure the GTKWave installation option is selected.
6. Enable the option to add executable folders to the Windows PATH.
7. Complete the installation.

### 2. Install GTKWave

GTKWave is a waveform viewer used to visualize the output of Verilog simulations.

The Windows Icarus Verilog installer provides an option to install GTKWave as well. If you selected that option during installation, a separate GTKWave installation is generally not required.

You can also visit the [GTKWave website](https://gtkwave.sourceforge.net/) for additional information.

### 3. Verify Installation

Open PowerShell or Command Prompt and execute:

```powershell
iverilog -V
```

To check GTKWave:

```powershell
gtkwave --version
```

If both commands are recognized, the tools are accessible from your terminal.

If a command is not recognized, check whether the installation directories have been added to your system PATH. You may also need to restart the terminal.

## Running a Verilog Simulation

Each circuit generally contains two files:

- **Design file (`.v`):** Contains the Verilog module describing the circuit.
- **Testbench file (`_tb.v`):** Provides input test cases and checks the circuit's behaviour.

For example, consider a Full Adder:

```text
Full_Adder/
│
├── full_adder.v
└── full_adder_tb.v
```

### Step 1: Compile the Verilog Files

Open PowerShell in the directory containing the files and execute:

```powershell
iverilog -o simulation full_adder.v full_adder_tb.v
```

This compiles the design and testbench into a simulation executable named `simulation`.

### Step 2: Run the Simulation

```powershell
vvp simulation
```

The simulation results will be displayed in the terminal.

### Step 3: Generate and View Waveforms

To generate waveform data, include the following statements in your testbench:

```verilog
$dumpfile("dump.vcd");
$dumpvars(0, testbench);
```

Run the simulation and open the generated VCD file using GTKWave:

```powershell
gtkwave dump.vcd
```

GTKWave will display the signals and their transitions over simulation time.

## Learning Approach

The circuits in this repository are implemented and tested using the following workflow:

1. Understand the circuit's logic and truth table.
2. Write the Verilog design.
3. Create a testbench.
4. Compile the design using Icarus Verilog.
5. Run the simulation and verify the output.
6. Inspect the waveform using GTKWave when required.

## Future Scope

This repository will continue to expand with implementations of more advanced digital circuits, including arithmetic units, counters, registers, and finite state machines.

The aim is to build a strong foundation in digital logic design and practical Verilog hardware description.

---

**Author:** Pippo1907

**Language:** Verilog HDL
