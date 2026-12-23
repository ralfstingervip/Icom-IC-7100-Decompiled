; ============================================================================
; Function: boot_isr_tramp_203
; Address:  0xFFFFDA82 - 0xFFFFDA99 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEAC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_203:
  ; XREF IN: 0xFFFFFEAC(Code_Near_Jump)
  FFFFDA82  6E15              pushm   r1-r5
  FFFFDA84  6EEF              pushm   r14-r15
  FFFFDA86  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA8C  EC45              mov.l   [r4], r5
  FFFFDA8E  ED54CB            mov.l   32Ch[r5], r4
  FFFFDA91  7F14              jsr     r4
  FFFFDA93  6FEF              popm    r14-r15
  FFFFDA95  6F15              popm    r1-r5
  FFFFDA97  7F95              rte
