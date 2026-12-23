; ============================================================================
; Function: boot_isr_tramp_249
; Address:  0xFFFFDEA4 - 0xFFFFDEBB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF64 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_249:
  ; XREF IN: 0xFFFFFF64(Code_Near_Jump)
  FFFFDEA4  6E15              pushm   r1-r5
  FFFFDEA6  6EEF              pushm   r14-r15
  FFFFDEA8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDEAE  EC45              mov.l   [r4], r5
  FFFFDEB0  ED54F9            mov.l   3E4h[r5], r4
  FFFFDEB3  7F14              jsr     r4
  FFFFDEB5  6FEF              popm    r14-r15
  FFFFDEB7  6F15              popm    r1-r5
  FFFFDEB9  7F95              rte
