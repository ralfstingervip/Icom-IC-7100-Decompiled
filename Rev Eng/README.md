# IC-7100 firmware: how the whole radio works

This folder explains the complete IC-7100 firmware (updater release E5): five processors, their boot code and the three flash loaders.
Start here for the overall picture, then follow the links into the subsystems.

| You want | Look at |
|---|---|
| How much is decompiled and documented | [PROGRESS.md](PROGRESS.md), written by `py -3.14 scripts/measure_decompiled.py --write` |
| Open points, suspected firmware bugs, advice for going on | [NOTES.md](NOTES.md) |
| Second-pass verification of larger functions | [CHECKED_ONCE.md](CHECKED_ONCE.md): all 1,552 / 1,552 larger functions verified twice (0 remaining) |
| IDA Pro 9.1 databases with verified names | all 9 `.i64` databases in `decompiled/` carry all 8,528 verified function names and 2,146 global/MMIO/ROM names (`scripts/apply_names_to_ida.py`, `scripts/apply_globals_to_ida.py`) |
| Named C pseudocode (all 9 targets) | [pseudocode_named/](pseudocode_named/) — all 8,528 functions with verified names, globals & descriptions |
| C99 headers & global symbol map | [headers/](headers/) — 8,528 functions + 2,175 RAM/MMIO/ROM globals (`symbols.json` + 9 `.h` files) |
| Named callgraphs (all 9 targets) | [callgraphs/README.md](callgraphs/README.md) — 8,174 nodes and 16,334 call edges mapped to verified names |
| Deep-dive guides & decoders | [guides/](guides/) — band/region limits, CI-V/service mode, inter-CPU protocols, packaging & round-trip verification |
| What one function does | search its address, for example `0xFFF17B85`, in `Rev Eng/<processor>/*.md` |
| The raw lifted/decompiled C of a function | search the same address in `Rev Eng/pseudocode/<processor>/*.c` |
| How the C was made and how far to trust it | [How reliable is this?](#how-reliable-is-this) |

Everything was found by reading the code. Nothing was tested on a radio.

## The five processors

```mermaid
flowchart LR
 subgraph Head[Control head]
  FP[Controller CPU<br>STM32F101VF<br>touch, keys, dials, LCD]
 end
 subgraph Main[Main unit]
  MC[Main CPU<br>RX610<br>all radio logic]
  SC[Sub CPU<br>H8S/20102<br>local oscillators, TX gating]
  IF[IF DSP<br>TMS320C6745<br>filters, demodulators, modulators]
  DV[DV DSP<br>TMS320C55x<br>D-STAR modem and voice codec]
 end
 PC[PC, CI-V, cloning]
 SD[SD card]
 GPS[GPS / data ports]
 FP <-->|serial 38400 baud| MC
 MC <-->|clocked serial, Main is master| SC
 MC <-->|32-bit command words| IF
 MC <-->|SPI, short frames| DV
 MC <-->|I2C, recorder audio| IF
 IF <-->|48 kHz audio| DV
 PC <-->|SCI2| MC
 SD <-->|SPI, SCI0| MC
 GPS <-->|SCI5, SCI6| MC
```

| Processor | Job | Documents |
|---|---|---|
| Main CPU | Owns every setting and decision: tuning, modes, memories, menus, D-STAR logic, CI-V, SD card. The others are its servants. | [main_cpu](main_cpu) |
| Controller CPU | Draws what the Main CPU tells it and reports touches, keys and dials. It holds the menu texts in English and Japanese, but takes no radio decisions. | [controller_cpu](controller_cpu) |
| Sub CPU | Turns frequency and mode into settings for two DDS chips, chooses VCO and dividers, and has the last word on the transmit lines. | [sub_cpu](sub_cpu) |
| IF DSP | Everything between the 36 kHz IF and audio: filters, AGC, notch, noise reduction, demodulators, modulators, speech compressor, voice announcements. | [if_dsp](if_dsp) |
| DV DSP | D-STAR: GMSK modem, framing, error correction and the AMBE-type voice codec. | [dv_dsp](dv_dsp), [dv_dsp_boot](dv_dsp_boot) |

## The links between them

| Link | Physical | Frame | Both ends |
|---|---|---|---|
| Main CPU to Controller | serial, 38400 8N1 | `FE <offset, 2 bytes> <data> FD` into a 952-byte display map; bytes from FD up are sent as `FF, b & 0F`; no checksum | [Main side](main_cpu/M05_controller_link_and_power.md), [Controller side](controller_cpu/A_main_cpu_link.md) |
| Controller to Main CPU | same line | `FE <offset, 1 byte> <data> FD` into a 32-byte status block: keys, touch, dials, knobs. About 220 ms without a valid frame makes the Main CPU switch off | same |
| Main CPU to Sub CPU | clocked serial, Main CPU is master | `FC <offset> <data> FE` (settings), `FB 01 FE`, `FB 02 FE` | [Main side](main_cpu/M09_speech_and_sub_cpu_link.md), [Sub side](sub_cpu/main_link_and_system.md) |
| Main CPU to IF DSP | bit-banged into McASP1 | 32-bit words, top byte is the command | [Main side](main_cpu/M03_if_dsp_link.md), [DSP side](if_dsp/host_command_link.md) |
| Main CPU to DV DSP | bit-banged SPI, DSP is slave | `<length> <command> <payload> FF` | [Main side](main_cpu/M10_dv_dsp_link.md), [DSP side](dv_dsp/A_host_link.md) |
| Recorder audio | I2C with DMA, IF DSP is slave 0x55 | 160 bytes every 10 ms | [Main side](main_cpu/M03_if_dsp_link.md), [DSP side](if_dsp/audio_frame_and_outputs.md) |
| IF DSP to DV DSP | digital audio, 48 kHz content | FM detector and microphone one way, modulation and speech the other | [IF side](if_dsp/audio_frame_and_outputs.md), [DV side](dv_dsp/A_audio_paths.md) |
| PC to Main CPU | SCI2 | CI-V `FE FE <to> <from> <command> ... FD`; cloning uses the same port | [CI-V](main_cpu/M02_civ_command_table_and_set_handlers.md), [cloning](main_cpu/M02_clone_and_icf_files.md) |

## What happens when ...

### ... you switch on
1. Each processor starts from its own boot code: [Main CPU](main_cpu/M01_rtos_kernel_and_startup.md), [Controller](controller_cpu/A_bootloader.md), [Sub CPU](sub_cpu/boot_and_flash_update.md), [DV DSP](dv_dsp_boot/dv_dsp_boot.md), [IF DSP](if_dsp/boot_runtime.md). A processor without a valid application stays in its boot code and waits for an update.
2. The Main CPU starts a small multitasking kernel with 11 tasks. Task 1 is the radio; the others do slow work such as SD card files, call sign searches and logs.
3. [`cold_start`](main_cpu/M04_power_on_reset_and_shutdown.md) checks the settings memory, repairs or resets it if needed, handles keys held at power-on, and brings up the other processors.
4. The [main loop](main_cpu/M06_main_loop_and_region.md) then runs forever and calls each service once per pass.

### ... you turn the dial or touch the screen
1. The Controller filters the input and puts it in its status block ([inputs](controller_cpu/A_front_panel_inputs.md), [touch areas](controller_cpu/B_touch_hit_testing.md)).
2. The Main CPU turns it into an action number and looks up the handler in a 280-entry table ([keys and touch](main_cpu/M04_key_and_touch_dispatch.md), [dial](main_cpu/M03_dial_and_message_windows.md)).
3. The handler changes the [operating state](main_cpu/M09_operating_state_dr_and_swr.md) and marks what has to be refreshed.
4. The Sub CPU gets the new frequency, the IF DSP the new mode and filters. Only changes are sent.
5. The [renderer](main_cpu/M06_display_map_renderer.md) fills the display map with text and flags. The [Controller](controller_cpu/A_screens.md) paints the 200 x 128 pixels.

### ... you receive a signal
The signal passes three conversions before it becomes digital ([frequency plan](sub_cpu/synthesizer_and_tx_control.md)):

| Step | Frequency | Controlled by |
|---|---|---|
| First IF | 124.487 MHz (WFM 134.732 MHz) | first LO, a DDS clocked at 372.096 MHz, set by the Sub CPU |
| Second IF | 455 kHz (WFM 10.7 MHz) | fixed 124.032 MHz oscillator (derived, not seen in code) |
| Third IF | 36 kHz | third LO near 419 kHz, set by the Sub CPU |

The IF DSP samples the 36 kHz IF at 96 kHz. It then runs the [noise blanker, notch, channel filter and AGC](if_dsp/rx_if_agc_filters.md), the [demodulator and noise reduction](if_dsp/demodulators_noise_reduction.md), and the [audio outputs](if_dsp/audio_frame_and_outputs.md). One pass of the chain takes 83.3 microseconds. [Squelch](main_cpu/M07_squelch_and_signal_level.md) is decided by the Main CPU from the noise and signal levels the DSP reports.

### ... you transmit
1. The [request collector](main_cpu/M09_timers_tone_decoder_tx_request.md) gathers every reason to transmit: microphone, CI-V, VOX, CW, voice memory, DV, data port.
2. The [transmit sequencer](main_cpu/M10_transmit_control_and_tuner.md) steps through eight states, so that receiver, relays, power stage and signal switch in the right order.
3. The Sub CPU raises the band's transmit line only if the hardware request and its own checks agree.
4. The IF DSP [builds the signal](if_dsp/tx_chain.md): audio, speech compressor, tones, modulator.

### ... you use D-STAR
1. In [DR mode](main_cpu/M11_dr_from_to_selection.md) you choose FROM and TO. The [DR record](main_cpu/M13_dr_record_and_repeater_list.md) turns them into frequency, offset and the call signs UR, R1 and R2.
2. The Main CPU builds the [radio header](main_cpu/M10_dv_callsigns_and_reception.md) and sends it to the DV DSP.
3. The DV DSP codes speech to 48 bits per 20 ms ([encoder](dv_dsp/B_Encoder_Analysis.md), [quantiser](dv_dsp/B_Quantiser_And_Params.md)), adds [error correction](dv_dsp/B_FEC.md), builds the [D-STAR frames](dv_dsp/A_dstar_framing.md) and [modulates](dv_dsp/A_gmsk_modem.md) them at 4800 bit/s.
4. Reception runs the other way. Header, messages and positions go to the Main CPU ([slow data](main_cpu/M10_slow_data_and_gps.md)), which shows the [ticker](main_cpu/M03_dstar_ticker_and_position_window.md) and keeps the [history](main_cpu/M11_rx_history_and_call_sign_screens.md).

### ... you update the firmware
The PC updater talks to the Main CPU, whose [update service](main_cpu/M01_civ_port_and_update_service.md) passes the data on to the Sub CPU and the Controller and programs both DSP flash chips itself. The three microcontrollers get a small loader into RAM first ([Main](main_loader/main_loader.md), [Controller](controller_loader/controller_loader.md), [Sub](sub_loader/sub_loader.md)), which then rewrites their flash.

## Main CPU subsystems

| Area | Documents |
|---|---|
| Kernel, drivers, start-up | [kernel](main_cpu/M01_rtos_kernel_and_startup.md), [drivers](main_cpu/M01_lowlevel_drivers.md), [power-on and reset](main_cpu/M04_power_on_reset_and_shutdown.md), [main loop and regions](main_cpu/M06_main_loop_and_region.md), [timers](main_cpu/M09_timers_tone_decoder_tx_request.md), [task bodies](main_cpu/M10_tone_scan_weather_knobs_tasks.md) |
| Remote control and cloning | [CI-V commands](main_cpu/M02_civ_command_table_and_set_handlers.md), [CI-V replies](main_cpu/M02_civ_dispatch_and_replies.md), [CI-V port and updates](main_cpu/M01_civ_port_and_update_service.md), [cloning and ICF files](main_cpu/M02_clone_and_icf_files.md) |
| Tuning, modes, memories | [operating state](main_cpu/M09_operating_state_dr_and_swr.md), [bands, RTTY, dial](main_cpu/M02_bands_rtty_and_main_dial.md), [VFO and memory keys](main_cpu/M05_vfo_memory_direct_entry.md), [memory channels](main_cpu/M06_memory_channels.md), [scan and scope](main_cpu/M08_rtc_rtty_scan_scope.md), [front end and meters](main_cpu/M08_meters_frontend_priority_memopad.md) |
| Audio, CW, transmit | [transmit sequencer and tuner](main_cpu/M10_transmit_control_and_tuner.md), [keyer and levels](main_cpu/M04_keyer_levels_and_audio_control.md), [DTMF and CW keying](main_cpu/M03_dtmf_nvram_cw_keying.md), [helpers](main_cpu/M01_operating_helpers.md), [squelch](main_cpu/M07_squelch_and_signal_level.md), [filters and shared library](main_cpu/M04_filter_fft_and_utility_library.md), [speech and Sub CPU link](main_cpu/M09_speech_and_sub_cpu_link.md) |
| Screens, keys, menus | [key dispatch](main_cpu/M04_key_and_touch_dispatch.md), [mode and filter keys](main_cpu/M05_operating_state_keys.md), [screen and editor keys](main_cpu/M05_screen_and_editor_keys.md), [screen manager](main_cpu/M08_screen_manager.md), [quick menu](main_cpu/M08_quick_menu.md), [menus and settings](main_cpu/M06_menus_and_settings.md), [menu actions](main_cpu/M07_menu_actions.md), [menu pages](main_cpu/M07_menu_list_and_setting_pages.md), [setting callbacks](main_cpu/M09_screens_and_setting_callbacks.md), [text editor](main_cpu/M03_text_entry.md), [main screen](main_cpu/M05_main_screen_display.md), [message windows](main_cpu/M03_dial_and_message_windows.md) |
| D-STAR | [state and calls](main_cpu/M12_dstar_dv_state_and_calls.md), [headers](main_cpu/M10_dv_callsigns_and_reception.md), [DSP link](main_cpu/M10_dv_dsp_link.md), [slow data](main_cpu/M10_slow_data_and_gps.md), [FROM and TO](main_cpu/M11_dr_from_to_selection.md), [DR record](main_cpu/M13_dr_record_and_repeater_list.md), [lists](main_cpu/M12_repeater_and_call_sign_lists.md), [RX>CS](main_cpu/M13_rx_to_call_sign.md), [name search](main_cpu/M12_call_sign_name_search.md), [history keys](main_cpu/M05_voice_history_dr_keys.md), [history pages](main_cpu/M11_rx_history_and_call_sign_screens.md), [storage task](main_cpu/M13_storage_task_and_histories.md) |
| GPS and data ports | [NMEA, clock, D-PRS](main_cpu/M11_gps_clock_and_dprs.md), [GPS memories](main_cpu/M13_gps_memory_and_position_formats.md), [near repeaters](main_cpu/M14_gps_memory_and_near_repeater.md), [USB2 and DATA1](main_cpu/M12_usb2_data1_ports_and_gps_position.md), [GPS and SD pages](main_cpu/M07_dstar_gps_sd_pages.md) |
| SD card and recordings | [file pages](main_cpu/M16_sd_card_pages.md), [jobs](main_cpu/M14_sd_card_jobs.md), [file requests](main_cpu/M14_file_request_service.md), [card state](main_cpu/M15_sd_card_state_and_file_menu.md), [recorder and player](main_cpu/M15_voice_recorder_and_player.md), [WAV files](main_cpu/M15_voice_wav_files_and_jobs.md), [WAV information](main_cpu/M14_voice_file_info.md), [RX and QSO logs](main_cpu/M16_history_logs.md), [RTTY log](main_cpu/M16_rtty_decode_log.md) |
| File system library | [common part](main_cpu/M17_gr_file_core.md), [FAT](main_cpu/M17_fat_filesystem.md), [formatting](main_cpu/M17_fat_format.md), [card driver](main_cpu/M17_sd_card_block_driver.md), [SPI layer](main_cpu/M16_sd_spi_driver.md), [mounting](main_cpu/M18_filesystem_api_and_sd_mount.md) |
| Boot loader, compiler runtime | [boot loader](main_cpu/M18_bootloader.md), [time and C runtime](main_cpu/M18_time_and_c_runtime.md) |
| Service | [factory adjustment](main_cpu/M01_factory_adjustment.md) |

The files `X1_` to `X3_` describe routines that IDA had hidden inside other functions.

## Named C, headers, callgraphs and deep-dive guides

| Deliverable | Path | Summary & reproducible generator |
|---|---|---|
| Named C pseudocode | [pseudocode_named/](pseudocode_named/) | All 8,528 functions across all 9 targets with verified function names, global/MMIO symbols, and doc headers (`scripts/propagate_names_to_pseudocode.py` for the 7 non-C55x targets; structured C55x lift `scripts/lift_c55x_structured.py` for `dv_dsp` and `dv_dsp_boot`) |
| C99 headers & symbol map | [headers/](headers/) | Per-target `.h` headers + `symbols.json` indexing all 8,528 verified functions and 2,175 collision-free RAM/MMIO/ROM globals (`scripts/extract_globals_and_headers.py`); 2,146/2,159 in-segment globals also applied to all 9 `.i64` DBs (`scripts/apply_globals_to_ida.py`) |
| Named callgraphs | [callgraphs/README.md](callgraphs/README.md) | All 9 targets' callgraphs (`8,174` nodes, `16,334` edges) mapped to verified function names with hub analysis (`scripts/propagate_names_to_pseudocode.py`) |
| DV DSP 101 hidden parallel ops | [dv_dsp/C_hidden_parallel_instructions.md](dv_dsp/C_hidden_parallel_instructions.md) | Complete catalog of all 101 TMS320C55x parallel double instructions hidden by IDA, with decoded full pairs and functional impact |
| Band plan, regions & TX limits | [guides/band_region_tx_limits.md](guides/band_region_tx_limits.md), [guides/band_region_tables.json](guides/band_region_tables.json) | All 11 region profiles, RX/TX band-edge tables, LO frequency plan, and Main/Sub TX-gating logic extracted directly from `extracted/` (`scripts/dump_band_region_tables.py`) |
| CI-V, factory adj & service mode | [guides/civ_and_service_commands.md](guides/civ_and_service_commands.md), [guides/civ_command_table.json](guides/civ_command_table.json) | Complete CI-V `0x00`–`0x28` & `1A 05` command matrix, 109 factory adjustment items, and Controller service/test mode reference (`scripts/dump_civ_tables.py`) |
| Inter-CPU wire protocols | [guides/inter_cpu_protocols.md](guides/inter_cpu_protocols.md) | Authoritative specification of all 5 inter-processor & host protocols, paired with standalone passive frame decoder `scripts/decode_protocols.py` (33/33 selftests passing) |
| Packaging, memory maps & verification | [guides/firmware_packaging_and_verification.md](guides/firmware_packaging_and_verification.md) | Updater PE layout, XOR cipher, checksums, C55x/AIS/RX610 SW4 formats, recovery vs bricking boundaries, and 6 bug binary anatomies, paired with read-only byte-exact verifier `scripts/verify_firmware_roundtrip.py` |

## How reliable is this?

**Where the C comes from**

| Processor | C made by | Remarks |
|---|---|---|
| Controller, its loader | Hex-Rays, some functions Ghidra | best quality |
| Main CPU, Sub CPU, loaders | Ghidra 12.2 with third-party processor modules | the RX and H8S modules defined some instructions wrongly (carry, compare, rotate, multiply). `scripts/ghidra/patch_rx.py` and `patch_h8s.py` correct them, and `patch_cspec.py` corrects how calls pass arguments and results; tests below |
| IF DSP | Ghidra with a third-party module | one waiting-time rule corrected (`patch_c6000.sh`). Ghidra cannot follow the hand-optimised pipelined loops, so 81 functions carry a hand-made correction from `pseudocode_fixes/if_dsp`; where both are shown, that one counts |
| DV DSP | `scripts/lift_c55x.py` | a line-by-line translation of the assembly into C-like statements, because no C decompiler for this processor was available. IDA hides the second half of 101 double instructions; the script decodes them from the bytes and marks them `hidden in IDA`. The files in `decompiled/` still lack them |

**Tests of the corrected processor modules** (Ghidra emulator, scripts in `scripts/ghidra/tests`)
- RX: the firmware's own floating-point divide, add, subtract, multiply, square root and integer conversion gave the exact result in 2,400 of 2,400 random cases; string compare and search in 600 of 600.
- H8S: 29 instructions with 300 random cases each, 8,700 of 8,700 correct.
- RX, results of calls: `scripts/check_lost_results.py` follows the assembly after every call and finds no function shown as `void` whose result is used (before the correction: 138 functions, 355 calls). `measure_decompiled.py` runs this test too.
- DV DSP: the decoding of double instructions agrees with all 99 pairs that IDA shows in full.

These tests cover the instructions named, not every instruction of the processors. A few unreachable blocks are left out of the C by Ghidra: mostly the divide-by-zero side of a division and waits for interrupts.

Leftovers you may meet in the C: `extraout_R2` is a register the function called before left behind, usually a second result; `CONCAT13(x, (int3)y)` as an argument is the single byte `x`. Some functions return a value nobody uses.

Variable and structure names are not recovered, and the C is meant for reading, not for compiling.

**Confidence marks.** Every function entry ends with `[high]`, `[med]` or `[low]`: seen in the code, partly inferred, or a guess. Names of chips and jacks outside the processors are mostly inferred.

**Making everything again**

Configure `GHIDRA` and `JAVA_HOME` in `scripts/ghidra/env.sh` (or export them in your environment). Once a patched Ghidra is configured, only this is needed:
```
py -3.14 scripts/ghidra/prep_ghidra.py <workdir>
bash scripts/ghidra/run_ghidra.sh <workdir> <target>
py -3.14 scripts/build_pseudocode.py <workdir>
py -3.14 scripts/measure_decompiled.py --write
```
For a new installation, take Ghidra 12.2 with the modules `rx-proc-ghidra`, `H8S2000` and `C6000`, set the paths in `env.sh`, and patch the modules once, in this order. `<ext>` is `$GHIDRA/Ghidra/Extensions`:
```
source scripts/ghidra/env.sh
py -3.14 scripts/ghidra/patch_rx_be.py <ext>/rx-proc-ghidra/data/languages
py -3.14 scripts/ghidra/patch_rx.py    <ext>/rx-proc-ghidra/data/languages
py -3.14 scripts/ghidra/patch_h8s.py   <ext>/H8S/data/languages
py -3.14 scripts/ghidra/patch_cspec.py <ext>
bash scripts/ghidra/patch_c6000.sh
```
Compile `rx62t.slaspec`, `rx62t_sw4.slaspec` and `h8s_2000.slaspec` with `$GHIDRA/support/sleigh`.
