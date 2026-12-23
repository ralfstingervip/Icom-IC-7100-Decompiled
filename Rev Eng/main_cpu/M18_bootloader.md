# Main CPU boot loader

The top 16 KB of the flash, 0xFFFFC000 to 0xFFFFFFFF, hold a small program of its own. The CPU always starts here. It either starts the application or, if the application is missing or incomplete, waits for the firmware updater on the PC. It also contains the only interrupt vector table the CPU uses, so **every interrupt of the running radio passes through this block**.

The boot loader does not contain the code that programs the flash. The updater sends that as a RAM program (`Rev Eng/main_loader`). The boot loader receives it, erases the application itself, and starts it.

Several of its functions are also called by the application when an update starts from the running radio.

## How it works

### Start

```mermaid
flowchart TD
  R["reset vector 0xFFFFFFFC: boot_reset 0xFFFFC586"] --> H["interrupts off, stack 0x20000, INTB = 0xFFFFFB80, clock, all peripherals stopped"]
  H --> C{"'Icom Inc' and a zero at 0xFFFFBFF0?"}
  C -->|yes| A["jump to the application reset entry, pointer at 0xFFF0047C = 0xFFF030C5"]
  C -->|no| P["port_init, recovery_mode_loop"]
  P --> W{"PC sends 00?"}
  W -->|"05: version text"| W
  W -->|yes| U[main_cpu_update]
  U -->|loader accepted, flash erased| L["RAM loader at 0x280"]
  L -->|flash programmed, watchdog reset| R
  U -->|failed| O["wait for power-off, P34 low"]
  O --> R
```

The test is only a 9-byte text compare at the very end of the application area. There is no checksum.

**Why an interrupted update is safe.** The erase runs from the top block down, so the block with the text (0xFFFFA000-0xFFFFBFFF) is the first application block to go. The updater writes in rising address order. From the first moment of the erase until nearly the last page is written, the text is missing, and a restart leads to recovery mode.

### Recovery mode

Both serial lines run at 38400 baud, 8 data bits, no parity: SCI1 to the Controller, SCI2 to the PC. All transfers are polled, no interrupts are used.

- The Controller gets `FE 00 04 80 80 80 FD` once (display brightness and contrast to the middle), and then about every 0x2904 loop passes `FE 00 01 80 FD` or `FE 00 01 00 FD` in turn. That makes the update indicator blink.
- PC byte `05`: answer of 36 characters, `X.XX-EXX`, `X.XX-XXX`, `X.XX-XXX` and 12 spaces. The X stand for versions that are not known because there is no application.
- PC byte `00`: answer `AA`, then the update. Only one attempt is made; after a failure the radio must be switched off and on.
- P34 low (supply lost or power switched off): reset through the watchdog.

### Update handshake

Bytes from the PC on the left. The same code runs when the application starts an update (0xFFF067C5).

| PC sends | Radio answers | Meaning |
|---|---|---|
| `ICOM3393M` | `55` | target: Main CPU. Searched for up to about 100 times; the updater repeats it every 100 ms |
| `00` | `00` | other bytes are ignored |
| c0 (random, 0-254) | inverse of c0 | first half of the key |
| c1 (model code) | `AA`, or `FF` to refuse | key = c0 XOR c1, counter = `5D` |
| 8 characters, version | `AA`, or `FF` to refuse | compared with `0.00-000`, so nothing is refused in practice |
| length, high byte then low byte | both bytes repeated | size of the RAM loader, 0x370 |
| encrypted loader | nothing yet | stored from RAM address 0x280 |
| | `AA`, or `FF` | sent after the erase |

Here `c1` is checked directly as the raw model code (`1E`, `28` or `63`) before `key` is formed as `c0 XOR c1`, so the random byte `c0` genuinely randomises the start key. The model code comes from the image: the updater reads the text at 0xFFFFC000 and sends 63 for `P-SCAN ON`, 1E for `CTCSS AGC`, 28 for `MSK TRAIN`. The boot loader makes the same comparison with its own text and accepts only the matching code, or 63.

Decryption, one byte at a time: `out = in XOR (key + counter)`, then `key = out`, `counter = counter + 1`. Key and counter go on to the RAM loader in R1 and R2, which continues the stream.

If a byte does not come within 2,000,000 polls, the attempt ends.

### Erasing and starting the loader

1. Copy 0x280 bytes from 0xFFFFE0D4 to RAM address 0. Flash cannot be read while it is erased, so this code must run in RAM.
2. Copy the block table 0xFFFFC044 to RAM 0x780.
3. Call RAM 0xF0: prepare the flash control unit (FCU). Copies its own firmware from 0xFEFFE000 to 0x7F8000 and sets its clock value.
4. Call RAM 0x21B with R1 = 0: erase all blocks of type 0, from the highest number down, each with up to 100 tries.
5. Good: answer `AA` and jump to 0x280. Bad: answer `FF`, wait for P34 low, reset. If step 3 fails, there is no answer.

The boot blocks 18 and 19 are not erased in this step. The RAM loader compares them with the new image and calls RAM address 0 if they differ. That address holds the first routine of the copied code, which erases blocks 18 and 19 (see `Rev Eng/main_loader/main_loader.md`). In that short time the radio has no boot loader; if power fails then, the updater can no longer reach it.

Routines inside the copied block (the listing shows them as one function, `ram_erase_kit`):

| RAM | Flash | Task |
|---|---|---|
| 0x000 | 0xFFFFE0D4 | erase boot blocks: R1 = 1, then as 0x21B |
| 0x005 | 0xFFFFE0D9 | copy bytes |
| 0x013 | 0xFFFFE0E7 | reset the FCU (FRESETR = CC01, wait, CC00) |
| 0x033 | 0xFFFFE107 | wait until ready, test and clear errors |
| 0x0AC | 0xFFFFE180 | back to read mode |
| 0x0D1 | 0xFFFFE1A5 | program/erase mode on |
| 0x0F0 | 0xFFFFE1C4 | prepare the FCU |
| 0x1BD | 0xFFFFE291 | erase one block (commands 20, D0) |
| 0x21B | 0xFFFFE2EF | erase all blocks of one type |
| 0x259 | 0xFFFFE32D | erase one block with repeats |

Block table (start and end as program/erase addresses, 0x01000000 below the read address):

| Blocks | Size | Range | Type |
|---|---|---|---|
| 0-2 | 128 KB | 0xF00000-0xF5FFFF | 0 application |
| 3-11 | 64 KB | 0xF60000-0xFEFFFF | 0 |
| 12-17 | 8 KB | 0xFF0000-0xFFBFFF | 0 |
| 18-19 | 8 KB | 0xFFC000-0xFFFFFF | 1 boot |

### Interrupts

INTB is set to 0xFFFFFB80 at reset and never changed. Each of the 256 entries points to a small trampoline in the boot block:

```
push R1-R5, R14, R15
R5 = [0xFFFFBFEC]        ; address of the application's own table, 0xFFF00000
R4 = [R5 + 4 * vector]
JSR R4
pop, RTE
```

The 11 fixed vectors (undefined instruction, NMI and so on) work the same way through the pointer at 0xFFFFBFE8 (0xFFF00400).

So the application can be replaced without touching the boot block. The cost is nine more instructions per interrupt. There is one exception: **vector 145**, the task switch, points straight to the application function 0xFFF01790, because it must handle the registers itself. That address is therefore fixed: an application with this function anywhere else needs a new boot block too, which may be why the updater can replace it.

**A weakness.** The application fills all 227 unused vectors with `isr_default_rte` (0xFFF43156), a single RTE. But the trampoline calls it like a subroutine. RTE then takes two words from the stack instead of one, so a saved register is loaded into the status word and all following registers are shifted. An unexpected interrupt would crash the radio instead of being ignored. The real handlers that were checked (64, 78, 199, 222, 234) end correctly with RTS.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0xFFFFBFE8 | pointer to the application's fixed vectors, 0xFFF00400; +0x7C is its reset entry | 0xFFFFC586 |
| 0xFFFFBFEC | pointer to the application's interrupt table, 0xFFF00000 | trampolines |
| 0xFFFFBFF0 | `Icom Inc` and zero: application is complete | 0xFFFFC575 |
| 0xFFFFC000 | `CTCSS AGC`, model text of this radio | 0xFFFFC2F7, updater |
| 0xFFFFC00A, C014, C01E | `P-SCAN ON`, `CTCSS AGC`, `MSK TRAIN`: texts to compare with | 0xFFFFC2F7 |
| 0xFFFFC028 | `Icom Inc`, the boot loader's copy | 0xFFFFC575 |
| 0xFFFFC031, 0xFFFFC03A | `X.XX-EXX`, `X.XX-XXX` | 0xFFFFC5D3 |
| 0xFFFFC044 | block table, 20 entries of 12 bytes {start, end, type} | 0xFFFFE2EF |
| 0xFFFFFB80 | interrupt vector table, 256 entries | 0xFFFFC586 |
| 0xFFFFFFA0 | `45 3F 26 42 FB 97 5C 4F` and eight FF: position of the chip's ID code, which protects the factory boot mode and debugger | position; meaning from chip knowledge |
| 0xFFFFFFD0-0xFFFFFFFC | fixed vectors, the last one is reset | raw data |
| RAM 0x000-0x27F, 0x280, 0x780 | erase code, RAM loader, block table | 0xFFFFC3CB |

Hardware used: SCI1 0x88248 (Controller), SCI2 0x88250 (PC), P11 input and P62 output (USB supply), P34 input 0x8C043 bit 4 (power), FWEPROR 0x8C289, FCU registers 0x7FC410-0x7FC454 and 0x7FFFB0-0x7FFFE8.

## Interfaces

- **PC updater**, SCI2: see the tables above. After the jump, the RAM loader's own frames apply (`FE FE` command, address, data, `FD`).
- **Controller**, SCI1: `FE 00 04 80 80 80 FD` and `FE 00 01 xx FD`.
- **Application:** start through 0xFFF0047C; interrupts through 0xFFFFBFEC. The application calls back into the boot block for the update (`main_cpu_update` 0xFFFFC7EC from 0xFFF067C5), the serial helpers, `link_decrypt_byte`, `boot_delay_ms` and `port_init`.

**Entry point inside another function:** 0xFFFFC5D3, listed as part of `boot_reset`, is the routine that sends the version text for PC byte `05`.

## Open questions

- The purpose of the other two model texts. They look like codes for other radios with the same boot loader.
- The names of the interrupt sources below that the application does not use come from general knowledge of the RX610, not from the firmware.

*(Resolved: P34 (`0x8C043` b4) is the power-fail / supply-voltage monitor — `power_down_and_reset` (`0xFFF29139` in `M06_main_loop_and_region.md`) executes an immediate emergency shutdown, unmounting the SD card and resetting via watchdog whenever P34 goes low, while normal front-panel power-button control arrives over the Controller serial link.)*

## Functions

### Boot, recovery and update

- **`0xFFFFC134`** `boot_delay_ms` (`boot_delay_ms`) — Busy-wait of R1 passes with 0x125C inner loops each, about one millisecond per pass. Also used by the application's update code. [high]
- **`0xFFFFC14C`** `boot_delay_short` (`sub_FFFFC14C`) — Much shorter busy-wait, R1 passes with 4 inner loops, used between two polls of a serial port. [high]
- **`0xFFFFC163`** `boot_memcmp` (`sub_FFFFC163`) — Compares R3 bytes; 0 if equal, 1 if not. Used for the target name, the model text and the application mark. [high]
- **`0xFFFFC17D`** `boot_memcpy` (`sub_FFFFC17D`) — Copies bytes; brings the erase code and the block table into RAM. [high]
- **`0xFFFFC18B`** `usb_power_follow` (`sub_FFFFC18B`) — Makes output P62 (`0x8C026` b2, USB transceiver/hub power enable) follow input P11 (`0x8C041` b1, USB VBUS sense) and waits 50 ms after switching it on; matches `usb_port_enable` (`0xFFF42E2D` in `M10_tone_scan_weather_knobs_tasks.md`) and `isr_port1_1_change` (`0xFFF1D403`) in the running application. [high]
- **`0xFFFFC1AF`** `pc_read_byte_timeout` (`sub_FFFFC1AF`) — Waits for one byte from the PC for at most 2,000,000 polls (with `boot_delay_short(1)` between polls; does not check the power input). If RDRF or ORER (`0x60`) is set in SCI2 SSR, reads RDR into `*R1` and returns 0; if framing or parity error is set without `0x60`, masks interrupts (`PSW.I`), clears SSR error bits `0x38` until clear and restores `PSW.I`. Returns 1 after the time-out. [high]
- **`0xFFFFC226`** `pc_poll_byte` (`sub_FFFFC226`) — Looks once whether a byte from the PC has arrived. Returns 0 and the byte, else 1; receive errors are cleared and the byte is dropped. [high]
- **`0xFFFFC280`** `pc_send_byte` (`sub_FFFFC280`) — Sends one byte to the PC with the receiver switched off, waits for the end, discards anything received and switches the receiver on again. The PC line is thus used in one direction at a time. [high]
- **`0xFFFFC2A1`** `wait_target_id` (`sub_FFFFC2A1`) — Collects PC bytes in a sliding 9-byte window until it reads `ICOM3393M`, then answers `55` and returns 0. Gives up after 1500 polls so that the caller can look after the USB supply. [high]
- **`0xFFFFC2F7`** `model_code_check` (`sub_FFFFC2F7`) — Validates the raw second handshake byte (passed by pointer in R1) against the 10-byte model text at 0xFFFFC000: 63 is always accepted, a block with `P-SCAN ON` accepts any byte and overwrites `*R1` with 63 (which also bypasses the version check in step 3), 1E requires `CTCSS AGC` and 28 requires `MSK TRAIN`. Writes and returns 0x0A to refuse. [high]
- **`0xFFFFC35C`** `version_text_to_number` (`sub_FFFFC35C`) — Turns an 8-character version text into a number for comparing, one hexadecimal digit per character. The characters `-`, `.`, `A`, `J` and `E` count as 0; any other non-digit makes the whole result 0. [high]
- **`0xFFFFC39D`** `version_is_too_old` (`sub_FFFFC39D`) — Tests whether the version sent by the PC is lower than the text `0.00-000` in the application header. As that is zero, the answer is always no in this release. [high]
- **`0xFFFFC3B9`** `link_decrypt_byte` (`sub_FFFFC3B9`) — Decrypts one byte: XOR with key + counter, the result becomes the new key, the counter goes up by one. The application uses it for the DSP updates too. [high]
- **`0xFFFFC3CB`** `receive_loader_and_erase` (`sub_FFFFC3CB`) — The update handshake after the target name, as a state machine of seven steps: start byte, key, model code, version, length, encrypted loader. When the loader is complete it copies the erase code to RAM, prepares the flash control unit and erases the application, then answers `AA` or `FF`. Returns 0 if the loader may be started; after a failed erase it never returns. [high]
- **`0xFFFFC575`** `app_signature_check` (`sub_FFFFC575`) — Compares the 9 bytes at 0xFFFFBFF0 with `Icom Inc`; 0 means that the application is complete. [high]
- **`0xFFFFC586`** `boot_reset` (`boot_reset`) — First code after reset. Sets interrupt stack 0x20000, INTB and the clock (0x01820100), stops all peripherals and tests the application mark. Good: jumps to the application's reset entry. Bad: `port_init` and `recovery_mode_loop`. The listing also includes the separate version reply at 0xFFFFC5D3. [high]
- **`0xFFFFC651`** `recovery_mode_loop` (`sub_FFFFC651`) — Runs when there is no valid application. Sets up both serial ports, sets the display brightness, then loops: USB supply, PC commands `05` and `00`, blinking indicator, and a watchdog reset when P34 goes low. Never returns. [high]
- **`0xFFFFC7EC`** `main_cpu_update` (`sub_FFFFC7EC`) — Update of the Main CPU. Switches the indicator off, looks for the target name up to 101 times, runs `receive_loader_and_erase` and jumps to the RAM loader at 0x280 with key and counter. Returns only if something failed. Also started by the application with PC command `00`. [high]
- **`0xFFFFC82E`** `controller_send_byte` (`sub_FFFFC82E`) — Waits until the SCI1 transmitter is free and sends one byte to the Controller. [high]
- **`0xFFFFC83B`** `controller_send_update_indicator` (`sub_FFFFC83B`) — Sends the frame `FE 00 01 xx FD`, which switches the update indicator on the display on (80) or off (00). [high]
- **`0xFFFFE037`** `port_init` (`sub_FFFFE037`) — Writes the start values of the port registers: output levels (`DR`, ports 0–H), directions (`DDR`, ports 0–H except port A), open-drain controls (`ODR`, ports 2 and C) and pull-ups (`PCR`, ports A–E); it does not touch input-buffer registers (`ICR`). Sets P60 first and keeps the present state of P62 so the USB supply is not interrupted. The application calls it at power-up as well. [high]
- **`0xFFFFE0D4`** `ram_erase_kit` (`sub_FFFFE0D4`) — Start of the 0x280-byte block that is copied to RAM address 0. Its first instructions load R1 = 1 and enter the erase loop, so a call erases the two boot blocks. The other routines of the block (table above) follow in the same listing: flash control unit reset, start and mode change, erase of one block and of all blocks of one type. [high]
- **`0xFFFFE32D`** `erase_block_with_retry` (`sub_FFFFE32D`) — Erases one block and repeats up to 100 times after a normal error; a time-out of the flash control unit ends it at once. Runs only as the copy at RAM 0x259. [high]

### Interrupt trampolines

All trampolines have the same code apart from the vector number (checked byte by byte), so the entries say only where the interrupt comes from and where it ends up. "Default handler" is 0xFFF43156 with the weakness described above. [med] means that the source name is general RX610 knowledge.

- **`0xFFFFC865`** `boot_isr_tramp_000` (`boot_isr_tramp_000`) — Vector 0: BRK instruction and software interrupt 0; the firmware has no use for it. Default handler. [med]
- **`0xFFFFC87B`** `boot_isr_tramp_001` (`boot_isr_tramp_001`) — Vector 1: no hardware source; first of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC891`** `boot_isr_tramp_002` (`boot_isr_tramp_002`) — Vector 2: no hardware source; second of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC8A7`** `boot_isr_tramp_003` (`boot_isr_tramp_003`) — Vector 3: no hardware source; third of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC8BD`** `boot_isr_tramp_004` (`boot_isr_tramp_004`) — Vector 4: no hardware source; fourth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC8D3`** `boot_isr_tramp_005` (`boot_isr_tramp_005`) — Vector 5: no hardware source; fifth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC8E9`** `boot_isr_tramp_006` (`boot_isr_tramp_006`) — Vector 6: no hardware source; sixth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC8FF`** `boot_isr_tramp_007` (`boot_isr_tramp_007`) — Vector 7: no hardware source; seventh of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC915`** `boot_isr_tramp_008` (`boot_isr_tramp_008`) — Vector 8: no hardware source; eighth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC92B`** `boot_isr_tramp_009` (`boot_isr_tramp_009`) — Vector 9: no hardware source; ninth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC941`** `boot_isr_tramp_010` (`boot_isr_tramp_010`) — Vector 10: no hardware source; tenth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC957`** `boot_isr_tramp_011` (`boot_isr_tramp_011`) — Vector 11: no hardware source; eleventh of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC96D`** `boot_isr_tramp_012` (`boot_isr_tramp_012`) — Vector 12: no hardware source; twelfth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC983`** `boot_isr_tramp_013` (`boot_isr_tramp_013`) — Vector 13: no hardware source; thirteenth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC999`** `boot_isr_tramp_014` (`boot_isr_tramp_014`) — Vector 14: no hardware source; fourteenth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC9AF`** `boot_isr_tramp_015` (`boot_isr_tramp_015`) — Vector 15: no hardware source; fifteenth of 15 free places between BRK instruction and software interrupt 0 and Bus error. Default handler. [med]
- **`0xFFFFC9C5`** `boot_isr_tramp_016` (`boot_isr_tramp_016`) — Vector 16: Bus error (access to an address without hardware); the application does not catch it. Default handler. [med]
- **`0xFFFFC9DB`** `boot_isr_tramp_017` (`boot_isr_tramp_017`) — Vector 17: no hardware source; first of 4 free places between Bus error and FIFERR. Default handler. [med]
- **`0xFFFFC9F1`** `boot_isr_tramp_018` (`boot_isr_tramp_018`) — Vector 18: no hardware source; second of 4 free places between Bus error and FIFERR. Default handler. [med]
- **`0xFFFFCA07`** `boot_isr_tramp_019` (`boot_isr_tramp_019`) — Vector 19: no hardware source; third of 4 free places between Bus error and FIFERR. Default handler. [med]
- **`0xFFFFCA1D`** `boot_isr_tramp_020` (`boot_isr_tramp_020`) — Vector 20: no hardware source; fourth of 4 free places between Bus error and FIFERR. Default handler. [med]
- **`0xFFFFCA33`** `boot_isr_tramp_021` (`boot_isr_tramp_021`) — Vector 21: FIFERR, error of the flash control unit; `ram_erase_kit` switches this interrupt off and polls instead. Default handler. [med]
- **`0xFFFFCA49`** `boot_isr_tramp_022` (`boot_isr_tramp_022`) — Vector 22: no hardware source; the only free place between FIFERR and FRDYI. Default handler. [med]
- **`0xFFFFCA5F`** `boot_isr_tramp_023` (`boot_isr_tramp_023`) — Vector 23: FRDYI, flash control unit ready; switched off and polled in `ram_erase_kit`. Default handler. [med]
- **`0xFFFFCA75`** `boot_isr_tramp_024` (`boot_isr_tramp_024`) — Vector 24: no hardware source; first of 4 free places between FRDYI and CMI0. Default handler. [med]
- **`0xFFFFCA8B`** `boot_isr_tramp_025` (`boot_isr_tramp_025`) — Vector 25: no hardware source; second of 4 free places between FRDYI and CMI0. Default handler. [med]
- **`0xFFFFCAA1`** `boot_isr_tramp_026` (`boot_isr_tramp_026`) — Vector 26: no hardware source; third of 4 free places between FRDYI and CMI0. Default handler. [med]
- **`0xFFFFCAB7`** `boot_isr_tramp_027` (`boot_isr_tramp_027`) — Vector 27: no hardware source; fourth of 4 free places between FRDYI and CMI0. Default handler. [med]
- **`0xFFFFCACD`** `boot_isr_tramp_028` (`boot_isr_tramp_028`) — Vector 28: CMI0, first compare-match timer; the application makes its system tick with TPU1 instead. Default handler. [med]
- **`0xFFFFCAE3`** `boot_isr_tramp_029` (`boot_isr_tramp_029`) — Vector 29: CMI1, second compare-match timer; no code for it was found. Default handler. [med]
- **`0xFFFFCAF9`** `boot_isr_tramp_030` (`boot_isr_tramp_030`) — Vector 30: CMI2, third compare-match timer; not used by the application. Default handler. [med]
- **`0xFFFFCB0F`** `boot_isr_tramp_031` (`boot_isr_tramp_031`) — Vector 31: CMI3, fourth and last compare-match timer; its handler slot is empty. Default handler. [med]
- **`0xFFFFCB25`** `boot_isr_tramp_032` (`boot_isr_tramp_032`) — Vector 32: no hardware source; first of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCB3C`** `boot_isr_tramp_033` (`boot_isr_tramp_033`) — Vector 33: no hardware source; second of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCB53`** `boot_isr_tramp_034` (`boot_isr_tramp_034`) — Vector 34: no hardware source; third of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCB6A`** `boot_isr_tramp_035` (`boot_isr_tramp_035`) — Vector 35: no hardware source; fourth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCB81`** `boot_isr_tramp_036` (`boot_isr_tramp_036`) — Vector 36: no hardware source; fifth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCB98`** `boot_isr_tramp_037` (`boot_isr_tramp_037`) — Vector 37: no hardware source; sixth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCBAF`** `boot_isr_tramp_038` (`boot_isr_tramp_038`) — Vector 38: no hardware source; seventh of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCBC6`** `boot_isr_tramp_039` (`boot_isr_tramp_039`) — Vector 39: no hardware source; eighth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCBDD`** `boot_isr_tramp_040` (`boot_isr_tramp_040`) — Vector 40: no hardware source; ninth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCBF4`** `boot_isr_tramp_041` (`boot_isr_tramp_041`) — Vector 41: no hardware source; tenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC0B`** `boot_isr_tramp_042` (`boot_isr_tramp_042`) — Vector 42: no hardware source; eleventh of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC22`** `boot_isr_tramp_043` (`boot_isr_tramp_043`) — Vector 43: no hardware source; twelfth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC39`** `boot_isr_tramp_044` (`boot_isr_tramp_044`) — Vector 44: no hardware source; thirteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC50`** `boot_isr_tramp_045` (`boot_isr_tramp_045`) — Vector 45: no hardware source; fourteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC67`** `boot_isr_tramp_046` (`boot_isr_tramp_046`) — Vector 46: no hardware source; fifteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC7E`** `boot_isr_tramp_047` (`boot_isr_tramp_047`) — Vector 47: no hardware source; sixteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCC95`** `boot_isr_tramp_048` (`boot_isr_tramp_048`) — Vector 48: no hardware source; seventeenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCCAC`** `boot_isr_tramp_049` (`boot_isr_tramp_049`) — Vector 49: no hardware source; eighteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCCC3`** `boot_isr_tramp_050` (`boot_isr_tramp_050`) — Vector 50: no hardware source; nineteenth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCCDA`** `boot_isr_tramp_051` (`boot_isr_tramp_051`) — Vector 51: no hardware source; twentieth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCCF1`** `boot_isr_tramp_052` (`boot_isr_tramp_052`) — Vector 52: no hardware source; twenty-first of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD08`** `boot_isr_tramp_053` (`boot_isr_tramp_053`) — Vector 53: no hardware source; twenty-second of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD1F`** `boot_isr_tramp_054` (`boot_isr_tramp_054`) — Vector 54: no hardware source; twenty-third of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD36`** `boot_isr_tramp_055` (`boot_isr_tramp_055`) — Vector 55: no hardware source; twenty-fourth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD4D`** `boot_isr_tramp_056` (`boot_isr_tramp_056`) — Vector 56: no hardware source; twenty-fifth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD64`** `boot_isr_tramp_057` (`boot_isr_tramp_057`) — Vector 57: no hardware source; twenty-sixth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD7B`** `boot_isr_tramp_058` (`boot_isr_tramp_058`) — Vector 58: no hardware source; twenty-seventh of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCD92`** `boot_isr_tramp_059` (`boot_isr_tramp_059`) — Vector 59: no hardware source; twenty-eighth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCDA9`** `boot_isr_tramp_060` (`boot_isr_tramp_060`) — Vector 60: no hardware source; twenty-ninth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCDC0`** `boot_isr_tramp_061` (`boot_isr_tramp_061`) — Vector 61: no hardware source; thirtieth of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCDD7`** `boot_isr_tramp_062` (`boot_isr_tramp_062`) — Vector 62: no hardware source; thirty-first of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCDEE`** `boot_isr_tramp_063` (`boot_isr_tramp_063`) — Vector 63: no hardware source; thirty-second of 32 free places between CMI3 and IRQ0. Default handler. [med]
- **`0xFFFFCE05`** `boot_isr_tramp_064` (`boot_isr_tramp_064`) — Vector 64: IRQ0, the power key, to `isr_power_key_wake` 0xFFF1D34C. [high]
- **`0xFFFFCE1C`** `boot_isr_tramp_065` (`boot_isr_tramp_065`) — Vector 65: IRQ1, input P11, to `isr_port1_1_change` 0xFFF1D403, which switches the USB supply output P62. [high]
- **`0xFFFFCE33`** `boot_isr_tramp_066` (`boot_isr_tramp_066`) — Vector 66: IRQ2, falling edge of the CI-V receive line, to `civ_start_edge_isr` 0xFFF0C03A for automatic baud rate. [high]
- **`0xFFFFCE4A`** `boot_isr_tramp_067` (`boot_isr_tramp_067`) — Vector 67: External interrupt IRQ3, the fourth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCE61`** `boot_isr_tramp_068` (`boot_isr_tramp_068`) — Vector 68: IRQ4, loss of the supply, to `isr_power_fail` 0xFFF1D3D3, which resets the radio. [high]
- **`0xFFFFCE78`** `boot_isr_tramp_069` (`boot_isr_tramp_069`) — Vector 69: External interrupt IRQ5, the sixth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCE8F`** `boot_isr_tramp_070` (`boot_isr_tramp_070`) — Vector 70: External interrupt IRQ6, the seventh of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCEA6`** `boot_isr_tramp_071` (`boot_isr_tramp_071`) — Vector 71: External interrupt IRQ7, the eighth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCEBD`** `boot_isr_tramp_072` (`boot_isr_tramp_072`) — Vector 72: External interrupt IRQ8, the ninth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCED4`** `boot_isr_tramp_073` (`boot_isr_tramp_073`) — Vector 73: External interrupt IRQ9, the tenth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCEEB`** `boot_isr_tramp_074` (`boot_isr_tramp_074`) — Vector 74: External interrupt IRQ10, the eleventh of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCF02`** `boot_isr_tramp_075` (`boot_isr_tramp_075`) — Vector 75: External interrupt IRQ11, the twelfth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCF19`** `boot_isr_tramp_076` (`boot_isr_tramp_076`) — Vector 76: External interrupt IRQ12, the thirteenth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCF30`** `boot_isr_tramp_077` (`boot_isr_tramp_077`) — Vector 77: External interrupt IRQ13, the fourteenth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCF47`** `boot_isr_tramp_078` (`boot_isr_tramp_078`) — Vector 78: IRQ14, the DV DSP has a message, to `isr_dv_dsp_request` 0xFFF455E8. [high]
- **`0xFFFFCF5E`** `boot_isr_tramp_079` (`boot_isr_tramp_079`) — Vector 79: External interrupt IRQ15, the sixteenth of sixteen pins; not used by the application. Default handler. [med]
- **`0xFFFFCF75`** `boot_isr_tramp_080` (`boot_isr_tramp_080`) — Vector 80: no hardware source; first of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCF8C`** `boot_isr_tramp_081` (`boot_isr_tramp_081`) — Vector 81: no hardware source; second of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCFA3`** `boot_isr_tramp_082` (`boot_isr_tramp_082`) — Vector 82: no hardware source; third of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCFBA`** `boot_isr_tramp_083` (`boot_isr_tramp_083`) — Vector 83: no hardware source; fourth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCFD1`** `boot_isr_tramp_084` (`boot_isr_tramp_084`) — Vector 84: no hardware source; fifth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCFE8`** `boot_isr_tramp_085` (`boot_isr_tramp_085`) — Vector 85: no hardware source; sixth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFCFFF`** `boot_isr_tramp_086` (`boot_isr_tramp_086`) — Vector 86: no hardware source; seventh of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD016`** `boot_isr_tramp_087` (`boot_isr_tramp_087`) — Vector 87: no hardware source; eighth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD02D`** `boot_isr_tramp_088` (`boot_isr_tramp_088`) — Vector 88: no hardware source; ninth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD044`** `boot_isr_tramp_089` (`boot_isr_tramp_089`) — Vector 89: no hardware source; tenth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD05B`** `boot_isr_tramp_090` (`boot_isr_tramp_090`) — Vector 90: no hardware source; eleventh of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD072`** `boot_isr_tramp_091` (`boot_isr_tramp_091`) — Vector 91: no hardware source; twelfth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD089`** `boot_isr_tramp_092` (`boot_isr_tramp_092`) — Vector 92: no hardware source; thirteenth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD0A0`** `boot_isr_tramp_093` (`boot_isr_tramp_093`) — Vector 93: no hardware source; fourteenth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD0B7`** `boot_isr_tramp_094` (`boot_isr_tramp_094`) — Vector 94: no hardware source; fifteenth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD0CE`** `boot_isr_tramp_095` (`boot_isr_tramp_095`) — Vector 95: no hardware source; sixteenth of 16 free places between External interrupt IRQ15 and WOVI. Default handler. [med]
- **`0xFFFFD0E5`** `boot_isr_tramp_096` (`boot_isr_tramp_096`) — Vector 96: WOVI, watchdog in timer mode; here the watchdog is used only to reset the chip. Default handler. [med]
- **`0xFFFFD0FC`** `boot_isr_tramp_097` (`boot_isr_tramp_097`) — Vector 97: no hardware source; the only free place between WOVI and ADI0. Default handler. [med]
- **`0xFFFFD113`** `boot_isr_tramp_098` (`boot_isr_tramp_098`) — Vector 98: ADI0, end of an A/D conversion (unit 0 scans four inputs); the application reads the results without interrupts. Default handler. [med]
- **`0xFFFFD12A`** `boot_isr_tramp_099` (`boot_isr_tramp_099`) — Vector 99: ADI1, end of an A/D conversion (unit 1 scans four inputs); the application reads the results without interrupts. Default handler. [med]
- **`0xFFFFD141`** `boot_isr_tramp_100` (`boot_isr_tramp_100`) — Vector 100: ADI2, end of an A/D conversion (unit 2, single conversions); the application reads the results without interrupts. Default handler. [med]
- **`0xFFFFD158`** `boot_isr_tramp_101` (`boot_isr_tramp_101`) — Vector 101: ADI3, end of an A/D conversion (unit 3, started by a timer); the application reads the results without interrupts. Default handler. [med]
- **`0xFFFFD16F`** `boot_isr_tramp_102` (`boot_isr_tramp_102`) — Vector 102: no hardware source; first of 2 free places between ADI3 and TPU0 compare A. Default handler. [med]
- **`0xFFFFD186`** `boot_isr_tramp_103` (`boot_isr_tramp_103`) — Vector 103: no hardware source; second of 2 free places between ADI3 and TPU0 compare A. Default handler. [med]
- **`0xFFFFD19D`** `boot_isr_tramp_104` (`boot_isr_tramp_104`) — Vector 104: TPU0 capture A, pulses of the remote microphone, to `isr_remote_mic_capture` 0xFFF19BE6. [high]
- **`0xFFFFD1B4`** `boot_isr_tramp_105` (`boot_isr_tramp_105`) — Vector 105: TPU0 compare B; TPU0 needs only capture A, for the remote microphone. Default handler. [med]
- **`0xFFFFD1CB`** `boot_isr_tramp_106` (`boot_isr_tramp_106`) — Vector 106: TPU0 compare C; TPU0 needs only capture A, for the remote microphone. Default handler. [med]
- **`0xFFFFD1E2`** `boot_isr_tramp_107` (`boot_isr_tramp_107`) — Vector 107: TPU0 compare D; TPU0 needs only capture A, for the remote microphone. Default handler. [med]
- **`0xFFFFD1F9`** `boot_isr_tramp_108` (`boot_isr_tramp_108`) — Vector 108: TPU0 overflow; TPU0 needs only capture A, for the remote microphone. Default handler. [med]
- **`0xFFFFD210`** `boot_isr_tramp_109` (`boot_isr_tramp_109`) — Vector 109: no hardware source; first of 2 free places between TPU0 overflow and TPU1 compare A. Default handler. [med]
- **`0xFFFFD227`** `boot_isr_tramp_110` (`boot_isr_tramp_110`) — Vector 110: no hardware source; second of 2 free places between TPU0 overflow and TPU1 compare A. Default handler. [med]
- **`0xFFFFD23E`** `boot_isr_tramp_111` (`boot_isr_tramp_111`) — Vector 111: TPU1 compare A, the 0.5 ms system tick, to `isr_vec_111` 0xFFF3FE06. [high]
- **`0xFFFFD255`** `boot_isr_tramp_112` (`boot_isr_tramp_112`) — Vector 112: TPU1 compare B; TPU1 needs only compare A, for the system tick. Default handler. [med]
- **`0xFFFFD26C`** `boot_isr_tramp_113` (`boot_isr_tramp_113`) — Vector 113: no hardware source; first of 2 free places between TPU1 compare B and TPU1 overflow. Default handler. [med]
- **`0xFFFFD283`** `boot_isr_tramp_114` (`boot_isr_tramp_114`) — Vector 114: no hardware source; second of 2 free places between TPU1 compare B and TPU1 overflow. Default handler. [med]
- **`0xFFFFD29A`** `boot_isr_tramp_115` (`boot_isr_tramp_115`) — Vector 115: TPU1 overflow; TPU1 needs only compare A, for the system tick. Default handler. [med]
- **`0xFFFFD2B1`** `boot_isr_tramp_116` (`boot_isr_tramp_116`) — Vector 116: TPU1 underflow; TPU1 needs only compare A, for the system tick. Default handler. [med]
- **`0xFFFFD2C8`** `boot_isr_tramp_117` (`boot_isr_tramp_117`) — Vector 117: TPU2 compare A, time base of the CI-V baud rate measurement, to `civ_baud_measure_isr` 0xFFF0C0E9. [high]
- **`0xFFFFD2DF`** `boot_isr_tramp_118` (`boot_isr_tramp_118`) — Vector 118: TPU2 compare B; TPU2 needs only compare A, for the baud rate measurement. Default handler. [med]
- **`0xFFFFD2F6`** `boot_isr_tramp_119` (`boot_isr_tramp_119`) — Vector 119: no hardware source; the only free place between TPU2 compare B and TPU2 overflow. Default handler. [med]
- **`0xFFFFD30D`** `boot_isr_tramp_120` (`boot_isr_tramp_120`) — Vector 120: TPU2 overflow; TPU2 needs only compare A, for the baud rate measurement. Default handler. [med]
- **`0xFFFFD324`** `boot_isr_tramp_121` (`boot_isr_tramp_121`) — Vector 121: TPU2 underflow; TPU2 needs only compare A, for the baud rate measurement. Default handler. [med]
- **`0xFFFFD33B`** `boot_isr_tramp_122` (`boot_isr_tramp_122`) — Vector 122: TPU3 compare A; TPU3 runs freely for polled time-outs, without interrupts. Default handler. [med]
- **`0xFFFFD352`** `boot_isr_tramp_123` (`boot_isr_tramp_123`) — Vector 123: TPU3 compare B; TPU3 runs freely for polled time-outs, without interrupts. Default handler. [med]
- **`0xFFFFD369`** `boot_isr_tramp_124` (`boot_isr_tramp_124`) — Vector 124: TPU3 compare C; TPU3 runs freely for polled time-outs, without interrupts. Default handler. [med]
- **`0xFFFFD380`** `boot_isr_tramp_125` (`boot_isr_tramp_125`) — Vector 125: TPU3 compare D; TPU3 runs freely for polled time-outs, without interrupts. Default handler. [med]
- **`0xFFFFD397`** `boot_isr_tramp_126` (`boot_isr_tramp_126`) — Vector 126: TPU3 overflow; TPU3 runs freely for polled time-outs, without interrupts. Default handler. [med]
- **`0xFFFFD3AE`** `boot_isr_tramp_127` (`boot_isr_tramp_127`) — Vector 127: TPU4 compare A, sampling of tone signals, to `isr_vec_127` 0xFFF4077E. [high]
- **`0xFFFFD3C5`** `boot_isr_tramp_128` (`boot_isr_tramp_128`) — Vector 128: TPU4 compare B, RTTY audio sampling at about 6120 Hz, to `rtty_sample_isr` 0xFFF39871. [high]
- **`0xFFFFD3DC`** `boot_isr_tramp_129` (`boot_isr_tramp_129`) — Vector 129: no hardware source; first of 2 free places between TPU4 compare B and TPU4 overflow. Default handler. [med]
- **`0xFFFFD3F3`** `boot_isr_tramp_130` (`boot_isr_tramp_130`) — Vector 130: no hardware source; second of 2 free places between TPU4 compare B and TPU4 overflow. Default handler. [med]
- **`0xFFFFD40A`** `boot_isr_tramp_131` (`boot_isr_tramp_131`) — Vector 131: TPU4 overflow; TPU4 needs only compare A and B, for audio sampling. Default handler. [med]
- **`0xFFFFD421`** `boot_isr_tramp_132` (`boot_isr_tramp_132`) — Vector 132: TPU4 underflow; TPU4 needs only compare A and B, for audio sampling. Default handler. [med]
- **`0xFFFFD438`** `boot_isr_tramp_133` (`boot_isr_tramp_133`) — Vector 133: TPU5 compare A; TPU5 only starts the A/D converter, which needs no interrupt. Default handler. [med]
- **`0xFFFFD44F`** `boot_isr_tramp_134` (`boot_isr_tramp_134`) — Vector 134: TPU5 compare B; TPU5 only starts the A/D converter, which needs no interrupt. Default handler. [med]
- **`0xFFFFD466`** `boot_isr_tramp_135` (`boot_isr_tramp_135`) — Vector 135: no hardware source; the only free place between TPU5 compare B and TPU5 overflow. Default handler. [med]
- **`0xFFFFD47D`** `boot_isr_tramp_136` (`boot_isr_tramp_136`) — Vector 136: TPU5 overflow; TPU5 only starts the A/D converter, which needs no interrupt. Default handler. [med]
- **`0xFFFFD494`** `boot_isr_tramp_137` (`boot_isr_tramp_137`) — Vector 137: TPU5 underflow; TPU5 only starts the A/D converter, which needs no interrupt. Default handler. [med]
- **`0xFFFFD4AB`** `boot_isr_tramp_138` (`boot_isr_tramp_138`) — Vector 138: TPU6 compare A; TPU6 only triggers DMA for the 9600 baud tuner line. Default handler. [med]
- **`0xFFFFD4C2`** `boot_isr_tramp_139` (`boot_isr_tramp_139`) — Vector 139: TPU6 compare B; TPU6 only triggers DMA for the 9600 baud tuner line. Default handler. [med]
- **`0xFFFFD4D9`** `boot_isr_tramp_140` (`boot_isr_tramp_140`) — Vector 140: TPU6 compare C; TPU6 only triggers DMA for the 9600 baud tuner line. Default handler. [med]
- **`0xFFFFD4F0`** `boot_isr_tramp_141` (`boot_isr_tramp_141`) — Vector 141: TPU6 compare D; TPU6 only triggers DMA for the 9600 baud tuner line. Default handler. [med]
- **`0xFFFFD507`** `boot_isr_tramp_142` (`boot_isr_tramp_142`) — Vector 142: TPU6 overflow; TPU6 only triggers DMA for the 9600 baud tuner line. Default handler. [med]
- **`0xFFFFD51E`** `boot_isr_tramp_143` (`boot_isr_tramp_143`) — Vector 143: no hardware source; first of 2 free places between TPU6 overflow and the task switch. Default handler. [med]
- **`0xFFFFD535`** `boot_isr_tramp_144` (`boot_isr_tramp_144`) — Vector 144: no hardware source; second of 2 free places between TPU6 overflow and the task switch. Default handler. [med]
- **`0xFFFFD54C`** `boot_isr_tramp_145` (`sub_FFFFD54C`) — Trampoline for vector 145 that is never used: the vector table points past it, straight to `isr_time_slice` 0xFFF01790, because the task switch saves the registers itself. [high]
- **`0xFFFFD563`** `boot_isr_tramp_146` (`boot_isr_tramp_146`) — Vector 146: TPU7 compare B; TPU7 needs only compare A, for the task switch. Default handler. [med]
- **`0xFFFFD57A`** `boot_isr_tramp_147` (`boot_isr_tramp_147`) — Vector 147: no hardware source; first of 2 free places between TPU7 compare B and TPU7 overflow. Default handler. [med]
- **`0xFFFFD591`** `boot_isr_tramp_148` (`boot_isr_tramp_148`) — Vector 148: no hardware source; second of 2 free places between TPU7 compare B and TPU7 overflow. Default handler. [med]
- **`0xFFFFD5A8`** `boot_isr_tramp_149` (`boot_isr_tramp_149`) — Vector 149: TPU7 overflow; TPU7 needs only compare A, for the task switch. Default handler. [med]
- **`0xFFFFD5BF`** `boot_isr_tramp_150` (`boot_isr_tramp_150`) — Vector 150: TPU7 underflow; TPU7 needs only compare A, for the task switch. Default handler. [med]
- **`0xFFFFD5D6`** `boot_isr_tramp_151` (`boot_isr_tramp_151`) — Vector 151: TPU8 compare A, the 1 kHz RTTY timer, to `rtty_timer_isr` 0xFFF0F02E. [high]
- **`0xFFFFD5ED`** `boot_isr_tramp_152` (`boot_isr_tramp_152`) — Vector 152: TPU8 compare B; TPU8 needs only compare A, for RTTY. Default handler. [med]
- **`0xFFFFD604`** `boot_isr_tramp_153` (`boot_isr_tramp_153`) — Vector 153: no hardware source; the only free place between TPU8 compare B and TPU8 overflow. Default handler. [med]
- **`0xFFFFD61B`** `boot_isr_tramp_154` (`boot_isr_tramp_154`) — Vector 154: TPU8 overflow; TPU8 needs only compare A, for RTTY. Default handler. [med]
- **`0xFFFFD632`** `boot_isr_tramp_155` (`boot_isr_tramp_155`) — Vector 155: TPU8 underflow; TPU8 needs only compare A, for RTTY. Default handler. [med]
- **`0xFFFFD649`** `boot_isr_tramp_156` (`boot_isr_tramp_156`) — Vector 156: TPU9 compare A; no use of TPU9 was found. Default handler. [med]
- **`0xFFFFD660`** `boot_isr_tramp_157` (`boot_isr_tramp_157`) — Vector 157: TPU9 compare B; no use of TPU9 was found. Default handler. [med]
- **`0xFFFFD677`** `boot_isr_tramp_158` (`boot_isr_tramp_158`) — Vector 158: TPU9 compare C; no use of TPU9 was found. Default handler. [med]
- **`0xFFFFD68E`** `boot_isr_tramp_159` (`boot_isr_tramp_159`) — Vector 159: TPU9 compare D; no use of TPU9 was found. Default handler. [med]
- **`0xFFFFD6A5`** `boot_isr_tramp_160` (`boot_isr_tramp_160`) — Vector 160: TPU9 overflow; no use of TPU9 was found. Default handler. [med]
- **`0xFFFFD6BC`** `boot_isr_tramp_161` (`boot_isr_tramp_161`) — Vector 161: TPU10 compare A, one byte of the serial link to the DV DSP, to `isr_dv_link_byte` 0xFFF45673. [high]
- **`0xFFFFD6D3`** `boot_isr_tramp_162` (`boot_isr_tramp_162`) — Vector 162: TPU10 compare B; TPU10 needs only compare A, for the DV DSP link. Default handler. [med]
- **`0xFFFFD6EA`** `boot_isr_tramp_163` (`boot_isr_tramp_163`) — Vector 163: no hardware source; first of 2 free places between TPU10 compare B and TPU10 overflow. Default handler. [med]
- **`0xFFFFD701`** `boot_isr_tramp_164` (`boot_isr_tramp_164`) — Vector 164: no hardware source; second of 2 free places between TPU10 compare B and TPU10 overflow. Default handler. [med]
- **`0xFFFFD718`** `boot_isr_tramp_165` (`boot_isr_tramp_165`) — Vector 165: TPU10 overflow; TPU10 needs only compare A, for the DV DSP link. Default handler. [med]
- **`0xFFFFD72F`** `boot_isr_tramp_166` (`boot_isr_tramp_166`) — Vector 166: TPU10 underflow; TPU10 needs only compare A, for the DV DSP link. Default handler. [med]
- **`0xFFFFD746`** `boot_isr_tramp_167` (`boot_isr_tramp_167`) — Vector 167: TPU11 compare A; no use of TPU11 was found. Default handler. [med]
- **`0xFFFFD75D`** `boot_isr_tramp_168` (`boot_isr_tramp_168`) — Vector 168: TPU11 compare B; no use of TPU11 was found. Default handler. [med]
- **`0xFFFFD774`** `boot_isr_tramp_169` (`boot_isr_tramp_169`) — Vector 169: no hardware source; the only free place between TPU11 compare B and TPU11 overflow. Default handler. [med]
- **`0xFFFFD78B`** `boot_isr_tramp_170` (`boot_isr_tramp_170`) — Vector 170: TPU11 overflow; no use of TPU11 was found. Default handler. [med]
- **`0xFFFFD7A2`** `boot_isr_tramp_171` (`boot_isr_tramp_171`) — Vector 171: TPU11 underflow; no use of TPU11 was found. Default handler. [med]
- **`0xFFFFD7B9`** `boot_isr_tramp_172` (`boot_isr_tramp_172`) — Vector 172: no hardware source; first of 2 free places between TPU11 underflow and 8-bit timer TMR0. Default handler. [med]
- **`0xFFFFD7D0`** `boot_isr_tramp_173` (`boot_isr_tramp_173`) — Vector 173: no hardware source; second of 2 free places between TPU11 underflow and 8-bit timer TMR0. Default handler. [med]
- **`0xFFFFD7E7`** `boot_isr_tramp_174` (`boot_isr_tramp_174`) — Vector 174: 8-bit timer TMR0, compare A; the first of four such timers, none is used. Default handler. [med]
- **`0xFFFFD7FE`** `boot_isr_tramp_175` (`boot_isr_tramp_175`) — Vector 175: 8-bit timer TMR0, compare B; the first of four such timers, none is used. Default handler. [med]
- **`0xFFFFD815`** `boot_isr_tramp_176` (`boot_isr_tramp_176`) — Vector 176: 8-bit timer TMR0, overflow; the first of four such timers, none is used. Default handler. [med]
- **`0xFFFFD82C`** `boot_isr_tramp_177` (`boot_isr_tramp_177`) — Vector 177: 8-bit timer TMR1, compare A; the second of four such timers, none is used. Default handler. [med]
- **`0xFFFFD843`** `boot_isr_tramp_178` (`boot_isr_tramp_178`) — Vector 178: 8-bit timer TMR1, compare B; the second of four such timers, none is used. Default handler. [med]
- **`0xFFFFD85A`** `boot_isr_tramp_179` (`boot_isr_tramp_179`) — Vector 179: 8-bit timer TMR1, overflow; the second of four such timers, none is used. Default handler. [med]
- **`0xFFFFD871`** `boot_isr_tramp_180` (`boot_isr_tramp_180`) — Vector 180: 8-bit timer TMR2, compare A; the third of four such timers, none is used. Default handler. [med]
- **`0xFFFFD888`** `boot_isr_tramp_181` (`boot_isr_tramp_181`) — Vector 181: 8-bit timer TMR2, compare B; the third of four such timers, none is used. Default handler. [med]
- **`0xFFFFD89F`** `boot_isr_tramp_182` (`boot_isr_tramp_182`) — Vector 182: 8-bit timer TMR2, overflow; the third of four such timers, none is used. Default handler. [med]
- **`0xFFFFD8B6`** `boot_isr_tramp_183` (`boot_isr_tramp_183`) — Vector 183: 8-bit timer TMR3, compare A; the fourth of four such timers, none is used. Default handler. [med]
- **`0xFFFFD8CD`** `boot_isr_tramp_184` (`boot_isr_tramp_184`) — Vector 184: 8-bit timer TMR3, compare B; the fourth of four such timers, none is used. Default handler. [med]
- **`0xFFFFD8E4`** `boot_isr_tramp_185` (`boot_isr_tramp_185`) — Vector 185: 8-bit timer TMR3, overflow; the fourth of four such timers, none is used. Default handler. [med]
- **`0xFFFFD8FB`** `boot_isr_tramp_186` (`boot_isr_tramp_186`) — Vector 186: no hardware source; first of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD912`** `boot_isr_tramp_187` (`boot_isr_tramp_187`) — Vector 187: no hardware source; second of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD929`** `boot_isr_tramp_188` (`boot_isr_tramp_188`) — Vector 188: no hardware source; third of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD940`** `boot_isr_tramp_189` (`boot_isr_tramp_189`) — Vector 189: no hardware source; fourth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD957`** `boot_isr_tramp_190` (`boot_isr_tramp_190`) — Vector 190: no hardware source; fifth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD96E`** `boot_isr_tramp_191` (`boot_isr_tramp_191`) — Vector 191: no hardware source; sixth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD985`** `boot_isr_tramp_192` (`boot_isr_tramp_192`) — Vector 192: no hardware source; seventh of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD99C`** `boot_isr_tramp_193` (`boot_isr_tramp_193`) — Vector 193: no hardware source; eighth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD9B3`** `boot_isr_tramp_194` (`boot_isr_tramp_194`) — Vector 194: no hardware source; ninth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD9CA`** `boot_isr_tramp_195` (`boot_isr_tramp_195`) — Vector 195: no hardware source; tenth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD9E1`** `boot_isr_tramp_196` (`boot_isr_tramp_196`) — Vector 196: no hardware source; eleventh of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFD9F8`** `boot_isr_tramp_197` (`boot_isr_tramp_197`) — Vector 197: no hardware source; twelfth of 12 free places between 8-bit timer TMR3 and End of DMA channel 0. Default handler. [med]
- **`0xFFFFDA0F`** `boot_isr_tramp_198` (`boot_isr_tramp_198`) — Vector 198: End of DMA channel 0, tuner data sent, to `isr_tuner_uart_done` 0xFFF42CB5. [high]
- **`0xFFFFDA26`** `boot_isr_tramp_199` (`boot_isr_tramp_199`) — Vector 199: End of DMA channel 1, a voice block was played, to `audio_play_dma_end_isr` 0xFFF13BB8. [high]
- **`0xFFFFDA3D`** `boot_isr_tramp_200` (`boot_isr_tramp_200`) — Vector 200: End of DMA channel 2, a voice block was recorded, to `audio_record_dma_end_isr` 0xFFF13CC3. [high]
- **`0xFFFFDA54`** `boot_isr_tramp_201` (`boot_isr_tramp_201`) — Vector 201: End of DMA channel 3; only channels 0 to 2 are used. Default handler. [med]
- **`0xFFFFDA6B`** `boot_isr_tramp_202` (`boot_isr_tramp_202`) — Vector 202: no hardware source; first of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDA82`** `boot_isr_tramp_203` (`boot_isr_tramp_203`) — Vector 203: no hardware source; second of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDA99`** `boot_isr_tramp_204` (`boot_isr_tramp_204`) — Vector 204: no hardware source; third of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDAB0`** `boot_isr_tramp_205` (`boot_isr_tramp_205`) — Vector 205: no hardware source; fourth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDAC7`** `boot_isr_tramp_206` (`boot_isr_tramp_206`) — Vector 206: no hardware source; fifth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDADE`** `boot_isr_tramp_207` (`boot_isr_tramp_207`) — Vector 207: no hardware source; sixth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDAF5`** `boot_isr_tramp_208` (`boot_isr_tramp_208`) — Vector 208: no hardware source; seventh of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB0C`** `boot_isr_tramp_209` (`boot_isr_tramp_209`) — Vector 209: no hardware source; eighth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB23`** `boot_isr_tramp_210` (`boot_isr_tramp_210`) — Vector 210: no hardware source; ninth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB3A`** `boot_isr_tramp_211` (`boot_isr_tramp_211`) — Vector 211: no hardware source; tenth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB51`** `boot_isr_tramp_212` (`boot_isr_tramp_212`) — Vector 212: no hardware source; eleventh of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB68`** `boot_isr_tramp_213` (`boot_isr_tramp_213`) — Vector 213: no hardware source; twelfth of 12 free places between End of DMA channel 3 and SCI0 receive error. Default handler. [med]
- **`0xFFFFDB7F`** `boot_isr_tramp_214` (`boot_isr_tramp_214`) — Vector 214: SCI0 receive error; the SD card channel is polled. Default handler. [med]
- **`0xFFFFDB96`** `boot_isr_tramp_215` (`boot_isr_tramp_215`) — Vector 215: SCI0 receive data; the SD card channel is polled. Default handler. [med]
- **`0xFFFFDBAD`** `boot_isr_tramp_216` (`boot_isr_tramp_216`) — Vector 216: SCI0 transmit buffer empty; the SD card channel is polled. Default handler. [med]
- **`0xFFFFDBC4`** `boot_isr_tramp_217` (`boot_isr_tramp_217`) — Vector 217: SCI0 transmission finished; the SD card channel is polled. Default handler. [med]
- **`0xFFFFDBDB`** `boot_isr_tramp_218` (`boot_isr_tramp_218`) — Vector 218: SCI1 receive error, link to the Controller, to `sci1_rx_isr` 0xFFF24A32, which clears the error. [high]
- **`0xFFFFDBF2`** `boot_isr_tramp_219` (`boot_isr_tramp_219`) — Vector 219: SCI1 receive data from the Controller, to the same `sci1_rx_isr` 0xFFF24A32 as the error interrupt before it. [high]
- **`0xFFFFDC09`** `boot_isr_tramp_220` (`boot_isr_tramp_220`) — Vector 220: SCI1 transmit buffer empty, next byte for the Controller, to `sci1_tx_isr` 0xFFF249CA. [high]
- **`0xFFFFDC20`** `boot_isr_tramp_221` (`boot_isr_tramp_221`) — Vector 221: SCI1 transmission finished; the Controller link does not need it. Default handler. [med]
- **`0xFFFFDC37`** `boot_isr_tramp_222` (`boot_isr_tramp_222`) — Vector 222: SCI2 receive error on the PC / CI-V port, to `isr_sci2_rx` 0xFFF42D66. [high]
- **`0xFFFFDC4E`** `boot_isr_tramp_223` (`boot_isr_tramp_223`) — Vector 223: SCI2 receive data on the PC / CI-V port; shares `isr_sci2_rx` 0xFFF42D66 with the error interrupt. [high]
- **`0xFFFFDC65`** `boot_isr_tramp_224` (`boot_isr_tramp_224`) — Vector 224: SCI2 transmit buffer empty, to `isr_sci2_tx_empty` 0xFFF42DBA. [high]
- **`0xFFFFDC7C`** `boot_isr_tramp_225` (`boot_isr_tramp_225`) — Vector 225: SCI2 transmission finished, to `isr_sci2_tx_end` 0xFFF42DFF, which turns the line back to receiving. [high]
- **`0xFFFFDC93`** `boot_isr_tramp_226` (`boot_isr_tramp_226`) — Vector 226: SCI3 receive error; no use of this channel was found. Default handler. [med]
- **`0xFFFFDCAA`** `boot_isr_tramp_227` (`boot_isr_tramp_227`) — Vector 227: SCI3 receive data; no use of this channel was found. Default handler. [med]
- **`0xFFFFDCC1`** `boot_isr_tramp_228` (`boot_isr_tramp_228`) — Vector 228: SCI3 transmit buffer empty; no use of this channel was found. Default handler. [med]
- **`0xFFFFDCD8`** `boot_isr_tramp_229` (`boot_isr_tramp_229`) — Vector 229: SCI3 transmission finished; no use of this channel was found. Default handler. [med]
- **`0xFFFFDCEF`** `boot_isr_tramp_230` (`boot_isr_tramp_230`) — Vector 230: SCI4 receive error; a channel the application leaves alone. Default handler. [med]
- **`0xFFFFDD06`** `boot_isr_tramp_231` (`boot_isr_tramp_231`) — Vector 231: SCI4 receive data; a channel the application leaves alone. Default handler. [med]
- **`0xFFFFDD1D`** `boot_isr_tramp_232` (`boot_isr_tramp_232`) — Vector 232: SCI4 transmit buffer empty; a channel the application leaves alone. Default handler. [med]
- **`0xFFFFDD34`** `boot_isr_tramp_233` (`boot_isr_tramp_233`) — Vector 233: SCI4 transmission finished; a channel the application leaves alone. Default handler. [med]
- **`0xFFFFDD4B`** `boot_isr_tramp_234` (`boot_isr_tramp_234`) — Vector 234: SCI5 receive error, to `sci5_rx_error_isr` 0xFFF52FEF. [high]
- **`0xFFFFDD62`** `boot_isr_tramp_235` (`boot_isr_tramp_235`) — Vector 235: SCI5 receive data, to `sci5_rx_isr` 0xFFF52FF7 (ring buffer 0xF0C). [high]
- **`0xFFFFDD79`** `boot_isr_tramp_236` (`boot_isr_tramp_236`) — Vector 236: SCI5 transmit buffer empty, to `sci5_tx_isr` 0xFFF5300D. [high]
- **`0xFFFFDD90`** `boot_isr_tramp_237` (`boot_isr_tramp_237`) — Vector 237: SCI5 transmission finished; the ring buffer driver does not need it. Default handler. [med]
- **`0xFFFFDDA7`** `boot_isr_tramp_238` (`boot_isr_tramp_238`) — Vector 238: SCI6 receive error, to `sci6_rx_error_isr` 0xFFF52FAB. [high]
- **`0xFFFFDDBE`** `boot_isr_tramp_239` (`boot_isr_tramp_239`) — Vector 239: SCI6 receive data, to `sci6_rx_isr` 0xFFF52FB3 (ring buffer 0xEEC). [high]
- **`0xFFFFDDD5`** `boot_isr_tramp_240` (`boot_isr_tramp_240`) — Vector 240: SCI6 transmit buffer empty, to `sci6_tx_isr` 0xFFF52FC9. [high]
- **`0xFFFFDDEC`** `boot_isr_tramp_241` (`boot_isr_tramp_241`) — Vector 241: SCI6 transmission finished; the driver of this port works without it. Default handler. [med]
- **`0xFFFFDE03`** `boot_isr_tramp_242` (`boot_isr_tramp_242`) — Vector 242: no hardware source; first of 4 free places between SCI6 transmission finished and I2C unit 0. Default handler. [med]
- **`0xFFFFDE1A`** `boot_isr_tramp_243` (`boot_isr_tramp_243`) — Vector 243: no hardware source; second of 4 free places between SCI6 transmission finished and I2C unit 0. Default handler. [med]
- **`0xFFFFDE31`** `boot_isr_tramp_244` (`boot_isr_tramp_244`) — Vector 244: no hardware source; third of 4 free places between SCI6 transmission finished and I2C unit 0. Default handler. [med]
- **`0xFFFFDE48`** `boot_isr_tramp_245` (`boot_isr_tramp_245`) — Vector 245: no hardware source; fourth of 4 free places between SCI6 transmission finished and I2C unit 0. Default handler. [med]
- **`0xFFFFDE5F`** `boot_isr_tramp_246` (`boot_isr_tramp_246`) — Vector 246: I2C unit 0, bus event or error; voice recording moves its data by DMA. Default handler. [med]
- **`0xFFFFDE76`** `boot_isr_tramp_247` (`boot_isr_tramp_247`) — Vector 247: I2C unit 0, receive data; voice recording moves its data by DMA. Default handler. [med]
- **`0xFFFFDE8D`** `boot_isr_tramp_248` (`boot_isr_tramp_248`) — Vector 248: I2C unit 0, transmit buffer empty; voice recording moves its data by DMA. Default handler. [med]
- **`0xFFFFDEA4`** `boot_isr_tramp_249` (`boot_isr_tramp_249`) — Vector 249: I2C unit 0, transmission finished; voice recording moves its data by DMA. Default handler. [med]
- **`0xFFFFDEBB`** `boot_isr_tramp_250` (`boot_isr_tramp_250`) — Vector 250: I2C unit 1, bus event or error; voice playback moves its data by DMA. Default handler. [med]
- **`0xFFFFDED2`** `boot_isr_tramp_251` (`boot_isr_tramp_251`) — Vector 251: I2C unit 1, receive data; voice playback moves its data by DMA. Default handler. [med]
- **`0xFFFFDEE9`** `boot_isr_tramp_252` (`boot_isr_tramp_252`) — Vector 252: I2C unit 1, transmit buffer empty; voice playback moves its data by DMA. Default handler. [med]
- **`0xFFFFDF00`** `boot_isr_tramp_253` (`boot_isr_tramp_253`) — Vector 253: I2C unit 1, transmission finished; voice playback moves its data by DMA. Default handler. [med]
- **`0xFFFFDF17`** `boot_isr_tramp_254` (`boot_isr_tramp_254`) — Vector 254: no hardware source; first of 2 free places between I2C unit 1 and the end of the table. Default handler. [med]
- **`0xFFFFDF2E`** `boot_isr_tramp_255` (`boot_isr_tramp_255`) — Vector 255: no hardware source; second of 2 free places between I2C unit 1 and the end of the table. Default handler. [med]

### Fixed vectors (exceptions)

- **`0xFFFFDF45`** `boot_exc_tramp_undefinedinst` (`isr_UndefinedInst`) — Undefined instruction, also raised by data executed as code (0xFFFFFFD0). Goes through 0xFFFFBFE8, offset 0x50, to the default handler. [med]
- **`0xFFFFDF5B`** `boot_exc_tramp_reserved_d4` (`isr_Reserved_D4`) — Reserved fixed vector directly after the undefined-instruction one (0xFFFFFFD4). Goes through 0xFFFFBFE8, offset 0x54, to the default handler. [med]
- **`0xFFFFDF71`** `boot_exc_tramp_privilegedinst` (`isr_PrivilegedInst`) — Privileged instruction executed in user mode (0xFFFFFFD8). Goes through 0xFFFFBFE8, offset 0x58, to the default handler. [med]
- **`0xFFFFDF87`** `boot_exc_tramp_reserved_dc` (`isr_Reserved_DC`) — Reserved fixed vector between the privileged-instruction one and the next reserved ones (0xFFFFFFDC). Goes through 0xFFFFBFE8, offset 0x5C, to the default handler. [med]
- **`0xFFFFDF9D`** `boot_exc_tramp_reserved_e0` (`isr_Reserved_E0`) — Reserved fixed vector, third of the reserved ones (0xFFFFFFE0). Goes through 0xFFFFBFE8, offset 0x60, to the default handler. [med]
- **`0xFFFFDFB3`** `boot_exc_tramp_reserved_e4` (`isr_Reserved_E4`) — Reserved fixed vector just before the floating-point one (0xFFFFFFE4). Goes through 0xFFFFBFE8, offset 0x64, to the default handler. [med]
- **`0xFFFFDFC9`** `boot_exc_tramp_floatingpoint` (`isr_FloatingPoint`) — Floating-point exception, for example division by zero when the exception is enabled (0xFFFFFFE8). Goes through 0xFFFFBFE8, offset 0x68, to the default handler. [med]
- **`0xFFFFDFDF`** `boot_exc_tramp_reserved_ec` (`isr_Reserved_EC`) — Reserved fixed vector just after the floating-point one (0xFFFFFFEC). Goes through 0xFFFFBFE8, offset 0x6C, to the default handler. [med]
- **`0xFFFFDFF5`** `boot_exc_tramp_reserved_f0` (`isr_Reserved_F0`) — Reserved fixed vector, second after the floating-point one (0xFFFFFFF0). Goes through 0xFFFFBFE8, offset 0x70, to the default handler. [med]
- **`0xFFFFE00B`** `boot_exc_tramp_reserved_f4` (`isr_Reserved_F4`) — Reserved fixed vector just before the non-maskable interrupt (0xFFFFFFF4). Goes through 0xFFFFBFE8, offset 0x74, to the default handler. [med]
- **`0xFFFFE021`** `boot_exc_tramp_nmi` (`isr_NMI`) — Non-maskable interrupt, the last one before the reset vector (0xFFFFFFF8). Goes through 0xFFFFBFE8, offset 0x78, to the default handler. [med]
