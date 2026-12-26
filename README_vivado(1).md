# Testing the controller in Vivado

## Files
| File | Purpose |
|---|---|
| controller.v | Design (registered output, synchronous active-high reset) |
| controller_tb.v | Testbench applying all 16 input combinations |

## Logic
`out_next = (NOT reset) AND enable AND input_a AND input_b`

## Truth table
| case_id | reset | enable | input_a | input_b | out after rising edge |
|---|---|---|---|---|---|
| T01 | 0 | 0 | 0 | 0 | 0 |
| T02 | 0 | 0 | 0 | 1 | 0 |
| T03 | 0 | 0 | 1 | 0 | 0 |
| T04 | 0 | 0 | 1 | 1 | 0 |
| T05 | 0 | 1 | 0 | 0 | 0 |
| T06 | 0 | 1 | 0 | 1 | 0 |
| T07 | 0 | 1 | 1 | 0 | 0 |
| T08 | 0 | 1 | 1 | 1 | 1 |
| T09 | 1 | 0 | 0 | 0 | 0 |
| T10 | 1 | 0 | 0 | 1 | 0 |
| T11 | 1 | 0 | 1 | 0 | 0 |
| T12 | 1 | 0 | 1 | 1 | 0 |
| T13 | 1 | 1 | 0 | 0 | 0 |
| T14 | 1 | 1 | 0 | 1 | 0 |
| T15 | 1 | 1 | 1 | 0 | 0 |
| T16 | 1 | 1 | 1 | 1 | 0 |

## Clock and reset assumptions
The practice data has no clock or timing, so these are design decisions:
- `out` updates only on the rising edge of `clk`.
- Reset is synchronous, active-high and has priority over the other inputs.
- When `enable` is 0, `out` becomes 0 at the next rising edge.
- The testbench uses a 10 ns clock period (100 MHz) for simulation only.
- The testbench changes inputs on the falling edge and checks `out` 1 ns after the next rising edge.

## Validation cases
| Case | Inputs (reset, enable, a, b) | Expected | Observed in Vivado | Evidence |
|---|---|---|---|---|
| T08: all conditions met | 0,1,1,1 | 1 | | vivado_console.png |
| T07: input_b low | 0,1,1,0 | 0 | | vivado_console.png |
| T16: reset overrides | 1,1,1,1 | 0 | | vivado_console.png |

## Steps
1. Create an RTL project named `swynex_controller` and pick any installed part.
2. Add `controller.v` as a design source.
3. Add `controller_tb.v` as a simulation source.
4. Set `controller_tb` as the simulation top.
5. Choose Run Simulation, then Run Behavioral Simulation.
6. Check the Tcl Console. Type `run all` if the results are missing.

## Expected result
- T01 to T16 show PASS and the console prints `16/16 passed`.
- `out` is 1 only for T08 (reset=0, enable=1, input_a=1, input_b=1).

## My result (fill in after running)
- Vivado version:
- Date:
- Console result:
- Screenshots: `vivado_console.png`, `vivado_waveform.png`

## Limitations
- Behavioral simulation only: no synthesis timing or FPGA board test.
- Expected values are written into the testbench, not read from practice-data.csv.
