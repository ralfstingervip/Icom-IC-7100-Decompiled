; ============================================================================
; Function: boot_isr_tramp_241
; Address:  0xFFFFDDEC - 0xFFFFDE03 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF44 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_241:
  ; XREF IN: 0xFFFFFF44(Code_Near_Jump)
  FFFFDDEC  6E15              pushm   r1-r5
  FFFFDDEE  6EEF              pushm   r14-r15
  FFFFDDF0  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDDF6  EC45              mov.l   [r4], r5
  FFFFDDF8  ED54F1            mov.l   3C4h[r5], r4
  FFFFDDFB  7F14              jsr     r4
  FFFFDDFD  6FEF              popm    r14-r15
  FFFFDDFF  6F15              popm    r1-r5
  FFFFDE01  7F95              rte
