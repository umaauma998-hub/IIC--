# I2C Master-Slave Communication using Verilog

## Overview

This project implements the Inter-Integrated Circuit (I²C) protocol using Verilog HDL. The design demonstrates communication between an I²C master and slave over two shared lines (SDA and SCL), supporting basic 8-bit data transmission.

## Features

- I²C Master and Slave modules
- 8-bit data transfer
- Start and Stop condition generation
- SDA and SCL communication
- ACK detection
- Verilog RTL implementation
- Testbench with simulation support

## Folder Structure

rtl/
tb/
sim/
docs/

## Signals

| Signal | Description |
|---------|-------------|
| SCL | Serial Clock |
| SDA | Serial Data |
| START | Start condition |
| STOP | Stop condition |
| ACK | Acknowledge bit |

## Simulation

Compile the RTL files and run the testbench using ModelSim, Vivado Simulator, or Icarus Verilog. View the generated waveform (`.vcd`) in GTKWave.

## Future Enhancements

- 10-bit addressing
- Multi-master support
- Clock stretching
- Repeated Start condition
- FPGA implementation