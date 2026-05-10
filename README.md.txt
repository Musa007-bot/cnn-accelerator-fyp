# CNN Accelerator RTL Project

This project implements a simplified CNN accelerator in Verilog HDL.

## Features
- 3x3 convolution engine
- Line buffers
- Sliding window generation
- PE-based MAC operations
- Partial sum accumulation
- ReLU activation
- Vivado behavioral simulation

## Verification
Waveforms demonstrate:
- pixel streaming
- weight reuse
- convolution windows
- parallel MAC operations
- partial sums
- convolution outputs

## Tools Used
- Verilog HDL
- Xilinx Vivado 2018.2
- GitHub