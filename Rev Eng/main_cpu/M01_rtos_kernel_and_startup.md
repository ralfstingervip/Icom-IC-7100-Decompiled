# Smalight OS kernel and application start-up

The Main CPU application runs on `Smalight OS for RX600(BIG) Ver3.10` (banner at `0xFFF00492`). The whole kernel is linked at the very start of the application, `0xFFF004E4`..`0xFFF017D0`, and is configured by a small ROM block at `0xFFF016E8`..`0xFFF0178F`. It gives the radio 11 round-robin tasks, 13 semaphores, one 16-bit event flag and one 50-entry data queue.

`app_reset` (`0xFFF030C5`) is the application reset vector. It sets both stack pointers, clears RAM, builds the task contexts, creates the kernel objects and falls into the dispatcher. From then on task 1 (`0xFFF42FC7`) runs the radio's main loop, and tasks 6-11 do file, recorder and logging work.

This file covers the kernel, the reset path and the time-slice interrupt. Bit-banged buses are in `M01_lowlevel_drivers.md`.

## How it works

### Start-up
1. The bootloader jumps through `0xFFF0047C` to `app_reset`.
2. ISP and USP are set to `0x13738` (kernel stack). `ram_clear_app` zero-fills `0x131F8` bytes from RAM `0x284`.
3. For each task 1..11, `task_context_init` builds an initial frame on that task's stack: PC from the entry table, PSW `0x00010000` (I=1, IPL 0).
4. Queues are initialised, `kernel_create_objects` creates the flag, semaphores and data queue, and the initial states are copied from ROM. Only task 1 starts ready. Tasks 2-11 start sleeping and wait for `wup_tsk`.
5. The dispatcher picks the head of the ready queue, restarts the time-slice timer and executes `RTE` into the task. With no ready task it runs the endless loop at `0xFFF004E4`.

### Service calls
Tasks run on their own stacks. Every blocking service is reached through a trap-like stub that does the same thing:

```
push PSW, R14, R15, FPSW, ACC, R1-R13     (common save code at FFF0059E)
raise IPL to 2, save SP in 0x1347C[task], switch to kernel stack 0x13738
jump to the service body with R1 = pointer to the saved frame (= the arguments)
... body ... -> dispatcher -> pop the frame of the chosen task, RTE
```

Results go back by writing into the saved R1 slot. The saved PC is at frame offset `+0x48`, the PSW at `+0x4C`.

| Service | Stub | Body | Behaviour |
|---|---|---|---|
| `slp_tsk` | `FFF005DC` | `FFF008A2` | Consume one wake-up request or sleep |
| `wup_tsk` | `FFF005CF` | `FFF0097A` | Wake, or count the request (saturates at 255) |
| `iwup_tsk` | `FFF00578` | `FFF00DCC` | The same from an ISR |
| `sus_tsk` / `rsm_tsk` | `FFF0066E` / `FFF00632` | `FFF01050` / `FFF00EF7` | Suspend / resume |
| `rot_rdq` / `irot_rdq` | `FFF00623` / `FFF00552` | `FFF00EC7` / `FFF00DC2` | Move the running task to the tail of the ready queue |
| `set_flg` / `clr_flg` / `wai_flg` | `FFF00641` / `FFF0069B` / `FFF0067D` | `FFF00F33` / inline / `FFF0107E` | 16-bit event flag, AND or OR wait |
| `sig_sem` / `wai_sem` | `FFF00650` / `FFF0068C` | `FFF00F78` / `FFF010DA` | Counting semaphores |
| `snd_dtq` / `rcv_dtq` | `FFF0065F` / `FFF00614` | `FFF00FC0` / `FFF00E04` | 32-bit values, 50-deep ring |

`FFF00650` is the most used stub (34 callers): IDA assigns the shared save code to it, so many of those "callers" are other stubs falling into the common block.

### Task state byte (`0x135B0 + id`)

| Value | Meaning |
|---|---|
| 0 | Running |
| 1 | Ready |
| 2 | Sleeping (`slp_tsk`) |
| 4 (bit) | Suspended; can be combined with a wait state |
| `0x10` | Waiting for the event flag |
| `0x20` | Waiting for a semaphore |
| `0x40` | Waiting on the data queue |

### Queues
A queue object is `{u32 pointer to a next[] byte array, u8 head, u8 tail}`. Links are task numbers and `0xFF` ends the list. Because a task can be in only one queue of each kind, one byte per task is enough. The ready queue is at `0x134A8`, the flag, semaphore and data-queue wait queues at `0x134B0`, `0x134B8`, `0x134C4` (senders) and `0x134CC` (receivers).

### Scheduling
- `FFF0176A` = 0 priority tasks, `FFF0176B` = 11 round-robin tasks. The priority-bitmap code (find lowest set bit) is compiled in but never used.
- TPU7 compare match A (vector 145) ends a slice. All tasks get `0x0BFF` counts (about 250 µs at PCLK/4 = 12.288 MHz), except task 5 with `0x1332` (about 400 µs). The timer is restarted at each dispatch to a task other than the one that got the last slice (`13616`).
- The ISR prologue `isr_task_enter` returns -1 when the interrupt was nested (interrupted IPL not 0). In that case `isr_task_exit` does not reschedule.

### Tasks

| Id | Entry | Stack top | Role |
|---|---|---|---|
| 1 | `FFF42FC7` | `143B8` | Main radio loop (display, CI-V, control) |
| 2 | `FFF42FFB` | `14FB8` | Worker, sleeps until woken |
| 3 | `FFF4301D` | `15BB8` | Worker, sleeps until woken |
| 4 | `FFF4303D` | `163B8` | Worker, sleeps until woken |
| 5 | `FFF4306A` | `17FB8` | Worker with the long 400 µs slice |
| 6 | `FFF43084` | `19FB8` | File service, `FFF5FB2F`; reads the data queue |
| 7 | `FFF4308A` | `1ABB8` | `FFF5F679` |
| 8 | `FFF43090` | `1BFB8` | `FFF63D4F` |
| 9 | `FFF43096` | `1CBB8` | `FFF646A8` |
| 10 | `FFF4309C` | `1CFB8` | `FFF1A1FC`; woken from `FFF1A450` |
| 11 | `FFF430BC` | `1DBB8` | `FFF6D174` / `FFF6E4E3` / `FFF6F593` |

### Reading ROM constants in this range
The decompiled C folds constants that live **inside the code region** (`FFF004E4`..`FFF7CC24`) from the word-swapped image. Those folded values are wrong: bytes come from `addr ^ 3` and 32-bit words are byte-reversed. For example `param_1 < 0xc` in the kernel is really "compare with the byte at `FFF0176A`", which is 0. All values here were taken from the raw image.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| `FFF016E8` | 11 u32 initial stack tops | Used by `app_reset` to place the frames |
| `FFF01714` | 11 u32 task entry points | Copied to frame PC in `FFF00537` |
| `FFF01740` | u32 `0x02010000`, kernel PSW (IPL 2, I=1) | Loaded by `FFF005E9` |
| `FFF01744` | u32 `0x0F000000`, IPL mask | Used in the ISR prologue |
| `FFF01748` | 11 u16 time slices | Written to TPU7 TGRA `0x88198` |
| `FFF0175E` | 11 initial task states (1, then 2 x 10) | Copied to `135B1` |
| `FFF01769`-`FFF0176F` | 11 tasks, 0 priority tasks, 11 round-robin, 0 bitmap bytes, 1 flag, 13 semaphores, 1 data queue | Loop bounds in the kernel |
| `FFF01770` / `FFF01778` / `FFF01780` | Set-bit masks, clear-bit masks, lowest-set-bit table | Priority bitmap code |
| `1347C` | u32 saved SP per task | Dispatcher |
| `134C0` | Pointer to data-queue ring `134D4` (50 u32) | `dtq_put`, `dtq_get` |
| `1359C`, `135A4`, `135A8`, `135AC` | Hooks: state change, leave flag / semaphore / data queue | Called when not null |
| `135B0` | Current task id; `135B0+id` task state | Everywhere |
| `135BD`, `135C8` | Ready-queue links, wake-up counters | |
| `135D3` | Flag attribute (bit 0 priority order, bit 1 clear on release, bit 2 OR); value 4 | |
| `135DF` | Semaphore counts; initial 1,2 = 0; 3,4,5 = 1; 6 = 0; 7 = 1; 8 = 0; 9-13 = 1 | `FFF004E6` |
| `13604`-`13608` | Data queue attribute, size (50), count, write index, read index | |
| `13614` | Event flag pattern (u16) | |
| `13616` | Last task given a time slice | |
| `137B8` | Interrupt stack for the time-slice ISR | `FFF01790` |

## Interfaces
- Called from: the bootloader (reset vector `0xFFF0047C`), task wrappers `FFF35CB4`..`FFF35D55`, and the file/log tasks (`FFF5FB2F`, `FFF5FAC8`, `FFF5F679`, `FFF6129E`, `FFF5DB71`, `FFF5E522`).
- Calls: `FFF35D55` / `FFF430E1` from the TPU7 ISR (clear IR 145, rotate the ready queue, exit).
- Interrupt vectors of the application table `0xFFF00000` (all others go to `0xFFF43156`, a plain `RTE`):

| Vector | Handler | Source |
|---|---|---|
| 64, 65, 66, 68 | `FFF1D34C`, `FFF1D403`, `FFF0C03A`, `FFF1D3D3` | IRQ0, 1, 2 (CI-V start-bit sense), 4 |
| 78 | `FFF455E8` | IRQ14, DV DSP request |
| 104, 111, 117 | `FFF19BE6`, `FFF3FE06`, `FFF0C0E9` | TPU compare matches; 117 is the CI-V autobaud timer |
| 127, 128 | `FFF4077E`, `FFF39871` | TPU4 compare match A and B |
| 145 | `FFF01790` | TPU7, task time slice |
| 151, 161 | `FFF0F02E`, `FFF45673` | Timers; 161 clocks the DV DSP SPI |
| 198, 199, 200 | `FFF42CB5`, `FFF13BB8`, `FFF13CC3` | DMAC 0, 1, 2 |
| 218, 219, 220 | `FFF24A32`, `FFF24A32`, `FFF249CA` | SCI1, controller link |
| 222, 223, 224, 225 | `FFF42D66`, `FFF42D66`, `FFF42DBA`, `FFF42DFF` | SCI2, CI-V / PC |
| 234-236, 238-240 | `FFF52FEF`..`FFF5300D`, `FFF52FAB`..`FFF52FC9` | SCI5, SCI6 |

## Open questions
- Resolved: tasks 2-5 (`0xFFF42FFB`..`0xFFF4306A`, `M10_tone_scan_weather_knobs_tasks.md`) are task 2 GPS/D-PRS distance & alarm math (`distance_calc_task`, `0xFFF545C5`), task 3 20-nearest-repeaters search (`near_repeater_search`, `0xFFF5C7D2`), task 4 background EEPROM/storage queue (`storage_queue_execute`, `0xFFF57D52`), and task 5 SD card state watch (`0xFFF79C3D`).
- Resolved: no function anywhere in the Main CPU firmware writes `0x1359C` or `0x135A4`..`0x135AC`, so those kernel hook slots are never installed in this build.

## Functions

- **`0xFFF004E4`** `app_code_start` (`app_code_start`) — Two-byte endless branch-to-self at the first application code address; the dispatcher jumps here with interrupts enabled when no task is ready, so it is the idle loop. [high]
- **`0xFFF004E6`** `kernel_create_objects` (`sub_FFF004E6`) — Creates every kernel object at boot: the single event flag (attribute 4, OR wait), semaphores 1-13 with start counts 0,0,1,1,1,0,1,0,1,1,1,1,1, and the 50-entry data queue with its ring at RAM 0x134D4. Tail-jumps into the data-queue define code at FFF00774. [high]
- **`0xFFF00537`** `task_context_init` (`sub_FFF00537`) — Prepares the initial context frame of one task: clears the word at +0x3C, stores the entry point from table FFF01714 as return PC (+0x48) and PSW 0x00010000 (+0x4C) so the first dispatch starts it at IPL 0. [high]
- **`0xFFF00552`** `irot_rdq` (`sub_FFF00552`) — Interrupt-side "rotate ready queue": switches to the kernel PSW and kernel stack, calls FFF00DC2 and restores the caller's PSW and stack. Used by the TPU7 time-slice handlers. [high]
- **`0xFFF00578`** `iwup_tsk` (`sub_FFF00578`) — Interrupt-side wake-up of task `id`: runs body FFF00DCC on the kernel stack with interrupts at kernel level, then restores the interrupted stack and PSW. [high]
- **`0xFFF005CF`** `wup_tsk` (`sub_FFF005CF`) — Task-level stub for waking another task; loads the address of body FFF0097A and enters the common register-save sequence at FFF0059E. [high]
- **`0xFFF005DB`** `slp_tsk` (`sub_FFF005DB`) — Stub for putting the calling task to sleep (body FFF008A2). The first byte is an alignment nop; the real callers use FFF005DC. [high]
- **`0xFFF005E8`** `pad_before_set_kernel_psw` (`sub_FFF005E8`) — Single alignment byte (nop) that falls through into the PSW loader at FFF005E9; nothing calls it. [high]
- **`0xFFF005E9`** `set_kernel_psw` (`sub_FFF005E9`) — Loads PSW from the ROM word at FFF01740 (0x02010000: interrupts on, IPL 2), masking kernel-aware interrupts while kernel data is touched. [high]
- **`0xFFF005F5`** `set_task_psw` (`sub_FFF005F5`) — Writes 0x00010000 to PSW, i.e. interrupts enabled at IPL 0. Used at the end of the reset code and in the dispatcher when idle. [high]
- **`0xFFF005FE`** `irq_window_nops` (`sub_FFF005FE`) — Three nops and a return: gives pending interrupts a chance to be taken between two PSW changes in the dispatcher. [high]
- **`0xFFF00602`** `context_restore` (`sub_FFF00602`) — Takes a saved frame pointer as new SP, pops R1-R13, ACC, FPSW, R14 and R15 and executes RTE, resuming the task that owns the frame. [high]
- **`0xFFF00614`** `rcv_dtq` (`sub_FFF00614`) — Service stub "receive from data queue"; enters the common save code with body FFF00E04 and returns 0 (E_OK) after storing the value at the caller's pointer. Only caller is the file service task FFF5FB2F. [high]
- **`0xFFF00622`** `pad_before_rot_rdq` (`sub_FFF00622`) — Filler nop placed so that the rot_rdq stub starts on the next byte (FFF00623). Never called. [high]
- **`0xFFF00623`** `rot_rdq` (`sub_FFF00623`) — Service stub by which a task gives up the CPU voluntarily; body FFF00EC7 moves it behind the other ready tasks. [high]
- **`0xFFF00631`** `rsm_tsk` (`sub_FFF00631`) — Resume-task stub (body FFF00EF7), one nop followed by the real entry at FFF00632. [high]
- **`0xFFF00640`** `pad_before_set_flg` (`sub_FFF00640`) — Unused one-byte nop in front of the set_flg stub. [high]
- **`0xFFF00641`** `set_flg` (`sub_FFF00641`) — Service stub that ORs a bit pattern into the event flag through body FFF00F33 and may release waiting tasks. [high]
- **`0xFFF0064F`** `pad_before_sig_sem` (`sub_FFF0064F`) — Padding instruction between the set_flg and sig_sem stubs; not reachable by any call. [high]
- **`0xFFF00650`** `sig_sem` (`sub_FFF00650`) — Semaphore release stub (body FFF00F78). The listing also attributes the save sequence shared by all stubs to this function: push PSW, R14, R15, FPSW, ACC, R1-R13, raise IPL, store SP in 0x1347C[task], switch to the kernel stack and jump to the body in R14. [high]
- **`0xFFF0065E`** `pad_before_snd_dtq` (`sub_FFF0065E`) — One nop byte that aligns the snd_dtq entry point at FFF0065F. [high]
- **`0xFFF0065F`** `snd_dtq` (`sub_FFF0065F`) — Stub "send a 32-bit value to the data queue", body FFF00FC0; used by the file-request sender FFF6129E. [high]
- **`0xFFF0066D`** `sus_tsk` (`sub_FFF0066D`) — Suspend-task stub (body FFF01050); starts with a nop, wrappers enter at FFF0066E. [high]
- **`0xFFF0067C`** `pad_before_wai_flg` (`sub_FFF0067C`) — Dead filler byte located directly before the wai_flg stub. [high]
- **`0xFFF0067D`** `wai_flg` (`sub_FFF0067D`) — Stub that waits until bits of the event flag are set (body FFF0107E); takes flag id and wanted pattern (AND/OR mode comes from attribute 0x135D3 bit 2) and returns the matched bits in R1. Called from FFF5FAC8. [high]
- **`0xFFF0068B`** `pad_before_wai_sem` (`sub_FFF0068B`) — Alignment nop preceding the wai_sem stub, without references. [high]
- **`0xFFF0068C`** `wai_sem` (`sub_FFF0068C`) — Semaphore acquire stub, body FFF010DA; returns 0 (E_OK) once acquired. Eleven callers, all in the file, recorder and logging code that share the SD card. [high]
- **`0xFFF0069A`** `pad_before_clr_flg` (`sub_FFF0069A`) — Unreferenced nop just ahead of the clr_flg routine. [high]
- **`0xFFF0069B`** `clr_flg` (`sub_FFF0069B`) — Clears event-flag bits: raises IPL to kernel level, ANDs the pattern at 0x13614 with the given mask (without validating the flag id) and restores the PSW. Runs inline without a task switch. [high]
- **`0xFFF006F9`** `dtq_init` (`sub_FFF006F9`) — Resets the data queue: initialises the sender (0x134C4) and receiver (0x134CC) wait queues, clears attribute, size, count and ring pointer and registers the removal hook. The ring indexes 0x13607 and 0x13608 are cleared later by FFF00774. [high]
- **`0xFFF007C9`** `flag_init` (`sub_FFF007C9`) — Initialises the event flag: empty wait queue at 0x134B0, pattern 0 and removal hook. [high]
- **`0xFFF00813`** `load_sp_from_ptr` (`sub_FFF00813`) — Loads SP from the word R1 points to and returns on that stack; a 3-byte helper with no caller in the image. [high]
- **`0xFFF00816`** `isr_task_enter` (`sub_FFF00816`) — Prologue for interrupts that may cause a task switch. Checks the IPL field of the interrupted PSW: if it was not 0 the interrupt is nested and -1 is returned, else the frame pointer is saved for the current task and 0 is returned. [high]
- **`0xFFF00846`** `queue_pop_head` (`sub_FFF00846`) — Unlinks the first task of a queue object: head becomes next[head], and tail is set to 0xFF when the queue becomes empty. [high]
- **`0xFFF00865`** `task_leave_ready` (`sub_FFF00865`) — Takes the running task out of the ready structure and stores its new wait state in 0x135B0[id]. Round-robin tasks are popped from the ready queue; the priority-task branch clears a bit in bitmap 0x135BC. [high]
- **`0xFFF008A2`** `slp_tsk_body` (`sub_FFF008A2`) — If a wake-up request is already counted (FFF01136), returns immediately with E_OK; otherwise sets state 2 (sleeping) and dispatches another task. [high]
- **`0xFFF008E1`** `queue_append` (`sub_FFF008E1`) — Appends a task id at the tail of a queue: next[tail] = id, next[id] = 0xFF, and head is set too when the queue was empty. [high]
- **`0xFFF008F4`** `task_make_ready` (`sub_FFF008F4`) — Sets a task's state to 1 and appends it to the ready queue (or sets its priority bit in bitmap 0x135BC). [high]
- **`0xFFF0093C`** `task_clear_wait` (`sub_FFF0093C`) — Clears the given wait bits in a task's state; when no bits remain (not suspended either) the task is made ready through FFF008F4. [high]
- **`0xFFF0097A`** `wup_tsk_body_and_dispatch` (`sub_FFF0097A`) — Marks the caller ready, then wakes the target task if it sleeps or counts the request; the task id is not range-checked. The rest of the function is the dispatcher used by all services: it takes the head of the ready queue, sets the state to 0 and current id at 0x135B0, reloads TPU7 with that task's slice (skipped when the task is the one that got the last slice, 0x13616) and restores its context. If nothing is ready it lowers IPL and goes to the idle loop. [high]
- **`0xFFF00A03`** `dispatch_from_isr` (`sub_FFF00A03`) — Entry into the dispatcher at the end of an interrupt: restores the kernel PSW and joins the common selection code at FFF00A13. [high]
- **`0xFFF00A10`** `queue_head` (`sub_FFF00A10`) — Returns the head id of a queue object (byte at offset 4), 0xFF when empty. [high]
- **`0xFFF00BFB`** `isr_task_exit` (`sub_FFF00BFB`) — Counterpart of FFF00816. With argument 0 the current task goes from running back to ready and the dispatcher runs; with -1 (nested interrupt) it simply returns. [high]
- **`0xFFF00C2A`** `queue_init` (`sub_FFF00C2A`) — Stores the pointer to the links array in a queue object and marks head and tail empty (0xFF). [high]
- **`0xFFF00D4A`** `sem_init` (`sub_FFF00D4A`) — Sets the 13 semaphore counters at 0x135DF to 1 (free) and clears their attributes at 0x135EC and the wait queue at 0x134B8, and sets the removal hook. [high]
- **`0xFFF00D96`** `dtq_cancel_wait` (`sub_FFF00D96`) — Removal hook for the data queue: takes a task out of both the sender and the receiver wait queue. [high]
- **`0xFFF00DB4`** `flag_cancel_wait` (`sub_FFF00DB4`) — Removal hook for the event flag; removes the given task from wait queue 0x134B0. [high]
- **`0xFFF00DC2`** `irot_rdq_body` (`sub_FFF00DC2`) — Rotates ready queue 0x134A8 by one place so that the next round-robin task is chosen at interrupt exit. [high]
- **`0xFFF00DCC`** `iwup_tsk_body` (`sub_FFF00DCC`) — Kernel part of the interrupt wake-up: clears wait bit 2 of a sleeping task (and writes 0 to its saved R1 slot) or increments its wake-up counter, without range-checking the id. No dispatch; that happens at interrupt exit. [high]
- **`0xFFF00E04`** `rcv_dtq_body` (`sub_FFF00E04`) — Data-queue receive. If the ring holds data it writes the oldest value to the caller's pointer (with 0 in saved R1) and lets one blocked sender store its value and continue; otherwise the caller is queued as receiver in state 0x40 and another task runs. [high]
- **`0xFFF00EC7`** `rot_rdq_body` (`sub_FFF00EC7`) — Marks the caller ready, rotates the ready queue and dispatches. [high]
- **`0xFFF00EF7`** `rsm_tsk_body` (`sub_FFF00EF7`) — Marks the caller ready, removes the target task's suspension with FFF014CA (without range-checking the id) and dispatches. [high]
- **`0xFFF00F25`** `sem_cancel_wait` (`sub_FFF00F25`) — Removal hook for semaphores, unlinking the task from wait queue 0x134B8. [high]
- **`0xFFF00F33`** `set_flg_body` (`sub_FFF00F33`) — ORs the pattern into the 16-bit flag at 0x13614, releases every waiter whose condition is now true (FFF012C8) and dispatches. [high]
- **`0xFFF00F78`** `sig_sem_body` (`sub_FFF00F78`) — Wakes the first task waiting for this semaphore; if there is none, increments the counter at 0x135DF+id. [high]
- **`0xFFF00FC0`** `snd_dtq_body` (`sub_FFF00FC0`) — Data-queue send. Priority: hand the value directly to a waiting receiver, else store it in the ring, else (ring full) block the caller as a sender. [high]
- **`0xFFF01050`** `sus_tsk_body` (`sub_FFF01050`) — Marks the caller ready, suspends the target task through FFF01612 (without range-checking the id) and dispatches. [high]
- **`0xFFF0107E`** `wai_flg_body` (`sub_FFF0107E`) — Tests the event flag against the wanted pattern in AND or OR mode (from attribute 0x135D3 bit 2). If satisfied it writes the matched bits to saved R1 and resumes immediately (FFF01395), otherwise the caller waits in state 0x10 (FFF013C1). [high]
- **`0xFFF010DA`** `wai_sem_body` (`sub_FFF010DA`) — Takes the semaphore if its count is above 0 (FFF0156D), else queues the caller in state 0x20 (FFF01586). [high]
- **`0xFFF01121`** `wakeup_count_inc` (`sub_FFF01121`) — Increments the pending wake-up counter of a task at 0x135C8+id, saturating at 0xFF. [high]
- **`0xFFF01136`** `wakeup_count_take` (`sub_FFF01136`) — Decrements a non-zero wake-up counter and returns -1 to say a request was consumed; returns 0 when there was none. [high]
- **`0xFFF01152`** `queue_take_waiter_for_object` (`sub_FFF01152`) — Walks a wait queue and unlinks the first task whose saved first argument equals the object id; returns its id or 0xFF. [high]
- **`0xFFF0119F`** `dtq_put` (`sub_FFF0119F`) — Writes a u32 into the ring at the write index, wraps at the queue size (50) and increments the count. It does not test for a full ring; the callers do that. [high]
- **`0xFFF011E1`** `dtq_get` (`sub_FFF011E1`) — Reads and returns the u32 at the read index, advances and wraps the index and decrements the count. It does not test for an empty ring; the caller does that. [high]
- **`0xFFF01224`** `dtq_wake_receiver` (`sub_FFF01224`) — Stores the sent value through the waiting receiver's saved result pointer and clears its data-queue wait bit. [high]
- **`0xFFF0124A`** `dtq_block_sender` (`sub_FFF0124A`) — Queues the calling task in the sender wait queue, ordered by task number if attribute bit 0 is set and the caller is a priority task (number ≤ the byte at FFF0176A, 0 here), first-in first-out otherwise, then dispatches. In this firmware the order is therefore always first-in first-out. [high]
- **`0xFFF012C8`** `flag_release_waiters` (`sub_FFF012C8`) — Scans the flag wait queue and releases each task whose AND/OR condition holds, storing the matched bits in its saved R1 slot. With the clear attribute (bit 1) the pattern is zeroed after the first release and the scan stops. [high]
- **`0xFFF01395`** `flag_wait_done` (`sub_FFF01395`) — Immediate success path of wai_flg: stores the matched bits (pattern AND wanted mask) in the caller's saved R1 slot (`*param_3`), clears the flag when the attribute asks for it, and resumes the caller via FFF00602. [high]
- **`0xFFF013C1`** `flag_block` (`sub_FFF013C1`) — Enqueues the caller on the event-flag wait queue in arrival order and dispatches the next task. Ordering by task number needs attribute bit 0 and a priority task, and this firmware has neither. [high]
- **`0xFFF0143F`** `queue_remove` (`sub_FFF0143F`) — Removes a given task id from anywhere in a singly linked queue, repairing head and tail; does nothing when the id is not found. [high]
- **`0xFFF014A6`** `queue_rotate` (`sub_FFF014A6`) — Moves the head element of a queue to the tail, if it has more than one element. [high]
- **`0xFFF014CA`** `task_resume` (`sub_FFF014CA`) — Clears suspend bit 2 (value 4) of the task state and makes the task ready when no other wait bit is left. [high]
- **`0xFFF014EC`** `sem_wake_first_waiter` (`sub_FFF014EC`) — Finds the first task waiting for semaphore `id`, unlinks it and clears its wait bit; returns 0 if a task was released and -1 if nobody was waiting. [high]
- **`0xFFF0156D`** `sem_try_take` (`sub_FFF0156D`) — Immediate success path of wai_sem (called only after FFF010DA confirmed the count is non-zero): decrements the semaphore count, writes 0 (E_OK) to the saved R1 slot and resumes the caller directly via FFF00602. [high]
- **`0xFFF01586`** `sem_block` (`sub_FFF01586`) — Inserts the calling task in the semaphore wait queue (arrival order here; task-number order needs attribute bit 0 and a priority task) and dispatches. State 0x20 was already set by the caller FFF010DA. [high]
- **`0xFFF01612`** `task_suspend` (`sub_FFF01612`) — Takes a ready task out of the ready queue, clears its ready bit and sets the suspend bit (4). A waiting task keeps its wait bit in addition. [high]
- **`0xFFF01673`** `queue_unlink_after` (`sub_FFF01673`) — Unlinks the element that follows `prev` (or the head when prev is 0xFF) and updates the tail if the last element was removed. [high]
- **`0xFFF016B8`** `queue_insert_between` (`sub_FFF016B8`) — Inserts a task between two neighbours found by the ordered-insert loops, adjusting head or tail at the ends. [high]
- **`0xFFF016DC`** `queue_next` (`sub_FFF016DC`) — Returns next[id] of a queue object, the successor used in list walks. [high]
- **`0xFFF01790`** `isr_time_slice` (`boot_isr_tramp_145`) — Handler of vector 145 (TPU7 compare match A). Saves the full context, runs on interrupt stack 0x137B8, calls FFF00816 and then FFF35D55, which clears the request, rotates the ready queue and switches task. The original name wrongly calls it a bootloader trampoline. [high]
- **`0xFFF017D0`** `kernel_start_hook` (`sub_FFF017D0`) — Empty user hook (only `RTS`) called by the reset code after the kernel objects exist and before the first dispatch. [high]
- **`0xFFF024C4`** `ram_clear_app` (`sub_FFF024C4`) — Zero-fills 0x131F8 bytes of RAM from 0x284 with one SSTR instruction, leaving the first 0x284 bytes (shared with the bootloader) untouched. [high]
- **`0xFFF030C5`** `app_reset` (`app_reset`) — Application reset entry (from vector 0xFFF0047C). Sets ISP and USP to 0x13738, clears RAM, initialises all queues, builds 11 task contexts with initial states from FFF0175E, creates the kernel objects and starts scheduling. The function body listed here also contains the dispatcher blocks at FFF009EA and FFF00A13. [high]
