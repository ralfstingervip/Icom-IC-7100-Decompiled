; ============================================================================
; Function: boot_isr_tramp_215
; Address:  0xFFFFDB96 - 0xFFFFDBAD (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEDC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_215:
  ; XREF IN: 0xFFFFFEDC(Code_Near_Jump)
  FFFFDB96  6E15              pushm   r1-r5
  FFFFDB98  6EEF              pushm   r14-r15
  FFFFDB9A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDBA0  EC45              mov.l   [r4], r5
  FFFFDBA2  ED54D7            mov.l   35Ch[r5], r4
  FFFFDBA5  7F14              jsr     r4
  FFFFDBA7  6FEF              popm    r14-r15
  FFFFDBA9  6F15              popm    r1-r5
  FFFFDBAB  7F95              rte
