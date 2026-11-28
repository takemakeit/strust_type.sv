# SystemVerilog Struct Example (`typedef-struct`)

A SystemVerilog example demonstrating how to declare and manipulate **unpacked `struct` variables** (`pkt1` and `pkt2`), assign field values, and perform direct struct-to-struct copying.

## Overview

The module `struct_type` defines an anonymous packet structure with three fields:

| Field | Type | Width | Description |
| :--- | :--- | :--- | :--- |
| `addr` | `bit [7:0]` | 8 bits | Target address |
| `data` | `bit [31:0]` | 32 bits | Data payload |
| `is_write` | `bit` | 1 bit | Operation type (`1` = write, `0` = read) |

### What the Code Does
1. **Direct Struct Declaration:** Declares two struct instances (`pkt1` and `pkt2`) inline without using `typedef`.
2. **Field Assignment:** Populates `pkt1` with an address (`8'h10`), data payload (`32'hABCD`), and write flag (`1'b1`).
3. **Struct Assignment & Modification:** Copies all fields from `pkt1` into `pkt2` (`pkt2 = pkt1;`) and overrides `pkt2.addr` to `8'h20`.
4. **Simulation Output:** Displays the field values of both packets using `$display`.

## Expected Output

```text
pkt1 -> addr=0x10 data=0xabcd write=1
pkt2 -> addr=0x20 data=0xabcd write=1
