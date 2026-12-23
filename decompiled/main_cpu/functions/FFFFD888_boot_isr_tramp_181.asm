; ============================================================================
; Function: boot_isr_tramp_181
; Address:  0xFFFFD888 - 0xFFFFD89F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE54 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_181:
  ; XREF IN: 0xFFFFFE54(Code_Near_Jump)
  FFFFD888  6E15              pushm   r1-r5
  FFFFD88A  6EEF              pushm   r14-r15
  FFFFD88C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD892  EC45              mov.l   [r4], r5
  FFFFD894  ED54B5            mov.l   2D4h[r5], r4
  FFFFD897  7F14              jsr     r4
  FFFFD899  6FEF              popm    r14-r15
  FFFFD89B  6F15              popm    r1-r5
  FFFFD89D  7F95              rte
