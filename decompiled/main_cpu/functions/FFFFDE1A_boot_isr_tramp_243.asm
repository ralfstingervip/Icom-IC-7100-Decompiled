; ============================================================================
; Function: boot_isr_tramp_243
; Address:  0xFFFFDE1A - 0xFFFFDE31 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF4C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_243:
  ; XREF IN: 0xFFFFFF4C(Code_Near_Jump)
  FFFFDE1A  6E15              pushm   r1-r5
  FFFFDE1C  6EEF              pushm   r14-r15
  FFFFDE1E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE24  EC45              mov.l   [r4], r5
  FFFFDE26  ED54F3            mov.l   3CCh[r5], r4
  FFFFDE29  7F14              jsr     r4
  FFFFDE2B  6FEF              popm    r14-r15
  FFFFDE2D  6F15              popm    r1-r5
  FFFFDE2F  7F95              rte
