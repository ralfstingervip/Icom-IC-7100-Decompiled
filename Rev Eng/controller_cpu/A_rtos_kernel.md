# RTOS kernel core and C runtime helpers

The controller runs a small uITRON-style kernel: tasks, sleep/wake-up, activation counts, cyclic handlers, a sorted timer queue and priority ready queues. This page covers the
object bookkeeping, timer queue and lock primitives (0x08032DC8-0x08033646) plus the memory and string helpers the whole application uses. The context switch, SysTick handler and the task
bodies are in `B_rtos_tasks_and_drivers.md`.

## How it works

Objects share one id space: 0 is the head of the timer queue, 1-8 are ready queues (one per priority), 9-12 are tasks. Queue links are byte ids in an array, not pointers.

| Task | Entry | Stack | Role |
|---:|---|---|---|
| 9 | 0x08066AB6 | 0xC00 at 0x20012200 | main loop: inputs, outputs, serial link, dial speed |
| 10 | 0x08066B96 | 0x1400 at 0x20010E00 | display: sleeps, woken to render a frame |
| 11 | 0x08066C2E | 0x400 at 0x20012E00 | touch panel sampling |
| 12 | 0x08066C4C | 0x200 at 0x20013200 | idle |

All four have priority 1. TIM2 rotates the ready queue (`rot_rdq`), which gives round-robin time slicing among them.

**Task states** (control block +6): 01 running, 02 ready, 04 waiting, 10 dormant, 22 waiting for a shared stack, +40 sleeping, +80 has a timeout.

**Time.** SysTick fires every 2 ms and calls `isig_tim`, which only counts pending ticks; the real work happens in `kernel_timer_tick` on interrupt exit. System time is 64 bits in ms. Because
the queue compares 32-bit times, each entry also stores bit 0 of the high word (state bit 3) as an "epoch" to survive wrap-around.

**Locks.** `kernel_lock` raises BASEPRI, so interrupts above the kernel level still run.

**Error codes** seen: -9 no more ids, -17 parameter, -18 bad id, -25 wrong context, -41 object state, -43 count overflow, -49 released, -50 timeout.

## Key data

| Address | Meaning | Evidence |
|---|---|---|
| 0x20013440 | kernel block: +3 not started, +4 lock depth, +5 interrupt nesting, +7 dispatch needed, +8 pending ticks, +9 priority, +0xA running task, +0xC/+0x10 system time, +0x1C lock BASEPRI | `rtos_start` and the lock functions |
| 0x20013464 | queue links, 2 bytes (next, previous) per object id | `queue_unlink`, `queue_insert_tail` |
| 0x08066F14 | attribute byte per object: 0x10 ready queue, 0x4x task, 0x42 auto-start task, bit 2 = phase-locked cyclic handler | `rtos_start` |
| 0x08066F70 / 0x08066F60 | control-block / definition pointers per object | `load_object_ptrs` |

Task control block: +0 wake time, +4/+5 timer links, +6 state, +7 resume type, +8 object waited for, +9 priority, +0xA wake-up count, +0xB activation count, +0xC saved SP.

## Interfaces
- Interrupt handlers enter and leave through `kernel_int_enter` / `kernel_int_exit` (`B_`).
- The application only uses wake-up, sleep, rotate and activate. No semaphores, mailboxes or event flags were found.

## Open questions
- Which commercial uITRON kernel this is. The Main CPU uses Smalight OS; no identification string was found here.

## Functions
- **`0x08031584`** `iwup_tsk` (`sub_8031584`) — uITRON wake-up: validates the task id, returns an error for a dormant task, makes a sleeping task ready, or increments its wake-up count (error -43 at 255). Called with task 10 to redraw the display. [high]
- **`0x08032DC8`** `rot_rdq` (`sub_8032DC8`) — Rotates the ready queue of priority a1 (0 = current priority) by moving its first task to the tail, and flags a dispatch when the running task changes. Called from the TIM2 time-slice interrupt. [high]
- **`0x08033114`** `rtos_start` (`sub_8033114`) — Kernel start: clears the kernel block, initialises interrupt priorities, empties queues 1-8, walks object ids 1-12 to set each task dormant or auto-start it, starts the SysTick and enters the dispatcher. Does not return. [high]
- **`0x08033258`** `load_object_ptrs` (`sub_8033258`) — Register-level helper used during start: for object id r4 returns its control block in r0 and its definition record in r1 from the two pointer tables of the configuration in r6. [high]
- **`0x08033266`** `queue_unlink` (`sub_8033266`) — Removes object a1 from whatever queue it is in by joining its neighbours in the link array at 0x20013464 and pointing it at itself. [high]
- **`0x08033282`** `queue_insert_tail` (`sub_8033282`) — Inserts object a2 at the tail of circular queue a1, i.e. just before the queue head. [high]
- **`0x080332A0`** `pick_ready_task` (`sub_80332A0`) — Scans ready queues 1..n and returns the first task that can run. If that task shares a stack that another task holds, it is moved to the stack's wait queue (state 0x22) and the scan continues. Returns 0 when nothing is ready. [high]
- **`0x08033318`** `resolve_task_id` (`sub_8033318`) — Checks a task id: 0 becomes the running task, out-of-range ids and non-task objects give error -18; otherwise returns the control block through the caller's pointer. [high]
- **`0x08033356`** `make_task_ready` (`sub_8033356`) — Sets state 2, appends the task to the ready queue of its priority and sets "dispatch needed" if that priority is not lower than the current one. [high]
- **`0x0803337C`** `kernel_int_priority_init` (`sub_803337C`) — From the NVIC priority grouping looks up the kernel lock level (BASEPRI, 0x2001345C) and the default interrupt priority, then writes that default into every NVIC priority byte that is still 0. Returns -17 for grouping 7. [high]
- **`0x080333F0`** `kernel_lock` (`sub_80333F0`) — Saves the old BASEPRI and raises it to the kernel level, marking the kernel as locked; pairs with `kernel_unlock`. [high]
- **`0x0803340E`** `kernel_unlock` (`sub_803340E`) — Clears the lock and restores BASEPRI; from task level with a dispatch pending it yields to the dispatcher first. The argument is the value returned to the caller of the service. [high]
- **`0x0803343A`** `kernel_mask_interrupts` (`sub_803343A`) — Switches BASEPRI between the kernel level (a1 = 1) and open (a1 = 0) around short list operations inside the dispatcher. [high]
- **`0x0803346C`** `timer_queue_link` (`sub_803346C`) — Links object a1 into the time-ordered list between two neighbours, updating the next/previous ids at control block +4/+5 and the list head at 0x20013464. [high]
- **`0x08033490`** `timer_queue_insert` (`sub_8033490`) — Computes wake time = now + delay, stores it with its epoch bit, then walks the timer list to the first later entry and links the object there. [high]
- **`0x080334FA`** `timer_entry_epoch_cmp` (`sub_80334FA`) — Helper of the insert loop: loads the control block of the next queue entry and compares its epoch bit (state bit 3) with the one of the new entry in r6; results return in flags and registers, which is why the C looks empty. [high]
- **`0x0803350C`** `timer_queue_remove` (`sub_803350C`) — Unlinks an object from the timer list by joining its previous and next entries (or updating the list head); used when a sleeping task is woken before its timeout. [high]
- **`0x08033536`** `timer_expire_head` (`sub_8033536`) — Handles the first timer entry when due. A task gets return code -50 and becomes ready (a plain delay returns normally). A cyclic handler that is active (state bit 0) is called with the kernel unlocked. It is re-inserted if it is active or phase-locked (attribute bit 2), always at scheduled time + period, so lateness does not accumulate. [high]
- **`0x080335EA`** `kernel_timer_tick` (`sub_80335EA`) — Consumes pending ticks: adds 2 ms to the 64-bit system time per tick and expires every queue head whose time and epoch have been reached. [high]
- **`0x08033646`** `isig_tim` (`sub_8033646`) — uITRON `isig_tim`: increments the pending tick count from the SysTick interrupt; returns -25 outside interrupt context and -43 when 255 ticks are waiting. [high]
- **`0x0803060C`** `memset_u8` (`sub_803060C`) — Replicates a byte into a 32-bit pattern and continues in the fill core (dst, length, value argument order). [high]
- **`0x08030614`** `memset_core` (`sub_8030614`) — Fills memory with a 32-bit pattern: aligns the destination, stores 16 bytes per loop, then finishes with 8, 4, 2 and 1 byte stores. [high]
- **`0x08030648`** `memzero` (`sub_8030648`) — Loads a zero pattern and falls into the fill core; the usual way of clearing local text buffers before drawing. [high]
- **`0x0803310C`** `bzero_wrapper` (`sub_803310C`) — Three-instruction wrapper that passes (dst, length, 0) to the second fill routine `sub_8040B54`; used to clear the display map and scroll arrays. [high]
- **`0x08030688`** `memcpy_u8` (`sub_8030688`) — Copies a3 bytes, choosing word or byte loops from the alignment of both pointers. Used everywhere, including the 952-byte display map copies. [high]
- **`0x080306FE`** `strcat` (`sub_80306FE`) — Appends string a2 to the end of a1 and returns a1. [high]
- **`0x0803071C`** `strlen` (`sub_803071C`) — String length with a word-at-a-time zero-byte test once aligned; also applied to Shift-JIS text, so it counts bytes. [high]
- **`0x080310E4`** `memcmp` (`sub_80310E4`) — Compares a3 bytes, by words when aligned, and returns 0 when equal, otherwise a negative or positive value for the first difference. [high]
