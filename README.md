# UART Transmitter and Receiver using Verilog HDL (RTL Design)

## Overview
Designed and implemented a UART (Universal Asynchronous Receiver Transmitter) Transceiver using Verilog HDL and verified functionality using behavioral simulation in Xilinx Vivado. The system performs serial transmission and reception of 8-bit data frames using start and stop bits and demonstrates successful loopback communication.

---

## Features

- 8-bit serial data transmission
- Start bit detection
- Stop bit generation
- Serial-to-parallel data reconstruction
- Finite State Machine (FSM) based control logic
- Clock-driven synchronous design
- Behavioral simulation verification in Vivado

---

## UART Frame Format Implemented

| Field | Size |
|------|------|
| Start Bit | 1 bit (LOW) |
| Data Bits | 8 bits |
| Stop Bit | 1 bit (HIGH) |

Transmission format:

START → DATA[7:0] → STOP

---

## Design Architecture

The project consists of three modules:

### UART Transmitter (`uart_tx.v`)
Responsible for serializing parallel input data and transmitting it sequentially through the TX line.

Functions:
- Detect start signal
- Generate start bit
- Transmit 8 data bits (LSB first)
- Generate stop bit
- Assert transmission completion flag

---

### UART Receiver (`uart_rx.v`)
Responsible for receiving serial input data and reconstructing the original parallel byte.

Functions:
- Detect start bit
- Sample incoming serial data
- Reconstruct 8-bit data
- Assert reception completion flag

---

### Testbench (`uart_tb.v`)
Used to simulate loopback communication between transmitter and receiver.

Functions:
- Generates clock signal
- Provides input stimulus
- Connects TX output to RX input
- Verifies transmitted data matches received data

---

## Simulation Results

Behavioral simulation performed in **Xilinx Vivado Simulator**

Verification condition:


Simulation confirms successful UART loopback transmission.

Waveform output included in repository:



---

## Tools Used

- Verilog HDL
- Xilinx Vivado Simulator
- Behavioral Simulation (Functional Verification)

---

## Applications

UART communication logic is widely used in:

- FPGA-based embedded systems
- Microcontroller communication interfaces
- Serial debugging interfaces
- Sensor communication modules
- ASIC/RTL communication subsystems

---

## Learning Outcomes

Through this project:

- Implemented FSM-based serial communication protocol
- Designed clock-driven RTL logic
- Understood UART frame structure
- Verified loopback serial communication using simulation
- Strengthened Verilog module integration skills

---

## Repository Structure



---

## Author

**Abhishek B**

Electronics and Communication Engineering Graduate  
Interested in RTL Design | FPGA | VLSI | Embedded Systems

