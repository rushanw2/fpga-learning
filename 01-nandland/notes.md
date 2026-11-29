# Nandland Verilog Notes

## Blocking vs. Non-Blocking

- **Blocking (`=`)**: Evaluates and assigns immediately in statement order. Use in combinational `always @(*)` blocks.
- **Non-Blocking (`<=`)**: Evaluates right-hand sides on clock edge and updates left-hand sides at the end of the time step. Use in sequential `always @(posedge clk)` blocks.
- Avoid mixing blocking and non-blocking assignments within the same `always` block.

## Avoiding Latches

- Every branch in a combinational `always @(*)` block must assign a value to every driven output `reg`.
- Always provide default assignments at the top of the `always @(*)` block or include an `else` / `default` branch in `if` and `case` statements.

## Synthesizable Constructs

- Stick to synthesizable Verilog constructs in design modules (`module`, `wire`, `reg`, `assign`, `always @(posedge clk)`, `always @(*)`, `parameter`, `localparam`).
- Reserve non-synthesizable constructs (`initial`, `#` delays, `$display`, `$dumpfile`, `$dumpvars`, `$finish`) for testbenches (`*_tb.v`).
