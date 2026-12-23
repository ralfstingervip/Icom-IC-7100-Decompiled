# Kernel services, tasks and interrupts

The upper part of the small uITRON 4.0 kernel used by the controller firmware (dispatcher, interrupt entry and exit, task start and exit), the four application tasks, the SysTick and TIM2 interrupts, and some runtime and peripheral helpers. The other kernel functions are in the A range (0x08033114-0x08033646).

## How it works

| Task | Entry | Stack | Slice | Role |
|---|---|---|---|---|
| 9 | 0x08066AB6 | 0xC00 at 0x20012200 | 91 | main loop: inputs, outputs, serial link, scrolling; auto-start |
| 10 | 0x08066B96 | 0x1400 at 0x20010E00 | 459 | UI: draws frames, evaluates touch |
| 11 | 0x08066C2E | 0x400 at 0x20012E00 | 60 | touch-panel sampling |
| 12 | 0x08066C4C | 0x200 at 0x20013200 | 152 | idle loop |

All tasks have priority 1. TIM2 counts at core clock/32 and interrupts at the end of the slice; the handler rotates the ready queue, which gives round-robin scheduling. A task that finishes early reloads TIM2, clears its pending bit and rotates the queue itself, so its remaining time goes to the next one.

Dispatching does not use PendSV. Interrupt handlers go through `kernel_int_enter`, run on a separate kernel stack (top 0x20014000) and return into `kernel_int_exit`, which either resumes the interrupted task or saves R4-R11 and enters the dispatcher. SVC 0 and SVC 1 rebuild an exception frame to get back to a task.

SysTick runs with reload 39319 and advances kernel time by 2 ms, so the core clock is 39320 / 2 ms = 19.66 MHz. The same clock gives 38.4 kHz for the backlight PWM (period 512).

```mermaid
stateDiagram-v2
 [*] --> Dormant
 Dormant --> Ready: act_tsk
 Ready --> Running: dispatch
 Running --> Ready: TIM2 slice end
 Running --> Waiting: tslp_tsk
 Waiting --> Ready: wake-up
 Running --> Dormant: ext_tsk
```

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x08066F14 | object attributes per id (9 = 0x42 auto-start, 10-12 = 0x40) | 0x080409A8 |
| 0x08066F24 | task configurations, 24 bytes: attribute, entry, stack size, stack base, exinf, priority | 0x08040BB4 |
| 0x08066F60 / 0x08066F70 | pointers to configurations / task control blocks | 0x08066FC0 |
| 0x20013400-3F | four TCBs: +6 state, +7 resume type, +8 wait object, +9 priority, +10 wake-ups, +11 activations, +12 SP | kernel code |
| 0x20013440-4C | kernel state: CPU lock, dispatch disable, nesting count, dispatch pending, running task, tick count | kernel code |
| 0x20013464 | ready queues, head and tail byte per priority | 0x08032DC8 |
| 0x08066C8C | time-slice table, 4 halfwords | 0x08066A70 |
| 0x20001FB4-B7 | redraw, evaluate touch, touch changed, set contrast | 0x08066B96 |
| 0x40000000 | TIM2 | 0x08066AB6 |

## Interfaces

- Application code uses `act_tsk`, `ref_tsk`, `tslp_tsk`, `rot_rdq` and the wake-up helper `sub_8031584`.
- The bootloader starts the application through `app_entry` 0x08066C4E.
- Fault handlers only loop, so a crash leaves the panel frozen until power is removed.

## Open questions

- Kernel vendor: the error codes and object model follow uITRON 4.0, but no version string was found in this image.
- The clock value is derived from timer settings and not read from an oscillator marking.

## Functions

- **`0x0804054C`** `idle_draw_hook` (`nullsub_2`) — Empty function, called once from `sub_80643B8`; a stubbed-out hook. [high]
- **`0x080409A8`** `ref_tsk` (`sub_80409A8`) — uITRON 4.0 `ref_tsk(tskid, *T_RTSK)`. Resolves the task id, returns E_CTX (-25) inside an interrupt, and fills tskstat (1 running, 2 ready, 4 waiting), tskpri, tskbpri, tskwait (1 sleep, 2 delay, otherwise the object code from the 9-word table at 0x08040A84), wobjid, lefttmo (2 ms tick difference, -1 = forever), actcnt, wupcnt and suscnt. [high]
- **`0x08040AA8`** `exti_init` (`sub_8040AA8`) — STM32 StdPeriph `EXTI_Init`: clears the line mask in IMR/EMR, sets it in the mode register at EXTI+mode, clears RTSR/FTSR and enables the trigger register at EXTI+trigger (0x10 = both edges); with cmd=0 only toggles the mode mask off. [high]
- **`0x08040B16`** `exti_clear_it_pending` (`sub_8040B16`) — Writes the line mask to EXTI_PR (0x40010414) to clear pending interrupt flags; used by the EXTI0 handler. [high]
- **`0x08040B28`** `first_difference_index` (`sub_8040B28`) — Compares a3 bytes and returns the index of the first mismatch, or a3+1 when the buffers are identical. [high]
- **`0x08040B4C`** `memset_byte` (`sub_8040B4C`) — Replicates the byte a3 into a 32-bit pattern and calls the word filler `sub_8040B54`; effectively `memset(dst, len, value)` in the IAR runtime argument order. [high]
- **`0x08040B54`** `memset_word_pattern` (`sub_8040B54`) — Runtime fill core: fills a2 bytes at a1 with the 32-bit pattern a3 from the end downwards, 16 bytes per loop, with aligned head and tail handling. [high]
- **`0x08040BB4`** `kernel_start_task` (`sub_8040BB4`) — Kernel helper that activates a task: initial stack pointer = stack base (+8) + size (+12) - fields of the config record, base priority from config +20, wakeup count 0, resume type 3 (first start), then queues it as ready with `sub_8033356`. [high]
- **`0x08040BD8`** `act_tsk` (`sub_8040BD8`) — uITRON `act_tsk(tskid)`: a dormant task (state 16) is started through `kernel_start_task`; otherwise the activation counter at TCB+11 is incremented, returning E_QOVR (-43) when it is already 255. [high]
- **`0x08040C28`** `kernel_timer_start_thunk` (`sub_8040C28`) — One-branch thunk from the kernel start routine to `sub_8045096`, which sets up the kernel's interrupt priorities and system tick. [high]
- **`0x08040C3C`** `kernel_yield` (`sub_8040C3C`) — Voluntary context switch from task level: builds a fake Cortex-M exception frame (LR as return address, xPSR=0x01000000), pushes R4-R11 and EXC_RETURN 0xFFFFFFF9, saves SP in the running task's TCB+12 with resume type 0, and enters the dispatcher. [high]
- **`0x08040C7A`** `kernel_dispatch` (`sub_8040C7A`) — Dispatcher. Switches to the kernel stack (top 0x20014000), clears BASEPRI, picks the highest-priority ready task with `sub_80332A0` and resumes it: tasks that yielded or were preempted (types 0 and 1) restore R4-R11 and return through SVC 0, type 2 goes straight to SVC 0 without restoring them, type 3 (first start) builds an initial frame with the task entry, extended information argument and return address `ext_tsk` (0x08066FC0). With no ready task it calls the optional idle hook at 0x08066FB0 (null here) or spins at 0x08040D28. [high]
- **`0x08040D2A`** `kernel_int_enter` (`sub_8040D2A`) — Interrupt prologue for handlers that may cause a task switch: increments the nesting count 0x20013445 and, on the outermost level, moves the main stack pointer to the kernel stack at 0x20014000 while saving the task SP and BASEPRI. [high]
- **`0x08040DF4`** `kernel_int_exit` (`sub_8040DF4`) — Interrupt epilogue (reached through a literal, so no direct callers). Runs the time-event handler `sub_80335EA` once per pending tick at 0x20013448. If no task was running it goes straight to the dispatcher (0x08040C88). If a dispatch is pending and dispatching is allowed it saves R4-R11, marks the task as preempted (type 1) and enters `kernel_dispatch`; otherwise it returns to the interrupted task through SVC 1. [high]
- **`0x08040E68`** `kernel_start_task_and_dispatch` (`sub_8040E68`) — Calls `kernel_start_task` with its own arguments and falls into the dispatcher; used by `ext_tsk` when an activation request was queued. [high]
- **`0x08040E72`** `get_primask` (`sub_8040E72`) — Reads PRIMASK and returns bit 0 (Hex-Rays shows it as CPSR). [high]
- **`0x08040E7C`** `set_primask` (`sub_8040E7C`) — Writes bit 0 of the argument to PRIMASK. [high]
- **`0x08040E86`** `get_basepri` (`sub_8040E86`) — Returns the BASEPRI register. [high]
- **`0x08040E8C`** `set_basepri` (`sub_8040E8C`) — Writes the argument to BASEPRI; the kernel's lock/unlock primitive. [high]
- **`0x08040E94`** `svc_handler` (`App_SVC_Handler`) — SVC exception: reads the immediate of the SVC instruction from the byte before the stacked PC and jumps through the two-entry table at 0x08040EA4 (0 = resume a task inside the dispatcher at 0x08040CDE, 1 = return from the interrupt epilogue at 0x08040CF8). [high]
- **`0x08040ECC`** `strncmp` (`sub_8040ECC`) — Standard `strncmp`, returning -1, 0 or 1. [high]
- **`0x08040EF8`** `strncpy` (`sub_8040EF8`) — Standard `strncpy` with a word-at-a-time fast path for aligned sources; the remainder is zero-filled by `sub_8040B54`. [high]
- **`0x08040F64`** `strnlen` (`sub_8040F64`) — Returns the length of string a1 limited to a2 characters. [high]
- **`0x08045078`** `kernel_tick_handler` (`sub_8045078`) — Body of the SysTick interrupt: if COUNTFLAG is set it signals the kernel time (`sub_8033646`), then increments the free-running 2 ms counter 0x20001FAA and runs the UI software timers. [high]
- **`0x08045096`** `kernel_tick_start` (`sub_8045096`) — Stops SysTick, sets its exception priority to 0xF0 inside a CPU lock, loads the reload value 39319 and starts it from the core clock with interrupt (CSR=7). With the kernel adding 2 ms per tick this implies a core clock of about 19.66 MHz. [high]
- **`0x080450D0`** `kernel_loc_cpu` (`sub_80450D0`) — uITRON `loc_cpu` (CPU lock): sets PRIMASK if it is not set already and returns E_OK. [high]
- **`0x080450E4`** `unl_cpu` (`sub_80450E4`) — uITRON CPU unlock: clears PRIMASK and, if BASEPRI is 0, dispatching is enabled, no interrupt is nested and a switch is pending (0x20013447 = 1), yields through `kernel_yield`. [high]
- **`0x08066A70`** `set_time_slice` (`sub_8066A70`) — Loads the TIM2 reload register with the time slice of the task at the head of priority 1 and restarts the counter. The table is the halfword array at 0x08066C8C: 91, 459, 60 and 152 counts for tasks 9 to 12, i.e. about 0.15, 0.75, 0.10 and 0.25 ms at 614.4 kHz. [high]
- **`0x08066A9C`** `time_slice_expired` (`sub_8066A9C`) — TIM2 interrupt body: clears the update flag, programs the next slice and rotates the ready queue of priority 1 (`rot_rdq`), which gives round-robin scheduling. [high]
- **`0x08066AB6`** `main_task` (`sub_8066AB6`) — Task 9, auto-started. Initialises hardware, draws the first frame, sets up TIM2 (prescaler 32) for time slicing and starts tasks 10 and 11. In modes 5-8 it runs the factory test, in mode 4 the calibration; then it loops over input scan, output update, dial acceleration, text scroll, display-record commit, microphone inputs, serial transmit and the mode commands, and wakes task 10 when the touch state (0x20001FB6) changes. [high]
- **`0x08066B96`** `ui_task` (`sub_8066B96`) — Task 10, sleeps in `tslp_tsk(-1)` after giving up its slice. When woken it redraws the frame if 0x20001FB4 is set (also setting 0x20001FB5 outside mode 4), evaluates the touch point (0x20001FBB/BC) with `touch_point_to_key` if 0x20001FB5 is set and 0x2000104B is 1, storing the result in report bytes 0x20001E38-3A, and applies a new contrast value if 0x20001FB7 is set. [high]
- **`0x08066C2E`** `touch_task` (`sub_8066C2E`) — Task 11: runs the touch-panel sampler `sub_8030ABA`, then ends its own time slice (reloads TIM2, clears its pending interrupt and rotates the queue) in an endless loop. [high]
- **`0x08066C4C`** `idle_task` (`sub_8066C4C`) — Task 12: a branch to itself that uses up the remaining CPU time in its 152-count slice. [high]
- **`0x08066C4E`** `app_entry` (`FwTrailer_Entry`) — Address called by the bootloader through the firmware trailer: sets VTOR to the application vector table at 0x08004000 and jumps to the C start-up `sub_8033114`. [high]
- **`0x08066C8C`** `time_slice_table_and_tslp_tsk` (`sub_8066C8C`) — IDA merged two items. The first 8 bytes are the time-slice table used by `set_time_slice`; the code starts at 0x08066C94 and is the uITRON call `tslp_tsk(timeout)`: consumes a queued wake-up if there is one, returns E_TMOUT (-50) for timeout 0, else puts the calling task to wait (state 0x44) and queues it in the timer list unless the timeout is -1. Errors are E_CTX (-25), E_NOSPT (-9) and E_PAR (-17). [high]
- **`0x08066FC0`** `ext_tsk` (`sub_8066FC0`) — uITRON task exit, used as the return address of every task: sets the task dormant, removes it from the ready queue and either restarts it if activations are queued or activates the next task waiting for the same shared stack, then dispatches. Ignored inside interrupts or a CPU lock. [high]
- **`0x08067128`** `nmi_handler` (`App_NMI_Handler`) — NMI vector: an endless loop, so an NMI freezes the panel. [high]
- **`0x0806712A`** `hard_fault_handler` (`App_HardFault_Handler`) — Hard-fault vector, a branch to itself; no register dump or reset is done. [high]
- **`0x0806712C`** `mem_manage_handler` (`App_MemManage_Handler`) — MPU-fault vector, endless loop; the exception is never enabled in the code seen here. [high]
- **`0x0806712E`** `bus_fault_handler` (`App_BusFault_Handler`) — Bus-fault vector that hangs in place. [high]
- **`0x08067130`** `usage_fault_handler` (`App_UsageFault_Handler`) — Usage-fault vector (undefined instruction, bad state), again only a loop. [high]
- **`0x08067132`** `debug_monitor_handler` (`App_DebugMon_Handler`) — Debug-monitor vector, unused, loops. [high]
- **`0x08067134`** `pendsv_handler` (`App_PendSV_Handler`) — PendSV vector, loops: the kernel does not switch tasks through PendSV but by returning from interrupts into `sub_8040DF4`. [high]
- **`0x08067138`** `systick_interrupt` (`App_SysTick_Handler`) — Kernel-managed interrupt wrapper: `sub_8040D2A` saves context and raises the nesting count, `kernel_tick_handler` does the 2 ms work, then the common exit at 0x08040D8E restores BASEPRI and, at nesting level 0, builds a stack frame that returns into the dispatcher `sub_8040DF4`. [high]
- **`0x08067154`** `tim2_interrupt` (`App_TIM2_IRQHandler`) — The same wrapper around `time_slice_expired`; the actual task change after a rotation happens in the shared exit code. [high]
