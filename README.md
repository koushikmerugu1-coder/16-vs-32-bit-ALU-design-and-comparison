# 16-bit vs 32-bit ALU Design and Performance Comparison

Design and comparison of two combinational ALUs using Verilog HDL, Xilinx Vivado and ZedBoard (XC7Z020CLG484-1). Both designs support 16 operations with a four-bit selector and double-width output.

## Architecture

![16-bit architecture](architecture/alu16_architecture.png)
![32-bit architecture](architecture/alu32_architecture.png)

## Repository structure

- `main_modules/`: both ALU RTL modules
- `testbenches/`: both simulation testbenches
- `architecture/`: functional diagrams and original RTL schematics
- `simulation/`: original waveform screenshots
- `fpga_wrappers/`: ZedBoard top modules
- `constraints/`: XDC pin assignments
- `hardware/`: board demonstration photographs
- `power_reports/`: original Vivado power screenshots
- `results/`: comparison CSV and PNG timing/area tables
- `report/`: original uploaded project report

## Operation selection

| Select | Operation |
|---|---|
| 0000 | Addition |
| 0001 | Subtraction |
| 0010 | Multiplication |
| 0011 | Left shift |
| 0100 | Increment |
| 0101 | Decrement |
| 0110 | OR |
| 0111 | AND |
| 1000 | XOR |
| 1001 | NOT |
| 1010 | NOR |
| 1011 | NAND |
| 1100 | XNOR |
| 1101 | Rotate right |
| 1110 | Rotate left |
| 1111 | A > B |

## Simulation

Run from the repository root with Icarus Verilog:

```sh
iverilog -s alu16_tb -o alu16.vvp main_modules/alu16.v testbenches/alu16_tb.v
vvp alu16.vvp
iverilog -s alu32_tb -o alu32.vvp main_modules/alu_32.v testbenches/alu32_tb.v
vvp alu32.vvp
```

The testbenches sweep all 16 select values for one operand pair each. The 32-bit waveform screenshot uses 200 and 320, whereas the testbench uses 1000 and 500. Code is extracted from the report; it has not been rerun here.

## FPGA implementation

Create a Vivado RTL project targeting XC7Z020CLG484-1. Add the matching core, wrapper and XDC file; select `alu16_top` or `alu_32_top` as synthesis top. Verify pin assignments against the board documentation before programming. Run synthesis, implementation and bitstream generation. Four switches select the operation; eight LEDs display the low byte of the result. The wrappers use fixed operands, so synthesis may optimize away much of the core.

## Performance comparison

See [comparison data](results/comparison.csv) and the [full report](report/project_report.pdf). Power estimates are low-confidence, with invalid switching activity and thermal warnings; they are not measured consumption. Timing and resource figures are hypothetical examples, not actual synthesis results. A controlled comparison requires full-width variable-input cores and consistent constraints.

The original report swaps the captions of the 16-bit waveform and power screenshots on pages 5 and 7; the extracted images are grouped by their actual contents. The functional block diagrams are redrawn from the shared architecture on page 1.

## Comparison images

![Timing comparison (illustrative)](results/Timing_Comparison.png)

![Area comparison (illustrative)](results/Area_Comparison.png)

![Power comparison (low-confidence estimates)](power_reports/Power_Table.png)

## Verification notes

All ten original screenshots and board photos were checked against the source PDF by image content. The 16-bit RTL and power images were swapped in the previous archive; individual files and comparison panels have been rebuilt from the latest uploaded PDF; the original report is retained unchanged and still contains the caption error. No HDL simulator or Vivado run was performed for this review.
