# DV DSP stage-1 boot and flash updater

The first program the D-STAR DSP (IC5502, TI TMS320C55x) runs after power-on. The DSP's ROM copies it from the start of the external SPI flash into RAM. It sets up clock, pins and peripherals, checks a signature in flash and then loads the real application (`../dv_dsp/`) from flash address `0x10000`. If there is no valid application, or if the running application restarted it, it becomes a flash updater that takes new firmware from the Main CPU over a slave SPI link. The updater never erases its own 64 KB sector, so this code survives a failed update.

Reading notes for the listing:

- The code runs in CPL = 1 mode, so names such as `IER0`, `IFR0`, `ST0_55` in ordinary functions are really stack variables. Only `0xF0B2`, `0xE977` and the register saves in the interrupt handler use the real registers.
- `word_20000` as a flash address means `0x10000`: IDA doubled a constant that is a byte address.
- `*(ARn + T1)` operands are short constant offsets (+1, +2, +4), because the code runs with ARMS = 1.
- `xccpart` guards the instruction printed directly **before** it (they form a parallel pair). `scripts/lift_c55x.py` places `xccpart` guards on the preceding statement and marks only opcode `96` (`xcc`) with `/* next instruction */`.

## How it works

```mermaid
flowchart TD
  A["_c_int00 0xF2AA"] --> B["boot_main 0xF0FE: clock, pins, SPI flash"]
  B --> C{cold start?}
  C -- "yes" --> D{"'ICOM' at flash 0x3FFFC?"}
  D -- yes --> E["load application, jump to its reset vector"]
  D -- no --> W[update mode, wait for command]
  E -- load failed --> W
  C -- "no: entered from the running application" --> X[update mode, erase at once]
```

**Cold start test.** At power-on both interrupt vector pointers (IVPD, IVPH) read `FFFF`. The boot code sets them to `00FF`. If they already hold another value, the code was entered from running software, which is taken as a request for an update: flash is erased without any further command.

**Clock.** The PLL is programmed with CGCR1 = `2300`. The code computes the result as (0x23 + 1) / 4 = 9 times 12.288 MHz = **110.592 MHz**.

**Application boot table** at flash `0x10000` (big-endian): magic `09AA`, 4-byte entry address (ignored), 2-byte register count (ignored, so register writes are not supported here), then sections of {2-byte size in words, 4-byte word address, data, padding to 4 bytes} until size 0. Data is copied in 128-byte pieces. Afterwards the program calls the address read from byte address `0x100`, the reset entry of the application's own vector table.

### Flash layout

| Flash address | Content | Changed by an update |
|---|---|---|
| `0x00000..0x0FFFF` | this boot program | never |
| `0x10000..0x3FFFB` | application boot table | erased and rewritten |
| `0x3FFFC..0x3FFFF` | signature `ICOM` | erased first, written last |

The flash is a serial NOR type with 64 KB sectors: `06` write enable, `04` write disable, `05` read status, `01` write status, `03` read, `02` page program, `D8` sector erase, `60` chip erase (not used). It hangs on the SPI master at I/O `0x3000`.

### Link to the Main CPU

The DSP is SPI **slave**; the Main CPU supplies clock and select. When the DSP has a reply, it raises GPIO15 (bit 15 of output register 1, I/O `0x1C0A`) as attention signal and lowers it after the Main CPU has clocked 4 bytes. With nothing to send the DSP returns `FF`. The registers at I/O `0x3510..0x353C` have the layout of TI's McSPI module.

Frames have the same shape in both directions:

`<length> <type> <payload ...> FF`

`length` counts itself, the type and the payload, but not the closing `FF`. Values 3 to 165 are accepted. A frame whose closing byte is not `FF` is dropped and the receiver discards everything until the next `FF`. There is no checksum per frame.

| From Main CPU | Meaning | Reply |
|---|---|---|
| `03 00 xx FF` | hello. Until this arrives all other frames are ignored | `0E 00` + `00 01` + ten `00` + `FF` |
| `04 0A p1 p2 FF` | ping | `04 0B 04 0A FF` (length and type of the request, not its payload) |
| `04 C1 33 93 FF` | begin update; the two bytes (model number 3393) are a key and must match | `02 C1 FF` when the erase is finished |
| `0A CF` + 8 data bytes + `FF` | firmware data, in order from `0x10000` | `02 CE FF` per frame |

After an unrequested (warm) entry the hello is not needed and `02 C1 FF` is sent after the erase.

### Update sequence

1. Erase sectors 3, 2, 1. Each is read back and a counter starting at 100 is decremented for every byte that is not `FF`; if the counter is 0 after the scan the update stops in an endless loop. The scan does not stop when the counter reaches 0, so further bad bytes take it to -1 and the failure goes unnoticed. In effect only exactly 100 bad bytes are detected.
2. Collect data frames, 16 per 128-byte page, and program each full page. A last partial page is never written, so the sender has to pad to 128 bytes.
3. When finished, compare the 16-bit byte sum of `0x10000..0x3FFFF` with the expected value and write `ICOM` to `0x3FFFC`.

Step 3 exists in the code (block type 1 in `0xE2E5`), and the sum is right: over the shipped image with `FF` padding it gives `0x79B2`, the value stored in the updater. But the only caller always sets the block type to 0, see open questions.

## Key data

IDA byte addresses; divide by 2 for DSP word addresses.

| Address | Meaning | Evidence |
|---|---|---|
| `0x5000` / `0x5002` | receive ring write / read index (512 words at `0x5008`) | `0xEEC8`, `0xEE2A` |
| `0x5004` / `0x5006` | transmit ring write / read index (256 words at `0x5408`) | `0xED8F`, `0xEEC8` |
| `0x5608`, `0x560A`, `0x560C` | attention active, bytes until it drops, transmission active | `0xEDB2` |
| `0x56D2` | received frame: length, type, payload | `0xECCB` |
| `0x581C`, `0x581E` | reply scan position, priority reply | `0xEA2B` |
| `0x5820`, `0x5822`, `0x5824` | bytes of frame received, resync flag, hello received | `0xECCB`, `0xEBAF` |
| `0x5826` | replies due: bit 0 hello, 11 erase done, 13 data accepted, 14 ping | `0xEA2B` |
| `0x5828` | flash write address | `0xE2E5` |
| `0x5830` | block type, then 128 data bytes | `0xE36F` |
| `0x5938`, `0x593A`, `0x5940` | index in block, update armed (2), state (3 idle, 4 receiving) | `0xE4DE` |
| `0x5944` | CPU clock in Hz | `0xF135` |
| `0xF30C` | sector table: `00000-0FFFF`, `10000-1FFFF`, `20000-2FFFF`, `30000-3FFFF` | image |
| `0xF32C` | reply table {length, type}: entry 0 `0E 00`, 6 `04 0B`, 12 `02 C1`, 14 `02 CE` | image |
| `0xF34A`, `0xF352` | `ICOM` (one character per word); key `33 93` | image |

## Interfaces

- Main CPU: slave SPI plus attention line, frames as above.
- SPI flash: SPI master, one byte per transfer.
- Application: started through byte address `0x100`; it can restart this program to begin an update.

## Open questions

- **Who writes the signature? (Solved)** Main CPU `0xFFF062B6` (called by the DV DSP updater `0xFFF063A0`) computes the running 16-bit byte sum of the uploaded firmware itself, checks it against the expected sum on the final 256-byte page, and overwrites the final 4 bytes (`param_1 + 0x100..0x103`, flash `0x3FFFC..0x3FFFF`) with `"ICOM"` before transmitting that page as 32 × 8-byte `0A CF` frames via `0xFFF45F85`. The updater's own block type 1 checksum/signature path in `0xE2E5` is therefore unused legacy code.
- **Which chip?** The slave SPI register map (`0x3510..0x353C`, `0x1C15`, `0x1C3D`) matches the McSPI module in TI's TMS320C5517 data sheet (SPRS727C, table 6-16), confirming a C5517-class part rather than the VC5505/C5515 named in earlier notes (see also `../dv_dsp/A_host_link.md`).
- The other entries of the reply table (types 04, 06, 08, 09, 11, 13, 23, 51, C0, CC) are not used by this program; it is probably a table shared with the application.

## Functions

### Start-up and system

- **`0x0000F2AA`** `_c_int00` (`_c_int00`) — C entry point: sets both stack pointers and the CPU mode bits, runs the variable initialisation, `main` and the exit routine. [high]
- **`0x0000F1D4`** `c_auto_init` (`_auto_init`) — TI run-time start: copies the initial values of global variables from the table at word address `0x79AC`, then would run constructors, of which there are none. [high]
- **`0x0000F221`** `c_args_main` (`sub_F221`) — TI run-time wrapper that passes argc/argv to `main`; no argument block is linked (address -1), so it calls `boot_main` with zero arguments. [high]
- **`0x0000F26C`** `c_exit` (`sub_F26C`) — TI run-time `exit`: calls the lock and unlock hooks and optional clean-up pointers, then the stub before the endless loop. Never reached in practice, because `boot_main` does not return. [high]
- **`0x0000F2F1`** `c_register_unlock` (`sub_F2F1`) — Stores the unlock hook pointer at `0x5950`; run-time library routine without callers. [high]
- **`0x0000F2F9`** `c_register_lock` (`sub_F2F9`) — Stores the lock hook pointer at `0x594C`, companion of the previous routine and also without callers. [high]
- **`0x0000F301`** `c_default_hook` (`__TI_stub_ret`) — Empty function used as the default for both hook pointers. [high]
- **`0x0000F308`** `c_exit_loop` (`C$$EXIT_loop`) — Endless branch to itself where the program would stop after `exit`. [high]
- **`0x0000F2DE`** `mul32` (`sub_F2DE`) — Run-time 32 x 32 bit multiply returning the low 32 bits; used once, to compute the CPU clock. [high]
- **`0x0000F0FE`** `boot_main` (`sub_F0FE`) — Start-up sequence and boot decision: cold/warm test, peripheral reset, PLL, pins, clock gates, SPI flash. On a cold start with a valid signature it starts the application. Otherwise, or if loading fails, it opens the Main CPU link and enters the updater, telling it whether to erase at once. [high]
- **`0x0000F0B2`** `irq_reset_and_cold_test` (`sub_F0B2`) — Clears and masks all interrupts, returns 1 if IVPD and IVPH still have their reset value `FFFF`, then points both to the vector table at byte address `0xFF00`. [high]
- **`0x0000EFDE`** `peripheral_reset` (`sub_EFDE`) — Resets the on-chip peripherals through PSRCR and PRCR (I/O `0x1C04` = 20h, `0x1C05` = BFh) and waits 100 loop passes. [high]
- **`0x0000F194`** `clock_init` (`sub_F194`) — Clears the clock variables, selects the PLL setting `2300` and calls the PLL routine. [high]
- **`0x0000F135`** `pll_configure` (`sub_F135`) — Switches to the bypass clock, writes the four clock generator registers, waits about 49,000 cycles, stores the resulting frequency (12.288 MHz x 9) at `0x5944` and switches the CPU to the PLL. [high]
- **`0x0000F1AF`** `get_cpu_clock` (`sub_F1AF`) — Returns the CPU clock in Hz from `0x5944`. Nothing calls it in this program. [high]
- **`0x0000F031`** `pin_and_gpio_init` (`sub_F031`) — Sets the external bus selection register (`0x1C00`) to `153F`, writes the RTC/LDO power controls (`0x1930` = 8, `0x7004` = 0), drives GPIO12 to GPIO15 and GPIO17 low, makes those five pins outputs and sets the pull-down controls. Identical to `pin_init` (`0x00016C3E`) in the application, where GP15 is host data-ready, GP12 playback-ready, GP17 slow-data-ready, and GP13/GP14 debug outputs. [high]
- **`0x0000F011`** `clock_gating_init` (`sub_F011`) — Switches off the clocks of unused peripherals (`PCGCR1` = `0x3CF9`, `PCGCR2` = `0x3D`), clears `CLKSTOP1`/`CLKSTOP2` (`0x1C3A`/`0x1C3B`), writes `0x0E` to `ICR` (`0x0001`) and executes `IDLE` to apply the idle configuration; identical to `apply_clock_gating_idle` (`0x00016912`) in the application. [high]
- **`0x0000F1B7`** `delay_loop` (`sub_F1B7`) — Busy-wait of T0 times 15 inner passes, with registers preserved; used after the flash erase. [high]
- **`0x0000F1CF`** `isr_unused` (`isr_unhandled`) — Bare return from interrupt, installed for every vector except reset and the two of the Main CPU link. [high]

### Application loader

- **`0x0000E000`** `load_boot_table` (`sub_E000`) — State machine that reads the application's boot table from flash `0x10000`: magic `09AA`, skipped entry address and register count, then size, destination and data of each section, copied in 128-byte pieces. Returns 0 at the end marker, 1 if the magic is wrong. [high]
- **`0x0000E233`** `start_application` (`sub_E233`) — Loads the application; on success reconfigures the SPI port and calls the address stored at byte address `0x100`. Returns only if the load failed. [high]
- **`0x0000E3CE`** `signature_check` (`sub_E3CE`) — Reads 4 bytes from flash `0x3FFFC` and compares them with `ICOM`. Returns 0 if they match, 1 if not. [high]

### Update logic

- **`0x0000E51A`** `updater_run` (`sub_E51A`) — Removes the flash write protection (status register = 0), clears the block buffer and, when called with 0 (warm entry), starts the erase immediately. Then runs the link handler forever. [high]
- **`0x0000E4DE`** `update_begin` (`sub_E4DE`) — Arms and erases the application sectors, hangs if that failed, waits briefly, queues the "erase done" reply and prepares to receive data from flash address `0x10000`. [high]
- **`0x0000E479`** `erase_application_sectors` (`sub_E479`) — If the update is armed (`0x593A` = 2), erases sectors 3, 2 and 1 in this order and leaves sector 0 alone. Returns 0, or 1 when not armed or when the bad-byte counter of a sector is exactly 0 after the blank check. [high]
- **`0x0000E406`** `erase_and_blank_check` (`sub_E406`) — Erases one 64 KB sector, waits for the flash, then reads it in 128-byte pieces and decrements the error allowance for every byte that is not `FF`. When the counter reaches 0 only the current piece is abandoned; the scan goes on and later bad bytes wrap the counter below 0, which hides the failure from the caller. [high]
- **`0x0000E36F`** `update_data_received` (`sub_E36F`) — Appends the 8 bytes of a data frame to the block buffer while the state is 4. After 128 bytes it sets block type 0 and has the page written. Queues the "data accepted" reply. [high]
- **`0x0000E2E5`** `process_block` (`sub_E2E5`) — Type 0: programs 128 bytes at the write address, only if it is above `0xFFFF`, and advances the address. Type 1: compares the flash checksum with the two bytes after the type and, if equal and data was written, writes the `ICOM` signature. No code in this program produces type 1. [high]
- **`0x0000E24A`** `flash_checksum` (`sub_E24A`) — Returns the 16-bit byte sum of flash `0x10000..0x3FFFF`. [high]
- **`0x0000E2A6`** `flash_write_page` (`sub_E2A6`) — Complete page write: write enable, wait until not busy, program, write disable. Does not wait for the programming to finish; the next write does. [high]

### SPI flash driver

- **`0x0000E92F`** `spi_flash_init` (`sub_E92F`) — Waits for the SPI reset (PRCR bit 7) to end and configures the master at I/O `0x3000`: disables SPI clock (`SPICCR` `0x3001` = 0), sets clock divider `SPICDR` (`0x3000`) = 6 and device config `SPIDCR1` (`0x3002`) = 8 / `SPIDCR2` (`0x3003`) = 0 (mode 0), then enables the clock (`0x3001` = `0x8000`). [high]
- **`0x0000E95D`** `spi_flash_set_clock_for_app` (`sub_E95D`) — Disables the SPI clock (`0x3001` = 0), rewrites `SPIDCR1` (`0x3002`, CS0 polarity/clock phase/data delay, leaving clock divider `0x3000` unchanged) from `8` to `0x0D` and clears `SPIDCR2` (`0x3003` = 0), then re-enables the SPI clock just before jumping to the application. [high]
- **`0x0000E7E9`** `flash_write_enable` (`sub_E7E9`) — Sends the single-byte command `06` (WREN) to the SPI flash. [high]
- **`0x0000E828`** `flash_write_disable` (`sub_E828`) — Sends the single-byte command `04` (WRDI), ending a write or erase sequence. [high]
- **`0x0000E69C`** `flash_read_status` (`sub_E69C`) — Sends `05` (RDSR) and returns the status byte; callers test bit 0, the busy flag. [high]
- **`0x0000E635`** `flash_write_status` (`sub_E635`) — Sends `01` (WRSR) and one status byte; called with 0 to remove the block protection. [high]
- **`0x0000E70B`** `flash_read` (`sub_E70B`) — Reads 1 to 128 bytes from a 24-bit address with command `03`, one byte per word of the buffer. Does nothing for other lengths or a null buffer. [high]
- **`0x0000E55F`** `flash_page_program` (`sub_E55F`) — Writes 1 to 128 bytes to a 24-bit address with command `02`; same argument checks as the read routine. [high]
- **`0x0000E867`** `flash_sector_erase` (`sub_E867`) — Sends `D8` with a 24-bit address to erase one 64 KB sector; the caller waits for completion. [high]
- **`0x0000E8F0`** `flash_chip_erase` (`sub_E8F0`) — Sends `60`, the chip erase command of common serial flash parts. Not called; it would also delete this boot program. [high]

### Main CPU link

- **`0x0000ED4B`** `link_step` (`sub_ED4B`) — One pass of the link: before the hello has arrived discards queued replies, afterwards sends the next reply that is due; then handles received bytes. [high]
- **`0x0000ED68`** `link_init` (`sub_ED68`) — Clears the protocol state and starts the slave port. [high]
- **`0x0000E9FA`** `link_clear_state` (`sub_E9FA`) — Zeroes the 269 words of protocol variables from `0x560E`: reply buffers, receive frame and flags. [high]
- **`0x0000EEA7`** `link_rings_init` (`sub_EEA7`) — Zeroes both ring buffers and their indices, initialises the slave port and drops the attention line. [high]
- **`0x0000E977`** `slave_spi_init` (`sub_E977`) — Waits for PRCR bit 5 to clear, resets the McSPI module (matching TMS320C5517 SPRS727C table 6-16), configures channel 0 as an 8-bit mode 3 slave (`CH0CONF` = `0x000103C3`), enables its receive and transmit events and CPU interrupts 9 and 11, starts the channel and preloads `FF` as idle byte. [high]
- **`0x0000E9ED`** `slave_spi_stop` (`sub_E9ED`) — Clears the channel enable bit of the slave SPI. No caller in this program. [high]
- **`0x0000EEC8`** `isr_slave_spi` (`isr_PROG2_3_I2S1`) — Interrupt handler of the Main CPU link. Stores a received byte in the ring and lowers the attention line after the fourth byte; then supplies the next reply byte, or `FF` when none is left. IDA's name (I2S1) does not fit: the handler only touches the SPI at `0x3518..0x353C`. [high]
- **`0x0000EE91`** `rx_ring_has_data` (`sub_EE91`) — Returns 1 if the receive ring's read and write indices differ, i.e. bytes are waiting. [high]
- **`0x0000EE2A`** `rx_ring_read` (`sub_EE2A`) — Copies up to T0 bytes from the receive ring to a buffer and returns the number copied, 0 if the ring is empty. [high]
- **`0x0000ECCB`** `link_receive` (`sub_ECCB`) — Start of frame reception: takes the length byte, accepts 3 to 165 and continues with the frame body. An invalid length starts resynchronisation, which skips all bytes up to the next `FF`; idle `FF` bytes are ignored. [high]
- **`0x0000EBAF`** `link_handle_frame` (`sub_EBAF`) — Collects the frame body, checks the closing `FF` and executes the command: hello, ping, begin update with the key `33 93`, or data. Before the hello all other commands are dropped. [high]
- **`0x0000EB8A`** `queue_ping_reply` (`sub_EB8A`) — Stores the length and type of the received frame as payload of the ping reply and marks it as due. [high]
- **`0x0000EA2B`** `link_send_pending` (`sub_EA2B`) — When the transmit ring is empty, scans the 15 reply slots round-robin from the last position, sends the first one that is due and clears its bit. Slot 0 is the hello answer, 6 ping, 12 erase done, 14 data accepted. [high]
- **`0x0000EA08`** `send_reply_by_index` (`sub_EA08`) — Reads length and type of a reply from the table at `0xF32C` and passes them with the payload pointer to the frame sender. [high]
- **`0x0000EDB2`** `send_frame` (`sub_EDB2`) — Puts length, type, payload and `FF` into the transmit ring, raises the attention line with interrupts blocked and sets it to drop after 4 bytes. [high]
- **`0x0000ED8F`** `tx_ring_put` (`sub_ED8F`) — Stores one byte in the 256-entry transmit ring and advances the write index; there is no overflow check. [high]
- **`0x0000EE14`** `tx_ring_has_data` (`sub_EE14`) — Returns 1 while reply bytes are still waiting to be clocked out by the Main CPU. [high]
- **`0x0000ED75`** `link_force_hello` (`sub_ED75`) — Marks the link as established without a hello, used for the warm entry. [high]
- **`0x0000ED7D`** `queue_data_reply` (`sub_ED7D`) — Marks the "data accepted" reply (bit 13) as due. [high]
- **`0x0000ED86`** `queue_erase_done_reply` (`sub_ED86`) — Marks the "erase done" reply (bit 11) as due once flash is blank. [high]
