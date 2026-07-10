# Parameterized ALU Design and Verification

A parameterized Arithmetic Logic Unit (ALU) designed in Verilog HDL and verified using a self-checking testbench.

The project demonstrates RTL design, parameterized hardware development, directed verification, boundary-condition testing, and waveform-based debugging.

## Project Overview

The ALU performs eight arithmetic and logical operations selected using a 3-bit opcode.

The datapath width is parameterized using the `WIDTH` parameter, allowing the design to be configured for different operand sizes.

Default configuration:

```verilog
parameter WIDTH = 8;
```

## Supported Operations

| Opcode | Operation | Description |
|--------|-----------|-------------|
| `000` | ADD | Addition |
| `001` | SUB | Subtraction |
| `010` | AND | Bitwise AND |
| `011` | OR | Bitwise OR |
| `100` | XOR | Bitwise XOR |
| `101` | SHL | Logical left shift |
| `110` | SHR | Logical right shift |
| `111` | SLT | Unsigned set-less-than comparison |

## Project Structure

```text
01-Parameterized-ALU/
├── rtl/
│   └── alu.v
├── tb/
│   └── alu_tb.v
├── waveforms/
├── .gitignore
└── README.md
```

## RTL Design

The ALU is implemented as combinational logic using an `always @(*)` block and a `case` statement.

The operand width is controlled using the `WIDTH` parameter.

```verilog
module alu #(
    parameter WIDTH = 8
)(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [2:0] opcode,
    output reg [WIDTH-1:0] result
);
```

This allows the same RTL module to be reused for different datapath widths.

## Verification Strategy

A self-checking Verilog testbench is used to automatically compare the DUT output against expected results.

A reusable `check_result` task applies stimulus and performs result checking.

```verilog
if (result === expected_result)
```

The case equality operator is used so that unknown (`X`) and high-impedance (`Z`) values are considered during verification.

The testbench maintains automatic pass and fail counters.

## Functional Tests

The verification environment checks all eight ALU operations:

- Addition
- Subtraction
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Logical left shift
- Logical right shift
- Unsigned less-than comparison

Both true and false conditions of the less-than operation are tested.

## Edge-Case Verification

The testbench also verifies important boundary conditions:

- Addition with zero
- 8-bit addition overflow
- Subtraction underflow
- AND with zero
- OR with zero
- XOR of identical operands
- Left-shift overflow
- Right shift of the minimum non-zero value
- Equal-value comparison

A total of 18 directed tests are executed.

Expected verification summary:

```text
TESTS PASSED : 18
TESTS FAILED : 0

ALL TESTS PASSED
```

## Simulation

The design was simulated using Icarus Verilog.

Compile the RTL and testbench:

```bash
iverilog -o alu_sim.vvp rtl/alu.v tb/alu_tb.v
```

Run the simulation:

```bash
vvp alu_sim.vvp
```

## Waveform Analysis

The testbench generates a VCD waveform file.

```verilog
$dumpfile("waveforms/alu.vcd");
$dumpvars(0, alu_tb);
```

The waveform can be viewed using GTKWave:

```bash
gtkwave waveforms/alu.vcd
```

Waveform analysis was used to verify opcode transitions, operand values, and ALU output behavior.

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code
- MSYS2
- Git
- GitHub

## Verification Concepts Demonstrated

This project demonstrates:

- RTL design
- Parameterized hardware design
- Combinational logic
- DUT instantiation
- Directed testing
- Self-checking testbenches
- Reusable Verilog tasks
- Expected-result comparison
- Pass/fail tracking
- Boundary-condition verification
- Overflow and underflow testing
- Waveform analysis

## Author

Anish Dutta

B.Tech Electronics Engineering  
VLSI Technology