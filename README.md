## Architecture

The design is organized as two independent datapaths: **UART_TX** and **UART_RX**. Each datapath is controlled by its own finite-state machine (FSM) and implements the required UART transmission and reception functionality.

### Transmitter (UART_TX)

The transmitter converts parallel input data into a UART serial frame using the following modules:

- **FSM:** Controls the transmission sequence through the states:
  `IDLE → START → DATA → PARITY → STOP`
- **Serializer:** Converts the parallel input data into a serial bit stream and shifts the data out LSB-first.
- **Parity Generator:** Calculates the parity bit (even or odd parity) from the input data.
- **MUX:** Selects the appropriate output (start bit, serialized data, parity bit, or stop bit) based on the current FSM state.
- **Framing Logic:** Generates a complete UART frame consisting of a start bit, data bits, optional parity bit, and stop bit.

### Receiver (UART_RX)

The receiver reconstructs parallel data from the incoming serial stream and validates the received frame using the following modules:

- **FSM:** Controls the reception sequence through the states:
  `IDLE → START → DATA → PARITY → STOP → DATA_VALID`
- **Data Sampling:** Samples the incoming serial data and applies majority voting to improve noise immunity.
- **Edge & Bit Counter:** Generates sampling timing and tracks the current bit position during reception.
- **Deserializer:** Converts the received serial data back into a parallel data word.
- **Start Checker:** Verifies that the received start bit is valid. If not, a **Start Error** is generated.
- **Parity Checker:** Compares the calculated parity with the received parity bit. A mismatch generates a **Parity Error**.
- **Stop Checker:** Verifies that the stop bit is logic '1'. A mismatch generates a **Stop Error**.
- **Frame Validation Logic:** The receiver enters the `DATA_VALID` state only if the Start Check, Parity Check, and Stop Check all pass successfully.

### Verification

Both **UART_TX** and **UART_RX** were verified using dedicated self-checking testbenches.

- Test vectors are loaded from external text files using `$readmemb`.
- Expected results are loaded from separate golden reference text files.
- DUT outputs are automatically compared against the expected outputs.
- Pass/fail results are generated without manual waveform inspection.
- The environment supports automated regression testing and functional verification.