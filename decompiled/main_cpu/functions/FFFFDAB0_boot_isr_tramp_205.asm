; ============================================================================
; Function: boot_isr_tramp_205
; Address:  0xFFFFDAB0 - 0xFFFFDAC7 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEB4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_205:
  ; XREF IN: 0xFFFFFEB4(Code_Near_Jump)
  FFFFDAB0  6E15              pushm   r1-r5
  FFFFDAB2  6EEF              pushm   r14-r15
  FFFFDAB4  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDABA  EC45              mov.l   [r4], r5
  FFFFDABC  ED54CD            mov.l   334h[r5], r4
  FFFFDABF  7F14              jsr     r4
  FFFFDAC1  6FEF              popm    r14-r15
  FFFFDAC3  6F15              popm    r1-r5
  FFFFDAC5  7F95              rte
