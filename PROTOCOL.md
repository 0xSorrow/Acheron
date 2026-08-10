# Acheron Custom Binary Protocol Specifications

This document outlines the structured binary communication constraints enforced between the server listener and the compiled C++ endpoints.

## 1. Network Packet Frame Format
Every data block sent across the socket must conform to a strict, packed structural layout to pass validation.

| Byte Offset | Data Type | Field Name | Description |
|---|---|---|---|
| 0x00 - 0x03 | uint32_t | Session ID | Unique matching network identifier (`C2_TOKEN`) |
| 0x04 - 0x07 | uint32_t | Opcode | The functional action mapped to target execution threads |
| 0x08 - 0x0B | uint32_t | Payload Length | Total size in bytes of the trailing string argument |
| 0x0C - 0x0F | uint32_t | Data Checksum | Modular arithmetic 32-bit validation check value |

## 2. Command Opcode Matrix
The server routes actions to execution vectors using specific unsigned 32-bit integer indicators:

* **`100` (OP_HEARTBEAT)**: Handshake registration and continuous session health check checks.
* **`101` (OP_SHELL_EXEC)**: Routes raw trailing string characters to native Win32 process handling subroutines.
* **`102` (OP_SYS_INFO)**: Forces the remote client loop to report host telemetry data.
* **`999` (OP_DISCONNECT)**: Safely closes open socket references and gracefully unloads the engine.
