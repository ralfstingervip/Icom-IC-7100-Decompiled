; ============================================================================
; Function: boot_isr_tramp_216
; Address:  0xFFFFDBAD - 0xFFFFDBC4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEE0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_216:
  ; XREF IN: 0xFFFFFEE0(Code_Near_Jump)
  FFFFDBAD  6E15              pushm   r1-r5
  FFFFDBAF  6EEF              pushm   r14-r15
  FFFFDBB1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDBB7  EC45              mov.l   [r4], r5
  FFFFDBB9  ED54D8            mov.l   360h[r5], r4
  FFFFDBBC  7F14              jsr     r4
  FFFFDBBE  6FEF              popm    r14-r15
  FFFFDBC0  6F15              popm    r1-r5
  FFFFDBC2  7F95              rte
