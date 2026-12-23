; ============================================================================
; Function: boot_isr_tramp_210
; Address:  0xFFFFDB23 - 0xFFFFDB3A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEC8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_210:
  ; XREF IN: 0xFFFFFEC8(Code_Near_Jump)
  FFFFDB23  6E15              pushm   r1-r5
  FFFFDB25  6EEF              pushm   r14-r15
  FFFFDB27  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDB2D  EC45              mov.l   [r4], r5
  FFFFDB2F  ED54D2            mov.l   348h[r5], r4
  FFFFDB32  7F14              jsr     r4
  FFFFDB34  6FEF              popm    r14-r15
  FFFFDB36  6F15              popm    r1-r5
  FFFFDB38  7F95              rte
