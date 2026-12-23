; ============================================================================
; Function: boot_isr_tramp_206
; Address:  0xFFFFDAC7 - 0xFFFFDADE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEB8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_206:
  ; XREF IN: 0xFFFFFEB8(Code_Near_Jump)
  FFFFDAC7  6E15              pushm   r1-r5
  FFFFDAC9  6EEF              pushm   r14-r15
  FFFFDACB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDAD1  EC45              mov.l   [r4], r5
  FFFFDAD3  ED54CE            mov.l   338h[r5], r4
  FFFFDAD6  7F14              jsr     r4
  FFFFDAD8  6FEF              popm    r14-r15
  FFFFDADA  6F15              popm    r1-r5
  FFFFDADC  7F95              rte
