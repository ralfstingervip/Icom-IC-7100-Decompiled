; ============================================================================
; Function: boot_isr_tramp_218
; Address:  0xFFFFDBDB - 0xFFFFDBF2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEE8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_218:
  ; XREF IN: 0xFFFFFEE8(Code_Near_Jump)
  FFFFDBDB  6E15              pushm   r1-r5
  FFFFDBDD  6EEF              pushm   r14-r15
  FFFFDBDF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDBE5  EC45              mov.l   [r4], r5
  FFFFDBE7  ED54DA            mov.l   368h[r5], r4
  FFFFDBEA  7F14              jsr     r4
  FFFFDBEC  6FEF              popm    r14-r15
  FFFFDBEE  6F15              popm    r1-r5
  FFFFDBF0  7F95              rte
