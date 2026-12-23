; ============================================================================
; Function: boot_isr_tramp_036
; Address:  0xFFFFCB81 - 0xFFFFCB98 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC10 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_036:
  ; XREF IN: 0xFFFFFC10(Code_Near_Jump)
  FFFFCB81  6E15              pushm   r1-r5
  FFFFCB83  6EEF              pushm   r14-r15
  FFFFCB85  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB8B  EC45              mov.l   [r4], r5
  FFFFCB8D  ED5424            mov.l   90h[r5], r4
  FFFFCB90  7F14              jsr     r4
  FFFFCB92  6FEF              popm    r14-r15
  FFFFCB94  6F15              popm    r1-r5
  FFFFCB96  7F95              rte
