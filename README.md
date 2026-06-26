# Synchronous FIFO (Parameterized) - Verilog HDL

A parameterized **Synchronous First-In-First-Out (FIFO)** memory designed in Verilog HDL. The design supports configurable data width and depth, simultaneous read/write operations, overflow/underflow protection, and has been verified using a custom Verilog testbench with Icarus Verilog and GTKWave.

## Features

- Parameterized data width and FIFO depth
- Single clock synchronous FIFO
- Circular buffer implementation
- Independent read and write pointers
- Count-based Full and Empty flag generation
- Simultaneous read and write support
- Overflow and underflow protection
- Modular and synthesizable RTL design

## FIFO Architecture

```
                +----------------------+
                |      FIFO Memory     |
                |   (Register Array)   |
                +----------+-----------+
                           ^
                  +--------+--------+
                  |                 |
            Write Pointer     Read Pointer
                  |                 |
             Write Logic       Read Logic
                  \               /
                   \             /
                    +-----------+
                    |   Counter |
                    +-----------+
                         |
                 +---------------+
                 | Full / Empty  |
                 | Flag Logic    |
                 +---------------+
```

## Project Structure

```
8x8-FIFO/
│── fifo.v          # Parameterized synchronous FIFO RTL
│── fifo_tb.v       # Testbench
│── fifo.vcd        # GTKWave waveform (generated)
│── README.md
│── .gitignore
```

## Test Cases Performed

- Reset verification
- Single write operation
- Single read operation
- FIFO full condition
- FIFO overflow protection
- FIFO empty condition
- FIFO underflow protection
- Simultaneous read and write operation

## Simulation

Simulation performed using:

- Icarus Verilog
- GTKWave

Compile:

```bash
iverilog -o fifo_sim fifo.v fifo_tb.v
```

Run:

```bash
vvp fifo_sim
```

View Waveform:

```bash
gtkwave fifo.vcd
```

## Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| DATA_WIDTH | Width of each data word | 8 |
| DEPTH | Number of FIFO locations | 16 |
| ADDR_WIDTH | Address width (`$clog2(DEPTH)`) | Auto |

## Design Concepts Used

- Register Arrays
- Circular Buffer
- Read & Write Pointers
- Synchronous Sequential Logic
- Parameterized RTL
- Counter-based Status Flags
- Overflow & Underflow Handling

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave

## Future Improvements

- Asynchronous FIFO implementation
- Almost Full / Almost Empty flags
- First-Word Fall-Through (FWFT) FIFO
- Valid / Ready interface
- SystemVerilog assertions for verification