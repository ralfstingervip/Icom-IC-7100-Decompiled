; ============================================================================
; Function: boot_isr_tramp_027
; Address:  0xFFFFCAB7 - 0xFFFFCACD (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBEC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_027:
  ; XREF IN: 0xFFFFFBEC(Code_Near_Jump)
  FFFFCAB7  6E15              pushm   r1-r5
  FFFFCAB9  6EEF              pushm   r14-r15
  FFFFCABB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCAC1  EC45              mov.l   [r4], r5
  FFFFCAC3  AEDC              mov.l   6Ch[r5], r4
  FFFFCAC5  7F14              jsr     r4
  FFFFCAC7  6FEF              popm    r14-r15
  FFFFCAC9  6F15              popm    r1-r5
  FFFFCACB  7F95              rte
