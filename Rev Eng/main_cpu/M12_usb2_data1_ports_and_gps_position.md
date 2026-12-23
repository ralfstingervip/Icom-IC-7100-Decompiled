# USB2 and DATA1 serial ports, own position, distance and GPS alarm

The IC-7100 has two serial ports for user data: the second virtual COM port of the USB connector (USB2) and the DATA1 jack. Each can carry DV data, GPS data or decoded RTTY text. This part drives both SCI channels, connects them to the right buffers, and does the XON/XOFF flow control for DV data.

The second half deals with positions: it chooses between GPS and the manually entered position, calculates distance and bearing to received stations, GPS memories and repeaters in a background task, watches the GPS alarm, and begins the GPS memory pages, which continue in the next part (from 0xFFF552EC).

## How it works

### Port functions

| Setting | USB2 (SCI6, 0x88270) | DATA1 (SCI5, 0x88268) |
|---|---|---|
| Function | 0xC320: 0 off, 1 RTTY, 2 DV Data | 0xC321: the same, 3 GPS |
| Speed, DV Data and GPS Out | 0xC323: 4800 or 9600 | same |
| Speed, RTTY | 0xC324: index 0-5 = 300 to 38400 | same |
| Speed, GPS receiver | - | 0xC34B: 4800 or 9600 |

With GPS Out on (0xC322) and DATA1 on GPS, USB2 transmits the received sentences. A change of the GPS Out speed sets 0xDD2B, which blocks this output until SCI6 has been set to the new speed (`sci6_configure` clears it). If USB2 is set to DV Data at the same time, DV data output stops (`gps_out_active`).

The settings page takes care that DV Data is on one port only: the chunk at 0xFFF4FEE1 switches the other port off and remembers this in 0xE92C, so that it can be put back while the page is still open.

```mermaid
flowchart LR
 H[host or GPS] --> I[RX interrupt] --> D1["0xDC0 ring 200 (DV data)"]
 I --> D2["0xE94 ring 70 (GPS)"]
 D1 --> F[dv_data_from_host] --> T["0xE708 ring 200"] --> S[slow data to DV DSP]
 D2 --> N["0xE7D2 ring 200"] --> P[NMEA parser]
 R["0x3B2A ring 768, received DV data"] --> X["0xE97C TX buffer"] --> O[TX interrupt]
 G["0x3FD8 ring 738, GPS out"] --> X
 Y["0xEDC RTTY character"] --> O
```

### Flow control

DV data leaves the radio slowly, so the host is held with XOFF (0x13) when 133 or fewer bytes are free in ring 0xE708, and released with XON (0x11) at 150 free bytes. The character is sent at once when the port is idle, otherwise the transmit interrupt puts it before the next byte. XON is also sent when a port gets or loses the DV Data function.

### End of transmission

The transmit buffer has no length. Normal text ends with a 0 byte. A second mode (0xFD) ends after a byte 0xFD, but nothing in this part selects it: 0xE88 and 0xEE8 are only ever set to 0.

### Distance calculation

Task 2 sleeps until `position_calc_triggers` wakes it. Three result slots of 8 bytes {distance u32, direction code} are kept from 0xF88:

| Slot | Request 0xF7C | From own position to |
|---|---|---|
| 0 | b7 | last received station |
| 1 | b6 | GPS memory chosen for the alarm |
| 2 | b2 | target set by a page (0xFA3 states below) |

b5 asks for the group alarm check, b4 marks it as running, b3 means "alarm was changed, throw the running result away", b1 "own position changed".

Target states 0xFA3: 0 none, 1 set, 2 task started, 3 calculating, 4 result valid. While a new result is calculated the old one stays on the display.

Formula (`great_circle_distance`, double precision, arc minutes in):

- cos d = sin(lat1) sin(lat2) + cos(lat1) cos(lat2) cos(dlon), distance = R * d
- bearing = atan( cos(lat2) sin(dlon) / (cos(lat1) sin(lat2) - sin(lat1) cos(lat2) cos(dlon)) ), quadrant corrected

| Unit | R below 22.5 degrees | R above 67.5 degrees | R between |
|---|---|---|---|
| km (default) | 6378.14 | 6356.76 | 6367.45 |
| statute miles (2) | 3963.20 | 3949.91 | 3956.56 |
| nautical miles (1) | 3443.92 | 3432.37 | 3438.15 |

### GPS alarm

The selection at 0xD189 is 0 none, 1 received station, 2 GPS memory group(s), 3 one GPS memory.

| Case | On | Off |
|---|---|---|
| station or memory, Limited (0xC352 = 0) | 500 m or less, beep 0x15 | above 600 m |
| Extended (1) | 1000 m or less, beep 0x15 | above 1100 m |
| Both (2) | 1000 m beep 0x16, 500 m beep 0x15 | above 1100 m |
| group | inside the square area 0xC350 around any memory | 30 s after the last hit |

## Key data

Port descriptor, 32 bytes, SCI6 at 0xEEC (copy 0xF2C), SCI5 at 0xF0C (copy 0xF4C):

| Offset | Meaning | DV Data | GPS | RTTY |
|---|---|---|---|---|
| +0x00 | receive buffer | 0xDC0 | 0xE94 | dummy 0xF70 / 0xF78 |
| +0x04 | pointer to the write index | 0xDBC | 0xE90 | 0xF6C / 0xF74 |
| +0x08 | size | 200 | 70 | 2 |
| +0x0C | receive type | 1 | 2 | 0 |
| +0x10 | transmit buffer | 0xE97C | - | 0xEDC |
| +0x14 | pointer to the transmit index | 0xDB8 | - | 0xEE0 / 0xEE4 |
| +0x18 | end mode, 0 or 0xFD | 0xE88 | - | 0xEE8 |
| +0x19 | transmit type | 1 | 0 | 2 |
| +0x1C | speed index | | | |

| Address | Meaning | Evidence |
|---|---|---|
| 0xE90F-0xE912, 0xE913-0xE916 | values in use on USB2 and DATA1: speed setting, function, types | 0xFFF4FF8F |
| 0xE90E | b7 XON sent, b6 XOFF sent | 0xFFF503AE |
| 0xE91A, 0xE92A, 0xE92F, 0xE97B | frame assembly for host data | 0xFFF5044E |
| 0xEB5E-0xEB61 | pending XON, XOFF for SCI6 and SCI5 | 0xFFF52DB6 |
| 0xD17B, 0xD17F, 0xD183 | manual latitude, longitude, altitude | 0xFFF54E45 |
| 0xD187, 0xD188 | GPS memory group and index used last | 0xFFF54FF6 |
| 0xD189-0xD18B | alarm selection: kind, group, index | 0xFFF56523 |
| 0xF80, 0xF84, 0xF86 | result scratch: distance, metres (u16), direction | 0xFFF54641 |
| 0xFA0, 0xFA2 | alarm distance in metres; group alarm hit | 0xFFF549D4 |
| 0xF1E6, 0xF1E7, 0xF1E8 | alarm state, group alarm sounded, group check wanted | 0xFFF549D4 |
| 0xF1EB (31 bytes) | GPS memory edit record: latitude 4, longitude 4, date 3, time 3, name 16, group 1; copy 0xF282, group name 0xF20A | 0xFFF55150 |
| 0xF21A-0xF21C, 0xF21E, 0xF27C | list purpose, group, index, count, rows | 0xFFF54F9A |
| 0xFFF87678 | page loaders for GPS memory page classes 1-6 | 0xFFF55069 |

Interrupt vectors (table 0xFFF00000 + 4 * vector): 234-236 SCI5 error, receive, transmit; 238-240 SCI6 error, receive, transmit.

## Interfaces

- In: main loop (0xFFF28C7C), settings callbacks, reset and start-up code 0xFFF1B9B1 / 0xFFF1C774, task 2 at 0xFFF42FFB.
- RTTY decoder text: `rtty_log_char` (0xFFF0E6DE) writes one character to 0xEDC and calls `port_tx_control(2, 1)`, so decoded text goes out of the port with the RTTY function. (`M02_bands_rtty_and_main_dial.md` describes this call as an SD log event; it starts the serial port.)
- GPS: receive bytes go to the NMEA parser of `M11_gps_clock_and_dprs.md`; `gps_out_put` (0xFFF4B029) fills the output ring.
- Distance results are shown on the GPS pages, the repeater detail page and the position window.

## Open questions

- The DATA1 function change code at 0xFFF4FEE1 is entered only from two settings callbacks (0xFFF3CB61, 0xFFF3CB67); it is not a function of its own in IDA.

*(Resolved: on the Renesas RX610, port C bit 6 (`PC6`, whose input buffer `0x8C06C` b6 is enabled in `sci5_init`) is the fixed `RxD5` receive pin for SCI5 (`PC6/A22/RxD5/CS6#-D`). The 1-byte direction code in the distance result slots, produced by `0xFFF5B1A0`, is a 16-point compass rose index `0..15` (`0=N, 1=NNE, ..., 4=E, ..., 8=S, ..., 12=W, ..., 15=NNW`, `round(bearing / 22.5) % 16`), with `0xFF` for bearing `< 0.0` / unknown.)*

## Functions

- **`0xFFF4FEBC`** `usb2_mirrors_gps_out` (`sub_FFF4FEBC`) — Returns 1 for the setting combination USB2 Function off (0xC320 = 0), DATA1 Function GPS (0xC321 = 3) and GPS Out "DATA1→USB2" (0xC322 = 1). [high]
- **`0xFFF4FED7`** `port_conflict_marks_clear` (`sub_FFF4FED7`) — Clears 0xE92C, the memory of a DV Data assignment that was taken away from the other port while the user changes the port settings. The code that sets these marks is the tail chunk at 0xFFF4FEE1. [high]
- **`0xFFF4FF40`** `port_with_function` (`sub_FFF4FF40`) — Returns which port has function `r1`: 0 none, 1 USB2, 2 DATA1, 3 both. [high]
- **`0xFFF4FF5A`** `port_baud_setting` (`sub_FFF4FF5A`) — Returns the speed setting that applies to port `r1` (1 USB2, else DATA1): RTTY decode baud 0xC324, GPS receiver baud 0xC34B or DV Data/GPS Out baud 0xC323. [high]
- **`0xFFF4FF8F`** `port_apply_settings` (`sub_FFF4FF8F`) — Programs one port from its function setting. DV Data: receive type 1, transmit type 1; RTTY: transmit type 2 only; GPS: receive type 2 only; none: both off, or transmit type 1 if `r2` asks for GPS output. Baud index 2 = 4800, 3 = 9600 (RTTY uses its setting 0-5 directly). Calls `sub_FFF52C3D` (USB2, SCI6) or `sub_FFF52CFE` (DATA1, SCI5) and keeps the used values in 0xE90F-0xE912 or 0xE913-0xE916. [high]
- **`0xFFF50063`** `port_settings_follow` (`sub_FFF50063`) — Compares functions, speeds and the GPS-out state (0xE917) with the values in use. When something changed it waits until the transmitter of the affected SCI is empty (TDRE and TEND). A port that loses DV Data first gets XON and one more pass (steps 0xE918/0xE919) so that the host is not left blocked; when a port takes DV Data over from the other port, the transmission there is stopped first (`sub_FFF52B27`). A port that is on DV Data after the change gets XON. The buffers of the new function are cleared. [high]
- **`0xFFF50296`** `port_buffers_reset` (`sub_FFF50296`) — Clears the buffers that belong to the function in use on port `r1`: DV data and frame assembly, GPS receive or RTTY output. [high]
- **`0xFFF502BD`** `gps_out_buffers_reset` (`sub_FFF502BD`) — Clears the port transmit index 0xDB8 and the GPS output ring indices 0x42BA-0x42C0. [high]
- **`0xFFF502C1`** `gps_rx_buffer_reset` (`sub_FFF502C1`) — Clears the GPS receive write and read indices 0xE90 and 0xE8C. [high]
- **`0xFFF502D9`** `dv_data_buffers_reset` (`sub_FFF502D9`) — Clears the DV data receive indices 0xDBC and 0xE92D/0xE92E, the transmit index 0xDB8 and the end marker 0xE88. [high]
- **`0xFFF50306`** `rtty_out_buffer_reset` (`sub_FFF50306`) — Clears the RTTY decode output indices 0xEE0, 0xEE4 and the end marker 0xEE8. [high]
- **`0xFFF50320`** `data_ports_init` (`sub_FFF50320`) — Power-on set-up of both ports: clears all buffers, initialises SCI6 and SCI5, applies the settings and sends XON on the port that carries DV Data. [high]
- **`0xFFF5038E`** `dv_tx_ring_free` (`sub_FFF5038E`) — Returns the free space of the 200-byte DV transmit data ring 0xE708 from its indices 0xE7D0/0xE7D1. [high]
- **`0xFFF503AE`** `port_flow_control` (`sub_FFF503AE`) — Sends XON (`r2` = 1) or XOFF (0) on port `r1` (1 USB2, 2 DATA1) and notes the last one in 0xE90E: b7 XON sent, b6 XOFF sent. [high]
- **`0xFFF50431`** `dv_data_framer_reset` (`sub_FFF50431`) — Clears the frame assembly counters 0xE92A/0xE92B and the flow control memory 0xE90E b7-b6. [high]
- **`0xFFF5044E`** `dv_data_from_host` (`sub_FFF5044E`) — Moves bytes from the serial receive ring 0xDC0 (200 bytes) to the DV transmit ring 0xE708. Bytes are passed on at once, but from 0xFE on up to five bytes are held together until 0xFD arrives, so a short CI-V style frame is not split. [high]
- **`0xFFF504F8`** `data_ports_service` (`sub_FFF504F8`) — Main-loop service: follows setting changes, takes host data, sends received DV data and, in its tail at 0xFFF503E4, does the flow control: XOFF when 133 or fewer bytes are free in the DV transmit ring, XON again from 150 free bytes. [high]
- **`0xFFF50505`** `port_tx_start` (`sub_FFF50505`) — Copies `r2` bytes to the common port transmit buffer 0xE97C, adds a zero as end marker and starts the port whose transmit type is 1. [high]
- **`0xFFF50546`** `port_tx_buffer_ptr` (`sub_FFF50546`) — Returns the address of the transmit buffer, 0xE97C. [high]
- **`0xFFF5285B`** `sci6_init` (`sub_FFF5285B`) — Initialises SCI6 (0x88270, USB2 virtual COM port) as an asynchronous receiver: baud index 3, error flags cleared, receiver input P01 enabled, TE and RE on, interrupt priority 3. The descriptor 0xEEC starts with a 2-byte dummy receive buffer and no transmit source. [high]
- **`0xFFF52934`** `sci6_tx_control` (`sub_FFF52934`) — `r1` = 1 with a transmit source: index 1, transmit interrupt (vector 240) on, first byte of the buffer to TDR. `r1` = 0: index 0, interrupt off. [high]
- **`0xFFF52999`** `sci5_init` (`sub_FFF52999`) — Initialises SCI5 (0x88268, DATA1 jack) in the same way with descriptor 0xF0C, input buffer port C bit 6, and enables the receive and error interrupts (vectors 235 and 234). [high]
- **`0xFFF52AC2`** `sci5_tx_control` (`sub_FFF52AC2`) — Starts or stops transmission on SCI5, transmit interrupt vector 236. [high]
- **`0xFFF52B27`** `port_tx_control` (`sub_FFF52B27`) — Starts (`r2` = 1) or stops transmission on every port whose transmit type equals `r1` (1 data/GPS, 2 RTTY text). [high]
- **`0xFFF52B4F`** `port_descriptor_build` (`sub_FFF52B4F`) — Fills the 32-byte port descriptor `r1` from receive type, transmit type and baud index; which buffers belong to which type is listed under Key data. [high]
- **`0xFFF52C3D`** `sci6_configure` (`sub_FFF52C3D`) — Applies a new descriptor to SCI6; if the baud index changed, stops the port, programs the new rate and clears the error flags and 0xDD2B. [high]
- **`0xFFF52CFE`** `sci5_configure` (`sub_FFF52CFE`) — Applies a new descriptor to SCI5, with the same handling of a changed baud rate. [high]
- **`0xFFF52DB6`** `sci6_send_xon_xoff` (`sub_FFF52DB6`) — Sends XON 0x11 (`r1` = 1) or XOFF 0x13 (0) on SCI6: at once if the port is idle, else as pending flag 0xEB5E / 0xEB5F for the transmit interrupt. [high]
- **`0xFFF52E06`** `sci5_send_xon_xoff` (`sub_FFF52E06`) — The same for SCI5 with pending flags 0xEB60 / 0xEB61. [high]
- **`0xFFF52E6D`** `sci6_tx_busy` (`sub_FFF52E6D`) — Returns 1 if SCI6 has a transmit source and its index is not 0; common code at 0xFFF52E56. [high]
- **`0xFFF52E75`** `sci5_tx_busy` (`sub_FFF52E75`) — Returns 1 if SCI5 is transmitting (descriptor 0xF0C). [high]
- **`0xFFF52F1B`** `port_tx_isr` (`sub_FFF52F1B`) — Common transmit interrupt: a pending XON or XOFF goes first, then the next buffer byte. The end is a 0 byte (mode 0) or the byte after 0xFD (mode 0xFD); then the transmit interrupt is switched off and the index set to 0. [high]
- **`0xFFF52FAB`** `sci6_rx_error_isr` (`isr_vec_238`) — SCI6 receive error interrupt: reads the data register and clears ORER, FER and PER with interrupts disabled (code at 0xFFF52E7D). [high]
- **`0xFFF52FB3`** `sci6_rx_isr` (`isr_vec_239`) — SCI6 receive interrupt: stores the byte at the write index of the descriptor's receive ring and wraps it (code at 0xFFF52EFF). [high]
- **`0xFFF52FC9`** `sci6_tx_isr` (`isr_vec_240`) — SCI6 transmit interrupt: calls `port_tx_isr` with descriptor 0xEEC. [high]
- **`0xFFF52FEF`** `sci5_rx_error_isr` (`isr_vec_234`) — SCI5 receive error interrupt, shares the code at 0xFFF52E7D. [high]
- **`0xFFF52FF7`** `sci5_rx_isr` (`isr_vec_235`) — SCI5 receive interrupt, shares the ring code at 0xFFF52EFF with descriptor 0xF0C. [high]
- **`0xFFF5300D`** `sci5_tx_isr` (`isr_vec_236`) — SCI5 transmit interrupt: calls `port_tx_isr` with descriptor 0xF0C. [high]
- **`0xFFF54111`** `great_circle_distance` (`sub_FFF54111`) — Distance and bearing between two positions in double precision. Inputs `r2` other and `r3` own position {latitude, longitude} in arc minutes; the bearing is the one from `r3` to `r2`. `r4` unit: 1 nautical miles, 2 statute miles, else km. Uses the spherical cosine formula with an earth radius picked by the latitude in `r3` (below 22.5 degrees equatorial, above 67.5 degrees polar, else the mean value) and an atan bearing with quadrant correction. The test "359.95 degrees and more become 0" is only reached for bearings of 0-90 degrees that need no correction, so it never takes effect. Equal positions give distance 0 and bearing -1. [high]
- **`0xFFF544D3`** `position_source_changed` (`sub_FFF544D3`) — Called when GPS Select changes: marks the own position as changed, rebuilds the D-PRS data for a manual position, requests the GPS TX set-up again (0xE6E6) and re-initialises the GPS display state. [high]
- **`0xFFF544F5`** `gps_data_reset_defaults` (`sub_FFF544F5`) — Reset step: with `r1` = 0 clears GPS memories and the manual position; in every case sets the alarm selection to "none" (`sub_FFF56582(FF,FF)`). [high]
- **`0xFFF5450A`** `gps_memory_table_init` (`sub_FFF5450A`) — Reset step: tail-call/forward to `sub_FFF55CF4` of the GPS memory module. [high]
- **`0xFFF5450E`** `manual_position_clear` (`sub_FFF5450E`) — Sets the manual position to 0 N, 0 E without altitude (0x7FFFFFFF) through `sub_FFF2C70E`. [high]
- **`0xFFF54525`** `gps_position_session_init` (`sub_FFF54525`) — Start-up of position handling: source set-up, alarm cleared, "position changed" set only for a manual position. [high]
- **`0xFFF54541`** `distance_calc_init` (`sub_FFF54541`) — Sets all distance results to unknown (0xFFFFFFFF, direction 0xFF), clears the requests in 0xF7C and hands the group alarm area 0xC350 to `sub_FFF5B197`. [high]
- **`0xFFF545C5`** `distance_calc_task` (`sub_FFF545C5`) — Body of task 2, woken by `position_calc_triggers`. Takes the request bits of 0xF7C with interrupts masked and runs the matching calculations: b7 received station, b6 alarm memory, b5 group alarm, b2 target; repeats while a result was cancelled during the run (b3). [high]
- **`0xFFF54641`** `calc_rx_station` (`sub_FFF54641`) — Slot 0: distance and direction from the own position to the last received station (0xBAA, 0xBB3) to 0xF88/0xF8C. If the alarm is set to the received station, also the distance in metres to 0xFA0. Returns 1 to repeat after a cancellation. [high]
- **`0xFFF54755`** `calc_alarm_memory` (`sub_FFF54755`) — Slot 1: the same to the GPS memory chosen for the alarm (kind 3), results 0xF90/0xF94 and metres 0xFA0; unknown when no memory is chosen. [high]
- **`0xFFF5484A`** `calc_target` (`sub_FFF5484A`) — Slot 2: distance to the target position 0xFA4/0xFA8 while 0xFA3 = 2 → 3 (running); the result goes to 0xF98/0xF9C and 0xFA3 becomes 4, unless the target was replaced meanwhile. [high]
- **`0xFFF548F6`** `distance_target_set` (`sub_FFF548F6`) — Stores a target latitude and longitude (4 bytes each) and requests a calculation, 0xFA3 = 1. Used by the position window, GPS pages and the repeater detail page. [high]
- **`0xFFF54920`** `distance_target_cancel` (`sub_FFF54920`) — Sets 0xFA3 = 0, no target. [high]
- **`0xFFF54932`** `distance_target_result` (`sub_FFF54932`) — Returns distance and direction of the target; while a new calculation runs it returns the previous result kept at 0xFAC, and 0 with unknown values if there is no target. [high]
- **`0xFFF5498B`** `distance_target_old_clear` (`sub_FFF5498B`) — Sets the kept previous result 0xFAC/0xFB0 to unknown. [high]
- **`0xFFF54998`** `calc_group_alarm` (`sub_FFF54998`) — Checks the own position against all GPS memories of the alarm group (`sub_FFF5B00E`, alarm area from the setting) and stores "inside" in 0xFA2. [high]
- **`0xFFF549D4`** `gps_alarm_service` (`sub_FFF549D4`) — Main-loop evaluation of the GPS alarm; sets the indicator 0xF1E6 (0 off, 1 near, 2 very near), beeps and shows overlay 5 notice 0x0C. Single target: limits 500 m and 1000 m, released at 600 m and 1100 m, chosen by Alarm Area (RX/Memory) 0xC352 (0 limited, 1 extended, 2 both). Group: alarm on the first hit, held until 30 s without a hit. [high]
- **`0xFFF54BD1`** `position_calc_triggers` (`sub_FFF54BD1`) — Main-loop trigger: when the own position or the received station changed or a target was set, sets the matching request bits in 0xF7C and wakes task 2. Without an own position it clears alarm, target and results. [high]
- **`0xFFF54CBF`** `distance_target_follow` (`sub_FFF54CBF`) — Writes 0xF1EA: 1 = recalculate the target distance each time the own position changes. [high]
- **`0xFFF54CC8`** `distance_state_redraw` (`sub_FFF54CC8`) — Requests a redraw whenever the target state 0xFA3 changed. [high]
- **`0xFFF54CE6`** `own_position_changed_take` (`sub_FFF54CE6`) — Reads and clears the "own position changed" marks: 0xF7C b1 and, for GPS, also the new-fix flag 0xB10. [high]
- **`0xFFF54D1B`** `own_position_changed_set` (`sub_FFF54D1B`) — Sets 0xF7C b1 with interrupts masked. [high]
- **`0xFFF54D2B`** `alarm_group_changed` (`sub_FFF54D2B`) — Called when a GPS memory of group `r1` was changed: if the group alarm covers it (or `r1` = 0xFF) forces a new check and ends the 30 s hold. [high]
- **`0xFFF54D60`** `gps_alarm_state` (`sub_FFF54D60`) — Returns 0xF1E6 for the alarm icon. [high]
- **`0xFFF54D69`** `gps_alarm_clear` (`sub_FFF54D69`) — Resets the alarm state variables and redraws if the icon was on. [high]
- **`0xFFF54D93`** `alarm_distance_invalidate` (`sub_FFF54D93`) — Sets the alarm distance 0xFA0 to unknown and 0xF7C b3, so a running calculation is discarded and repeated. [high]
- **`0xFFF54DAC`** `distance_result` (`sub_FFF54DAC`) — Returns the distance of result slot `r1` (0-2) at 0xF88 + 8*n. [high]
- **`0xFFF54DBB`** `direction_result` (`sub_FFF54DBB`) — Returns the direction code of result slot `r1` at 0xF8C + 8*n. [high]
- **`0xFFF54DC9`** `own_position_available` (`sub_FFF54DC9`) — Returns 0 with GPS Select off, 1 for manual, else whether the GPS receiver has a valid fix (`sub_FFF48918`). [high]
- **`0xFFF54DE3`** `own_latitude_text` (`sub_FFF54DE3`) — Own latitude in digit form for calculations: GPS (0xFFF4869A) or manual if `r2` is set. [high]
- **`0xFFF54DEE`** `own_longitude_text` (`sub_FFF54DEE`) — Own longitude in digit form: GPS (0xFFF486A5) or manual. [high]
- **`0xFFF54DF9`** `own_latitude_packed` (`sub_FFF54DF9`) — Own latitude in the 4-byte stored form: converted from the GPS text 0xB34 or copied from 0xD17B. [high]
- **`0xFFF54E12`** `own_longitude_packed` (`sub_FFF54E12`) — Own longitude in the 4-byte stored form: from GPS text 0xB3D or 0xD17F. [high]
- **`0xFFF54E2B`** `own_altitude` (`sub_FFF54E2B`) — Returns the own altitude from GPS (`sub_FFF4875B`) or the manual entry. [high]
- **`0xFFF54E36`** `position_is_manual` (`sub_FFF54E36`) — Returns 1 if GPS Select 0xC34A is 2 (manual); asked by 21 functions. [high]
- **`0xFFF54E45`** `manual_latitude_text` (`sub_FFF54E45`) — Converts the manual latitude 0xD17B to digits. [high]
- **`0xFFF54E4F`** `manual_longitude_text` (`sub_FFF54E4F`) — Converts the manual longitude 0xD17F to digits. [high]
- **`0xFFF54E59`** `manual_altitude` (`sub_FFF54E59`) — Returns the manual altitude 0xD183 (0x7FFFFFFF = none). [high]
- **`0xFFF54E64`** `gps_rx_to_nmea` (`sub_FFF54E64`) — Moves bytes received on the GPS port from the 70-byte interrupt ring 0xE94 to the parser ring 0xE7D2. [high]
- **`0xFFF54EA6`** `gps_out_to_port` (`sub_FFF54EA6`) — With GPS Out on and the port idle, copies up to 75 bytes from the 738-byte ring 0x3FD8 (write 0x42BA, read 0x42BC) to the transmit buffer and starts the port. [high]
- **`0xFFF54F27`** `gps_port_service` (`sub_FFF54F27`) — Main-loop service of the port with the GPS function: receive, then output. Does nothing without such a port or in service mode. [high]
- **`0xFFF54F43`** `gps_out_active` (`sub_FFF54F43`) — Returns 1 if GPS Out 0xC322 is on, DATA1 is in use as GPS port and USB2 is off or on DV Data (values in use, 0xE910/0xE914). While true the USB2 port carries GPS sentences instead of DV data. [high]
- **`0xFFF54F6F`** `gps_memory_load_defaults` (`sub_FFF54F6F`) — Deletes all GPS memories (`sub_FFF5B712`) and blanks the names of groups 1-26. [high]
- **`0xFFF54F8D`** `gps_memory_flags_clear` (`sub_FFF54F8D`) — Clears the "stored, waiting" flags 0xF281 b7-b6. [high]
- **`0xFFF54F9A`** `gps_memory_groups_open` (`sub_FFF54F9A`) — Opens the GPS memory group list for purpose `r1` (0xF21A): 1 choose the group alarm, 2 choose the memory alarm, 4 return to the last used memory. Start group 0xF21B from the alarm selection 0xD18A or from 0xD187. [high]
- **`0xFFF54FF6`** `gps_memory_list_open` (`sub_FFF54FF6`) — Opens the memory list of the current group: count 0xF21E, cursor 0xF21C from the last used memory or the alarm memory if it is in this group. [high]
- **`0xFFF55051`** `gps_memory_pending_cancel` (`sub_FFF55051`) — When leaving a GPS memory page (class not 0) clears flags 0xF281 b7-b6 and redraws. [high]
- **`0xFFF55069`** `gps_memory_page_load` (`sub_FFF55069`) — Calls the page loader for the present GPS memory page class 1-6 through table 0xFFF87678 (0xFFF55A86, 0xFFF55B61, 0xFFF55BEF, 0xFFF55BF2, 0xFFF55BF3, 0xFFF55A86). [high]
- **`0xFFF55093`** `gps_memory_group_page_current` (`sub_FFF55093`) — Fills the group rows 0xF27C with the page that contains the current group and loads it. [high]
- **`0xFFF5509B`** `gps_memory_group_page` (`sub_FFF5509B`) — Fills and loads the group page that starts with group row `r1`. [high]
- **`0xFFF550AD`** `gps_memory_page` (`sub_FFF550AD`) — Fills and loads the memory page that contains index `r1`. [high]
- **`0xFFF550BC`** `gps_memory_new` (`sub_FFF550BC`) — Item Add: tests for space (`r1` = 0) or prepares an empty record 0xF1EB with the current group, date and time and the comparison copy 0xF282. Full memory: window 3, returns 1. [high]
- **`0xFFF55150`** `gps_memory_new_from_position` (`sub_FFF55150`) — "Add to GPS memory" for a received or own position: fills the edit record with coordinates (text or packed form), date, time and name, group 0, and opens the editor, screen 0x7D, with purpose 5. [high]
- **`0xFFF5521C`** `gps_memory_edit` (`sub_FFF5521C`) — Item Edit: loads the current memory (unless the detail page has it already), makes the comparison copy and opens screen 0x7D. [high]
- **`0xFFF55246`** `gps_memory_add_store` (`sub_FFF55246`) — Stores the edit record as a new memory behind the cursor (`sub_FFF55DAF`, insert = 1), then moves group and cursor to it; for purpose 5 leaves the editor at once, otherwise sets 0xF281 b7 and waits for the worker. [high]
- **`0xFFF552A5`** `gps_memory_list_return` (`sub_FFF552A5`) — After the worker has stored an entry: refreshes the count and goes back to the memory list, screen 0x7B. [high]
- **`0xFFF552C0`** `gps_memory_overwrite_store` (`sub_FFF552C0`) — Overwrites the current memory with the edit record (`sub_FFF55DAF`, insert = 0) and sets 0xF281 b6. [high]
