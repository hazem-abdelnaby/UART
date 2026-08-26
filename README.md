## Architecture

The design is organized as two independent top-level datapaths — **UART_TX** and **UART_RX** — each built around its own finite-state machine, sharing a common baud-rate reference so both sides operate at a synchronized bit rate.

**Baud Rate Generator**
A programmable clock divider derives an internal tick from the system clock at 16× the target baud rate. This oversampling clock drives both the TX bit-timing counter and the RX sampling logic, keeping the design portable across baud rates and input clock frequencies via a single divisor parameter.

**Transmitter (TX) Datapath**
- **Control FSM:** `IDLE → LOAD → START → DATA → PARITY → STOP`, advancing one state per baud tick.
- **Parallel-to-Serial Shift Register:** latches the input data word in `LOAD` and shifts it out LSB-first during `DATA`.
- **Parity Generator:** computes even/odd parity over the data word in parallel with shifting, inserted after the last data bit when parity is enabled.
- **Framing Logic:** drives the start bit (logic 0) and stop bit(s) (logic 1) around the payload, and asserts a `tx_busy`/`tx_done` handshake so upstream logic knows when a new byte can be loaded.

**Receiver (RX) Datapath**
- **Control FSM:** `IDLE → START_DETECT → DATA → PARITY → STOP`, driven by the 16× oversampling clock rather than the baud clock directly.
- **Oversampling & Mid-Bit Sampling:** the line is sampled at the midpoint of each bit period (typically the 8th of 16 oversample ticks) rather than on the edge, giving noise/jitter immunity and rejecting glitches misread as a start bit.
- **Serial-to-Parallel Shift Register:** reconstructs the received byte one sampled bit at a time during `DATA`.
- **Parity Checker:** recomputes parity over the received bits and compares it against the received parity bit, flagging a mismatch.
- **Frame/Error Validation:** confirms the stop bit is at logic 1 before declaring the byte valid; a low stop bit raises a **framing error**, and a parity mismatch raises a **parity error** — both exposed as status flags alongside the received data and a `rx_done` strobe.
