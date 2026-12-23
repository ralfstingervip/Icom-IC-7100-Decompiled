; ============================================================================
; Function: boot_isr_tramp_026
; Address:  0xFFFFCAA1 - 0xFFFFCAB7 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBE8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_026:
  ; XREF IN: 0xFFFFFBE8(Code_Near_Jump)
  FFFFCAA1  6E15              pushm   r1-r5
  FFFFCAA3  6EEF              pushm   r14-r15
  FFFFCAA5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCAAB  EC45              mov.l   [r4], r5
  FFFFCAAD  AED4              mov.l   68h[r5], r4
  FFFFCAAF  7F14              jsr     r4
  FFFFCAB1  6FEF              popm    r14-r15
  FFFFCAB3  6F15              popm    r1-r5
  FFFFCAB5  7F95              rte
