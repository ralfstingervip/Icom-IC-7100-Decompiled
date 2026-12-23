; ============================================================================
; Function: boot_isr_tramp_233
; Address:  0xFFFFDD34 - 0xFFFFDD4B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF24 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_233:
  ; XREF IN: 0xFFFFFF24(Code_Near_Jump)
  FFFFDD34  6E15              pushm   r1-r5
  FFFFDD36  6EEF              pushm   r14-r15
  FFFFDD38  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD3E  EC45              mov.l   [r4], r5
  FFFFDD40  ED54E9            mov.l   3A4h[r5], r4
  FFFFDD43  7F14              jsr     r4
  FFFFDD45  6FEF              popm    r14-r15
  FFFFDD47  6F15              popm    r1-r5
  FFFFDD49  7F95              rte
