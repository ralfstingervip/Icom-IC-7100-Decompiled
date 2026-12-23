; ============================================================================
; Function: boot_isr_tramp_246
; Address:  0xFFFFDE5F - 0xFFFFDE76 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF58 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_246:
  ; XREF IN: 0xFFFFFF58(Code_Near_Jump)
  FFFFDE5F  6E15              pushm   r1-r5
  FFFFDE61  6EEF              pushm   r14-r15
  FFFFDE63  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE69  EC45              mov.l   [r4], r5
  FFFFDE6B  ED54F6            mov.l   3D8h[r5], r4
  FFFFDE6E  7F14              jsr     r4
  FFFFDE70  6FEF              popm    r14-r15
  FFFFDE72  6F15              popm    r1-r5
  FFFFDE74  7F95              rte
