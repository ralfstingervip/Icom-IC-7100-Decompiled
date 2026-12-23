; ============================================================================
; Function: boot_isr_tramp_248
; Address:  0xFFFFDE8D - 0xFFFFDEA4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF60 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_248:
  ; XREF IN: 0xFFFFFF60(Code_Near_Jump)
  FFFFDE8D  6E15              pushm   r1-r5
  FFFFDE8F  6EEF              pushm   r14-r15
  FFFFDE91  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE97  EC45              mov.l   [r4], r5
  FFFFDE99  ED54F8            mov.l   3E0h[r5], r4
  FFFFDE9C  7F14              jsr     r4
  FFFFDE9E  6FEF              popm    r14-r15
  FFFFDEA0  6F15              popm    r1-r5
  FFFFDEA2  7F95              rte
