; ============================================================================
; Function: boot_isr_tramp_217
; Address:  0xFFFFDBC4 - 0xFFFFDBDB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEE4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_217:
  ; XREF IN: 0xFFFFFEE4(Code_Near_Jump)
  FFFFDBC4  6E15              pushm   r1-r5
  FFFFDBC6  6EEF              pushm   r14-r15
  FFFFDBC8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDBCE  EC45              mov.l   [r4], r5
  FFFFDBD0  ED54D9            mov.l   364h[r5], r4
  FFFFDBD3  7F14              jsr     r4
  FFFFDBD5  6FEF              popm    r14-r15
  FFFFDBD7  6F15              popm    r1-r5
  FFFFDBD9  7F95              rte
