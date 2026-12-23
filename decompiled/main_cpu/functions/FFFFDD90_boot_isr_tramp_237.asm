; ============================================================================
; Function: boot_isr_tramp_237
; Address:  0xFFFFDD90 - 0xFFFFDDA7 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF34 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_237:
  ; XREF IN: 0xFFFFFF34(Code_Near_Jump)
  FFFFDD90  6E15              pushm   r1-r5
  FFFFDD92  6EEF              pushm   r14-r15
  FFFFDD94  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD9A  EC45              mov.l   [r4], r5
  FFFFDD9C  ED54ED            mov.l   3B4h[r5], r4
  FFFFDD9F  7F14              jsr     r4
  FFFFDDA1  6FEF              popm    r14-r15
  FFFFDDA3  6F15              popm    r1-r5
  FFFFDDA5  7F95              rte
