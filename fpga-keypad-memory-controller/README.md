# FPGA keypad memory controller

ECE 320 Lab 10 combines a 4×4 keypad, a six-state controller, an eight-word RAM, and a seven-segment display. Each 17-bit word stores one sign bit and four binary-coded decimal digits. The controller can browse saved values while keeping an entry in progress.

| Key | Action |
| --- | --- |
| `0`–`9`, `*` | Enter digits and toggle the sign of an entered number |
| `D` | Save the working value. Consecutive saves of the same value use one entry. |
| `A`, `B` | Recall the newest entry and move toward older values, or advance toward newer values |
| `C` | Return from recall to the working entry |
| `#` | Clear the working entry |

## Follow a memory write

Enter `1 2 3 4 D` to save 1234. After clearing the working entry with `#`, press `A` to recall it. The [controller](rtl/updated%20part.v) tracks the next write address, the recall address, the saved-entry count, and the last value written. When all eight words are in use, a new distinct save overwrites the oldest word. The [RAM](rtl/memory.v) samples its address and read/write control on the rising clock edge.

## Run in Vivado

Open [ECE320_lab10.xpr](ECE320_lab10.xpr). The synthesis top is `toplevel`. For behavioral simulation select `part2_tb`, then run for **20 µs**. The [testbench](sim/lab10_stimu.v) drives the controller with decoded keys and models RAM. Inspect `Address`, `Enable`, `ReadWrite`, `DataIn`, and `DataOut` as the stimulus saves and recalls values. The final sequence writes twelve values into the eight-word history.

The portfolio testbench uses a single wire declaration for `Enable`, the controller output monitored by the RAM model. The [routing summary](docs/routed-timing.md) is from the archived implementation.
