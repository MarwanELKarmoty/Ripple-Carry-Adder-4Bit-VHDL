# 4-Bit Ripple Carry Adder (VHDL)

A structural **4-Bit Ripple Carry Adder (RCA)** built in VHDL by instantiating 1-bit Full Adder components, verified with a VHDL testbench.

## Files
| File | Description |
|---|---|
| `full_adder_1bit.vhd` / `full_adder.vhd` | 1-bit Full Adder building block. |
| `ripple_carry_adder_4bit.vhd` | Structural 4-bit Ripple Carry Adder chaining four 1-bit Full Adders. |
| `tb_adder_4bit.vhd` | Testbench checking sum (`S`) and carry-out (`Cout`) across input vectors. |

## How to Simulate
Using **ModelSim / QuestaSim**:
```tcl
vlib work
vcom full_adder_1bit.vhd ripple_carry_adder_4bit.vhd tb_adder_4bit.vhd
vsim -c tb_adder_4bit -do "run -all; quit"
```
