; ============================================================================
; Function: boot_isr_tramp_244
; Address:  0xFFFFDE31 - 0xFFFFDE48 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF50 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_244:
  ; XREF IN: 0xFFFFFF50(Code_Near_Jump)
  FFFFDE31  6E15              pushm   r1-r5
  FFFFDE33  6EEF              pushm   r14-r15
  FFFFDE35  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE3B  EC45              mov.l   [r4], r5
  FFFFDE3D  ED54F4            mov.l   3D0h[r5], r4
  FFFFDE40  7F14              jsr     r4
  FFFFDE42  6FEF              popm    r14-r15
  FFFFDE44  6F15              popm    r1-r5
  FFFFDE46  7F95              rte
