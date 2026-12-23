# Factory adjustment mode

The IC-7100 contains a complete alignment program for the factory and service shop. It walks through 108 items (`13.8 SET`, `Total Gain HF1`, `POWER HF 1OO%`, `SWR VHF`, `REF OSC`, `S9 Level HF` and so on). For each one it tunes the radio to a fixed frequency and mode, waits for the meters to settle, checks or searches a value and stores it. The result is a 248-byte calibration block that the transmitter, receiver and meter code use at run time.

Items can be operated with keys on the controller, with the dial (`FFF104E2`), or remotely over CI-V (`FFF09C87`, `FFF09CB5`, `FFF09CC7`), which is how a production line would drive it. Adjustment texts use the letter O instead of the digit zero.

## How it works

### Item, setup row, routine
Item `n` is entry `n` of the table at `FFF7CC40` (8 bytes each):

| Byte | Meaning |
|---|---|
| 0 | First setup row (index into the 5-byte rows at `FFF97140`) |
| 1 | Routine type; the routine is `FFF7CFA8[type-1]` |
| 2 | Edit kind: how the dial and CI-V change the value and its range |
| 3 | 0 |
| 4-7 | Pointer to the item name |

A setup row describes the state of the radio for one step:

| Field | Meaning |
|---|---|
| byte 0, bits 7-2 | Test frequency index (`FFF7D028`) |
| byte 1, bits 7-4 | Operating mode |
| byte 1, bits 3-2 | Argument of `FFF366B6` |
| byte 2, bits 7-6 | Index into `FFF97136` (0, `0x0D`, `0x4C`, `0x80`), passed to `FFF18603` |
| byte 2, bits 5-3 | Transmit drive: 1 zero, 2 Min, 3 the 50 % value, 4 the 100 % value, 5 `0x67`, 6 `0xFF` |
| byte 2, bits 2-0 | Drive preset for `0x88FA` from `FFF97139`: 1-6 = `0`, `0x33`, `0x99`, `0x5B`, `0x7F`, `0xC1`; 0 = unchanged |
| byte 3, bits 7-6 | `0x88F4`: 1 = 0, 2 = `0xFF`, 3 = `0x66`, 0 = keep user value |
| byte 3, bit 5 / bit 3 | Flags `0x88F5` / `0x88F6` |
| byte 3, bit 4 | Force driver bias to 0 (`0x88FB`) |
| byte 3, bit 2 | Bit 7 of `0xDA7B` |
| byte 4, bits 7-4 | Settling time index: 5, 100, 200, 300, 500, 2000, 2500 ticks (`FFF8824C`) |
| byte 4, bits 3-2 | Argument of `FFF359A8` |

Test frequencies (MHz): 1.91, 7.1, 14.1, 14.15, 28.5, 50.1, 51, 70.1, 75.2, 90.2, 128.8, 129.2, 144.2, 146, 146.02, 146.2, 170.2, 400.2, 435, 435.02, 440, 469.8.

### State machine

```mermaid
stateDiagram-v2
  [*] --> Idle: item loaded (FFF039D9)
  Idle --> Settle: start key or CI-V (FFF047C3)
  Settle --> Step: timer 36EE reaches 2C1A
  Step --> Settle: next step, setup row+1 (FFF047D4)
  Step --> Settle: same step again (FFF047E9)
  Step --> Idle: finish(1 OK or 2 NG) (FFF047FC)
```

`adj_run_step` runs from the main loop. When the settling time has passed it calls the routine for the running type with the step number. The routine ends by asking for the next step, by re-arming the same step, or by `finish`. Result 1 saves the block, steps to the next item and plays beep `0x11`. Result 2 reloads the item from EEPROM (dropping the change) and plays beep `0x10`.

### Items

| Items | Name | Type | Values (RAM) |
|---|---|---|---|
| 1 | 13.8 SET | 2 | `D455` supply reading, `D457` current baseline |
| 2-4 | ID HF, ID V/UHF, DID current targets | 3 | `D459`, `D45A`, `D45B` |
| 6, 7, 9, 11 | HFID1V, HFID2V, DIDV, VUID1V bias | 5 (6 = trim by hand) | `D45C`, `D45E`, `D45F`, `D45D` |
| 13-16 | ID-APC HF, 70M, VHF, UHF | `17` | `D4B4`-`D4B7` |
| 18-22, 55, 65 | Total Gain, transmit | `0E`, `1C` | `D461`-`D467` |
| 24, 32, 40, 57, 67 | POWER Min | 9 | `D46B`-`D46F` |
| 25, 33, 41, 58, 68 | POWER 10% | `0B` | `D470`-`D474` |
| 26, 34, 42 | POWER Tuner | `0A` | `D4A7`-`D4A9` |
| 27, 35, 43, 59, 69 | POWER 50% | `0B` | `D475`-`D479` |
| 28, 36, 44, 60, 70 | POWER 100% | `0B` | `D47A`-`D47E` |
| 30, 38, 46 | AM ratio | `0C` | `D4AF`-`D4B1` |
| 47 | ID-APC CHECK | `1E` | None |
| 48, 49, 61, 71 | ALC | `0F` | `D4B9`.. and `D4C9`.. per band group |
| 50, 51, 62, 72 | DRIVE | `10` | `D4D1` (12 bytes) |
| 52, 53, 63, 73 | SWR | `20`, `11` | Reference points in `D4DF`..`D506` |
| 75 | REF OSC | `12` | `D507` |
| 77, 78 | VD-APC START, 75% | `1F` | `D508`, `D509` |
| 80-84 | POWER Down | `0D` | `D4AA`-`D4AE` |
| 85 | RX IFT | `18` (`19` manual) | `D53F`, `D540` |
| 86, 87, 97, 103 | Total Gain, receive | 7 (8 manual) | `D50A`-`D50D` |
| 88, 89, 98, 99, 104-108 | S-meter points | `14` | `D523`.. (HF), `D529`.. (VHF), `D52F`.. (UHF), `D533`.. (WFM) |
| 90-95, 100-102 | Tuned BPF | `15` (`16` manual) | Pairs at `D50E`.. |
| 96 | RX IF Trap VHF | `1A` (`1B` manual) | `D520` |

Items 5, 8, 10, 12, 17 and others of type 1 are headings; starting them just moves on.

### Automatic procedures
- **Bias (type 5):** start at 0 and raise the bias by one every 20 ticks until the drain-current reading reaches `baseline + target * 10230 / 3300`. Items 6 and 7 use the HF target, item 9 the driver target and item 11 the sum of the V/UHF and driver targets, chosen by `FFF9741F`. Reaching 255 is a failure.
- **Power points (type 0B):** the measured forward power (taken as 95 % for the 100 % point) and the drive level must exceed those of the next lower point. Both are stored. The 100 % point also stores forward and reflected power as the matched-load half of the SWR record.
- **SWR (types 11, 20):** the same two readings with a mismatched load give the other half. An SWR record is four u16: forward and reflected matched, forward and reflected mismatched.
- **ALC (type 0F):** three readings at rising drive must increase. The first is stored with `0x5D` added, the third as stored, and the middle one separately as the threshold for DRIVE.
- **DRIVE (type 10):** a 3-byte script per step (`FFF970EE`, `FFF97100`, `FFF97112`, `FFF97124`) holds action bits (`0x80` one count up, `0x40` search, `0x20`/`0x10` end) and the target cell; the frequency comes from the setup row. In a search step drive `0x88FA` is raised until the ALC reading reaches the stored threshold and the result goes into a 4 x 3 table.
- **BPF and IFT peak search (types 15, 18):** two tuning values are optimised alternately in 4 passes. The first pass of each sweeps ±`0x40` (BPF) or 0-255 (IFT), the second ±`0x10`. The new value is the middle between the first point with the highest level and the first point below it. The final level must beat a stored S-meter point.
- **IF trap (type 1A):** sweep 0-255 and keep the value with the lowest level.
- **Receive gain (type 7):** the IF DSP does the work. Setting `88F8` starts its sensitivity test (host command `0x6B`, see `Rev Eng/if_dsp/host_command_link.md`), `8D88` is the busy flag, `8D89` the fail flag and `8D87` the resulting gain.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `FFF7CC40` | Item table, items 0-108 | `FFF031AC`, `FFF031E8` |
| `FFF7CFA8` | Routine pointers for types 1-`20` | `FFF04789` |
| `FFF7D028` | 22 test frequencies in Hz | `FFF04829` |
| `FFF7D080` / `FFF7D248` | Item to value pointer / item to power-meter reference pointer, 8-byte entries, `FF` end | `FFF038F8`, `FFF03915` |
| `FFF7D2F0` | Bias pointers for items 6-11 | `FFF03D18` |
| `FFF88234` | u16 highest item index of each page (15, 36, 9, 9, 1, 2, 5, 4, 9, 5, 2) | `FFF039A5` |
| `FFF97140` | 5-byte setup rows | `FFF04829` |
| `FFF96FF6` | Default calibration block | `FFF04AF0` |
| `2C10` | Struct: +0 page open, +2 index, +4 item, +6 routine type (0 idle), +7 step, +8 settling, +A settle time, +C setup row, +D result, +E group, +10.. scratch | All routines |
| `36EE` | Settling timer | `FFF04789` |
| `88F1`, `88F2`, `88F3` | Two modifier keys (coarse choice of which value is changed), key code | `FFF034B5` |
| `88FA`, `88FB` | Drive level and driver bias in use | `FFF04A01`..`FFF04A1C` |
| `D455` | 248-byte calibration block, EEPROM `0x1FC00` | `FFF04A25`, `FFF04A69` |
| `D5BC` | Transmit power level sent to hardware | `FFF04829` |

## Interfaces
- Main loop `FFF28ED0` calls `FFF034B5` (keys) and `FFF04789` (step).
- CI-V service command handlers `FFF09C87`, `FFF09CB5`, `FFF09CC7`; dial handler `FFF104E2`; display `FFF284F7`, `FFF2842B`.
- Meters: `FFF35692` (S-meter, from the IF DSP status word), `FFF3569F` (WFM level), `FFF356A7` (ALC), `FFF356AF` (forward), `FFF356B7` (reflected).
- Storage: `FFF175AE` read, `FFF1754D` write, `FFF1AC14` difference search.

## Open questions
- Partially resolved: `0xFFF366B6` (`preamp_set`, `M08_meters_frontend_priority_memopad.md`) sets the preamp bits `0xD600 b7-b6` (clearing ATT `b5` when non-zero); `88F4` is forwarded to the Sub CPU parameter frame (`subcpu_build_parameters`, `0xFFF3DEA8`), `88F5` overrides TX tracking (`0xFFF36159`), and `88F6` overrides bit 9 of shift-register word `0x788` (`band_tx_bits_update`, `0xFFF360BE`). Exact RF-board hardware mapping of `0x788` bits needs the schematic.
- Resolved: settling timer `0x36EE` is a **1 ms** up-counter in the TPU1 system tick (`M09_timers_tone_decoder_tx_request.md`), so the table `0xFFF8824C` values (`5, 100, 200, 300, 500, 2000, 2500`) are 5 ms to 2.5 s.

## Functions

- **`0xFFF031AC`** `adj_edit_kind` (`sub_FFF031AC`) — Returns the edit kind (byte 2 of the item table entry), which decides how the dial or CI-V changes the item. For the second control (argument 1) only kinds 0x0A and 0x0C, the two-value BPF and IFT items, are accepted; otherwise 0. [high]
- **`0xFFF031E8`** `adj_item_text` (`sub_FFF031E8`) — Returns the display text of the current item. For items with a number in the name it copies the text to 0x88FC and fills in target current (2-4), APC current (13-16), voltage (77, 78) or percent (80-84), with the letter O for zero. While the ALC or DRIVE routine runs, from its step 1 on, it returns "ALC START" or "DRIVE START". [high]
- **`0xFFF0345A`** `adj_busy` (`sub_FFF0345A`) — Returns 1 when an adjustment routine is running or its settling time is not over, so the dial and keys are ignored. [high]
- **`0xFFF0346F`** `adj_is_settling` (`sub_FFF0346F`) — Returns 1 only while the adjustment is waiting for the settling timer after loading an item. [high]
- **`0xFFF03484`** `adj_init` (`sub_FFF03484`) — Clears the adjustment state (page, item, running type, modifier keys) at power-up. [high]
- **`0xFFF034B5`** `adj_poll_keys` (`sub_FFF034B5`) — Main-loop poll of the raw controller keys: 0xB5B8 bits 6 and 7 become modifier flags 0x88F1 and 0x88F2, and 0xB5B8 bit 1 or 0xB5B6 bits 5-7 give key code 1-4 in 0x88F3. Requests a redraw on any change. [high]
- **`0xFFF0352E`** `adj_key_open_subpage` (`sub_FFF0352E`) — Key handler that opens the page belonging to the current group: runs FFF0354E directly, or schedules it with FFF1EC50 when FFF24568 says the display is not ready. Returns 0x0F. [high]
- **`0xFFF0354E`** `adj_open_subpage` (`sub_FFF0354E`) — Opens page `AAFB + 1`, or `+2`, `+5`, `+8` for group 1, 2, 3, through FFF03998; 0xAAFB is the number of the pressed softkey. Returns 0. [high]
- **`0xFFF03592`** `adj_key_group_rx` (`sub_FFF03592`) — Key handler for the receive items: calls or schedules FFF035B2 and returns 0x0F. [high]
- **`0xFFF035B2`** `adj_select_group_rx` (`sub_FFF035B2`) — Sets adjustment group 3 (items 85-108: IFT, receive gain, S-meter, BPF), asks for a redraw and returns 0. [high]
- **`0xFFF035C6`** `adj_key_group_tx` (`sub_FFF035C6`) — Key handler that selects the transmitter items by calling or queuing FFF035E6 and returns 0x0F. [high]
- **`0xFFF035E6`** `adj_select_group_tx` (`sub_FFF035E6`) — Sets group 1 (items 17-73: gain, power, ALC, drive, SWR), asks for a redraw and returns 0. [high]
- **`0xFFF035FA`** `adj_key_group_misc` (`sub_FFF035FA`) — Key handler for the third menu entry; runs FFF0361A now or through the scheduler and returns 0x0F. [high]
- **`0xFFF0361A`** `adj_select_group_misc` (`sub_FFF0361A`) — Sets group 2 (items 74-84: reference oscillator, VD-APC and power-down limits), asks for a redraw and returns 0. [high]
- **`0xFFF0362E`** `adj_key_step_item` (`sub_FFF0362E`) — Steps the item index with the byte at 0xAAFB as direction (0 back, other forward) and returns 0x0F, or 0x12 when that closed the page. [high]
- **`0xFFF03660`** `adj_item_next` (`sub_FFF03660`) — Calls the item stepper FFF039A5 with 1 (forward). Returns 1 when a page is open, 0x12 when not. [high]
- **`0xFFF03664`** `adj_item_prev` (`sub_FFF03664`) — Backward version, FFF039A5 with 0; it shares the tail at FFF0364A and the same return codes. [high]
- **`0xFFF03668`** `adj_key_back` (`sub_FFF03668`) — Back key: closes an open page and returns 0x12; with no page open it leaves the current group (group = 0, redraw, 0x12); returns 0 when already at the top. [high]
- **`0xFFF03691`** `adj_key_start` (`sub_FFF03691`) — Start/set key: runs its body `0xFFF036AE` directly or schedules it via FFF1EC50 while FFF24568 reports the display busy, returning 0. The body takes the item's routine type and replaces it with the manual version when modifier 0x88F1 is held (15→16, 5→6, 7→8, 18→19, 1A→1B, 1C→1D) or modifier 0x88F2 (only 15→16 and 18→19), then starts the routine, runs its first step and plays beep 0x0F if that step did not already finish the routine. [high]
- **`0xFFF03742`** `adj_key_restart_radio` (`sub_FFF03742`) — Key handler: plays beep 1, calls FFF1CF2E(2) (which stores 2 in 0xD5B8 so the main loop FFF28ED0 exits adjustment mode) and returns 0. [high]
- **`0xFFF03751`** `adj_remote_select_item` (`sub_FFF03751`) — CI-V entry (from FFF09C87): converts an item number to page and index with the table search FFF1B3FF and loads the item. Item 0 also clears the group. Returns 1 when the number is invalid or a routine is running. [high]
- **`0xFFF03794`** `adj_remote_start` (`sub_FFF03794`) — CI-V entry (from FFF09CB5) that starts the routine of the current item, waiting for the settling time first. Returns 1 when a routine is already running or the item has none. [high]
- **`0xFFF037BC`** `adj_remote_set_value` (`sub_FFF037BC`) — CI-V entry (from FFF09CC7) that writes a value to the current item; the first argument picks value 0 or 1 of two-value items. Refused while a routine runs. Range by edit kind: 1-20 for current targets, 0-0x8A for VD-APC, 0-255 for the rest; an ID-APC count is also converted back to the displayed current. Sets update bits in 0xD5AB and returns 0 on success, 1 on error. [high]
- **`0xFFF038F8`** `adj_value_ptr` (`sub_FFF038F8`) — Looks up the item number in table FFF7D080 and returns the address of its calibration byte. [high]
- **`0xFFF03915`** `adj_power_ref_ptr` (`sub_FFF03915`) — Looks up a POWER item in table FFF7D248 and returns the address of the 16-bit forward-power reading stored for that point (0xD47F..0xD4A5). [high]
- **`0xFFF03932`** `adj_swr_ref_ptr` (`sub_FFF03932`) — For the five 100 % power items (28, 36, 44, 60, 70) returns the address of the band's SWR reference word (0xD4DF, E7, EF, F7, FF); null for other items. [high]
- **`0xFFF03998`** `adj_open_page` (`sub_FFF03998`) — Stores the page number, resets the item index to 0 and loads the first item. [high]
- **`0xFFF039A5`** `adj_step_index` (`sub_FFF039A5`) — Moves the item index one up (argument non-zero) or down and loads the item. Going past the page's highest index (FFF88234), or below 0, closes the page instead. [high]
- **`0xFFF039D0`** `adj_close_page` (`sub_FFF039D0`) — Sets the page number to 0 and falls through into the item loader, returning to the top menu item. [high]
- **`0xFFF039D9`** `adj_load_item` (`sub_FFF039D9`) — Reloads the calibration block from EEPROM (discarding unsaved changes), computes item number and group from page and index, chooses the drive level for power items (100 % value times ratio / 255 for the AM ratio and power-down items), applies the item's first setup row and starts the settling timer. [high]
- **`0xFFF03CDF`** `adj_step_heading` (`sub_FFF03CDF`) — Routine for headings and manually set items (types 1, 3, 4, 6, 8, 12h, 19h, 1Bh, 1Dh, 1Fh): reports OK at once, which saves the block and moves to the next item. [high]
- **`0xFFF03CE4`** `adc_read_supply_voltage` (`sub_FFF03CE4`) — Returns the A/D result at 0x88040. The adjustment code stores it as the 13.8 V reference and FFF19352 uses it for the voltage display. [high]
- **`0xFFF03CEC`** `adc_read_drain_current` (`sub_FFF03CEC`) — Returns the A/D result at 0x88042, the PA current reading used for the ID bias items. [high]
- **`0xFFF03CF4`** `adj_step_supply` (`sub_FFF03CF4`) — "13.8 SET": the first step stores the supply reading in 0xD455, the second the idle current baseline in 0xD457, then finishes OK. [high]
- **`0xFFF03D18`** `adj_step_bias` (`sub_FFF03D18`) — Automatic bias setting for HFID1V, HFID2V, DIDV and VUID1V. Clears the bias, then adds one count every 20 ticks until current ≥ baseline + target×10230/3300; fails when the count is 255. [high]
- **`0xFFF03DED`** `adj_step_id_apc` (`sub_FFF03DED`) — Stores the ID-APC count computed for the band during setup (scratch 0x2C21) in the item's calibration byte, applies it through FFF197E9 and finishes OK. [high]
- **`0xFFF03E0F`** `adj_step_txgain_ref` (`sub_FFF03E0F`) — Transmit total gain: for item 18 (Total Gain HF2) also keeps the forward-power reading in 0xD469 as reference for HF1 and HF3. [high]
- **`0xFFF03E2D`** `adj_step_am_ratio` (`sub_FFF03E2D`) — AM ratio items: accepts the hand-set value without a check. [high]
- **`0xFFF03E32`** `adj_step_rx_gain` (`sub_FFF03E32`) — Receive total gain, done by the IF DSP: step 0 sets start request 0x88F8, step 1 polls busy flag 0x8D88 (up to 299 settle periods), step 2 stores the resulting gain 0x8D87 and sets 0x8D85, which makes the IF DSP code resend its parameters. NG on timeout or when 0x8D89 is set. [high]
- **`0xFFF03EDD`** `adj_step_power_min` (`sub_FFF03EDD`) — Stores the drive level of the Min power point and the forward-power reading measured with it. [high]
- **`0xFFF03F0E`** `adj_step_power_tuner` (`sub_FFF03F0E`) — Stores the drive level for tuning power after checking that it is higher than the Min level of the same band. [high]
- **`0xFFF03F52`** `adj_step_power_point` (`sub_FFF03F52`) — Handles the 10, 50 and 100 % points. The forward reading (reduced to 95 % for the 100 % point) and the drive level must both exceed those of the next lower point; then both are stored. The 100 % point also stores forward and reflected readings as the matched-load SWR reference. [high]
- **`0xFFF03FFD`** `adj_step_power_down` (`sub_FFF03FFD`) — POWER Down percentages: value was already set by dial or CI-V, so the step only confirms OK. [high]
- **`0xFFF04002`** `adj_step_alc` (`sub_FFF04002`) — ALC: takes three ALC readings in successive setups, requires them to rise, and stores first+0x5D, third, and second (the DRIVE threshold) in the slot of the band group from FFF873DF. [high]
- **`0xFFF04093`** `adj_step_drive` (`sub_FFF04093`) — DRIVE search. Runs a script of 3-byte steps per band; in "search" steps it raises 0x88FA until the ALC reading reaches the stored threshold and notes the level in a 4×3 scratch table. At the end the 12 bytes go to 0xD4D1, or the item fails if 255 was reached. [high]
- **`0xFFF041D6`** `adj_step_swr` (`sub_FFF041D6`) — SWR for a single band (70 MHz, VHF, UHF): reads forward and reflected power, requires the reflected value to be higher than the matched-load one, and stores both in words +4 and +6 of the band's 8-byte SWR record at 0xD4DF. [high]
- **`0xFFF0423A`** `adj_step_swr_hf50` (`sub_FFF0423A`) — SWR for the combined HF/50M item: one forward/reflected pair for HF and a second for 50 MHz, each checked against its matched-load reflected value, stored at 0xD4E3-0xD4E5 and 0xD4EB-0xD4ED. [high]
- **`0xFFF042AF`** `adj_step_reserved13` (`sub_FFF042AF`) — Routine slot for type 13h, which no item uses; ends with OK. [high]
- **`0xFFF042B4`** `adj_step_smeter` (`sub_FFF042B4`) — Stores an S-meter calibration point (S9 and S9+60: HF 0xD523/D525, VHF 0xD529/D52B, UHF 0xD52F/D531; WFM S0, S9, S9+60: 0xD533/D535/D537). The S0 point, which only WFM has, must read below 0x9B; S9 and S9+60 must be above the word before (for S9 of HF, VHF and UHF the stored lowest point 0xD521, D527, D52D). In WFM the level comes from A/D unit 3 instead of the IF DSP. [high]
- **`0xFFF04359`** `adj_bpf_value_ptr` (`sub_FFF04359`) — Returns the address of tuning value 0 or 1 for the current Tuned BPF item in the pair table at 0xD50E. [high]
- **`0xFFF0439E`** `adj_step_bpf_peak` (`sub_FFF0439E`) — Peak search for a tuned band-pass filter with two control voltages. Four alternating passes (±0x40, then ±0x10), one count every 10 ticks, taking the middle of the plateau with the highest S-meter level; OK if the level beats the stored point for VHF or UHF. [high]
- **`0xFFF044FE`** `adj_step_bpf_manual` (`sub_FFF044FE`) — Accepts manually tuned BPF values, used when the start key is pressed with a modifier. [high]
- **`0xFFF04503`** `adj_step_ift_peak` (`sub_FFF04503`) — RX IFT alignment, the same plateau search on the two values 0xD53F and 0xD540 with a full 0-255 sweep in the first two passes; the level must exceed 0xD527. [high]
- **`0xFFF04637`** `adj_step_txgain_match` (`sub_FFF04637`) — Total Gain HF1 and HF3: starts the gain byte at 0 and raises it every 10 ticks until forward power reaches 0.995 (HF1) or 1.007 (HF3) times the HF2 reference at 0xD469; NG at 255. [high]
- **`0xFFF046B2`** `adj_step_trap_null` (`sub_FFF046B2`) — RX IF Trap VHF: sweeps the trap voltage 0xD520 from 0 to 255, one count per 100 ticks, and stores the middle of the range where the signal level was lowest. [high]
- **`0xFFF0474E`** `adj_step_id_apc_check` (`sub_FFF0474E`) — ID-APC CHECK: takes two forward-power readings in consecutive setups and passes only if the second is lower, which shows that the current limiter acts. [high]
- **`0xFFF04789`** `adj_run_step` (`sub_FFF04789`) — Main-loop hook. Clears the settling flag when timer 0x36EE has reached 0x2C1A; if a routine is running and nothing is settling, jumps through table FFF7CFA8 to the routine of that type with the current step number. [high]
- **`0xFFF047C3`** `adj_start` (`sub_FFF047C3`) — Starts a routine: stores its type, step 0 and no result. The second argument goes into the settling flag; the CI-V path passes 1 so the first step waits, the key path passes 0 and runs it at once. [high]
- **`0xFFF047D4`** `adj_next_step` (`sub_FFF047D4`) — Increments the step number and applies the next setup row, which also restarts settling. [high]
- **`0xFFF047E9`** `adj_rearm_settle` (`sub_FFF047E9`) — Zeroes timer 0x36EE and sets the settling flag so that the same step runs again after the time in 0x2C1A. [high]
- **`0xFFF047FC`** `adj_finish` (`sub_FFF047FC`) — Ends the running routine with result 1 (OK) or 2 (NG). OK: calls FFF356FF, saves the changed calibration bytes, steps to the next item and plays beep 0x11. NG: reloads the item from EEPROM and plays beep 0x10. [high]
- **`0xFFF04812`** `adj_apc_scale` (`sub_FFF04812`) — Returns the D/A count for an ID-APC current setting x: (x*99/10)*255/330, limited to a byte. [high]
- **`0xFFF04829`** `adj_apply_setup_row` (`sub_FFF04829`) — Applies one 5-byte setup row: test frequency and mode into the working VFO, drive level, preset 0x88FA, bias enable, several switch bits and the settling time. For items 13-16 it also preloads the APC current (22 for HF and 70M, 18 for VHF and UHF). [high]
- **`0xFFF04A01`** `adj_get_drive` (`sub_FFF04A01`) — Returns the test drive level at 0x88FA to the transmit level code (FFF193E0). [high]
- **`0xFFF04A0A`** `adj_set_drive` (`sub_FFF04A0A`) — Stores the drive level 0x88FA; called at power-up. [high]
- **`0xFFF04A13`** `adj_get_driver_bias` (`sub_FFF04A13`) — Returns the driver bias 0x88FB, which FFF1892A sends to D/A channel 3 in adjustment mode. [high]
- **`0xFFF04A1C`** `adj_set_driver_bias` (`sub_FFF04A1C`) — Stores the driver bias in 0x88FB when DIDV is changed by dial, CI-V or the automatic routine. [high]
- **`0xFFF04A25`** `calib_load` (`sub_FFF04A25`) — Reads the 248-byte calibration block from EEPROM address 0x1FC00 into RAM 0xD455, then overwrites the third byte of each of the four DRIVE rows (0xD4D3 onward) with ROM defaults from FFF97074 and clears 0xD4B2/0xD4B3; returns the EEPROM error flag (false on success). [high]
- **`0xFFF04A69`** `calib_save` (`sub_FFF04A69`) — Writes the calibration block to EEPROM: the whole block for a non-zero argument, otherwise it reads back 32 bytes at a time and writes only the differing span found by FFF1AC14; returns the last EEPROM write error flag (false on success or when the final chunk was unchanged). [high]
- **`0xFFF04AF0`** `calib_load_defaults` (`sub_FFF04AF0`) — Copies the 248-byte default calibration from ROM FFF96FF6 to RAM 0xD455, used when the EEPROM contents are invalid. [high]
- **`0xFFF04B02`** `adj_is_rx_level_item` (`sub_FFF04B02`) — Returns 1 while an S-meter item (88, 89, 98, 99, 104-108) or Tuned BPF item (90-95, 100-102) is selected, so that the IF DSP parameter code FFF1268F can treat it specially. [high]
- **`0xFFF04B23`** `adj_stub_zero` (`sub_FFF04B23`) — Returns 0; unused option hook without callers. [high]
- **`0xFFF04B26`** `adj_apc_current_ptr` (`sub_FFF04B26`) — Returns the address 0x2C20 of the ID-APC current being edited, for the dial handler. [high]
- **`0xFFF04B2D`** `adj_apc_recompute` (`sub_FFF04B2D`) — Recomputes the APC D/A count 0x2C21 from the current in 0x2C20 after the dial changed it. [high]
- **`0xFFF04B41`** `adj_get_apc_count` (`sub_FFF04B41`) — Returns the computed APC count at 0x2C21 for the screen code FFF2842B. [high]
