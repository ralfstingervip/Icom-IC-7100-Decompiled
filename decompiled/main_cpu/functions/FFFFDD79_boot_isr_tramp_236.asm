; ============================================================================
; Function: boot_isr_tramp_236
; Address:  0xFFFFDD79 - 0xFFFFDD90 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF30 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_236:
  ; XREF IN: 0xFFFFFF30(Code_Near_Jump)
  FFFFDD79  6E15              pushm   r1-r5
  FFFFDD7B  6EEF              pushm   r14-r15
  FFFFDD7D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD83  EC45              mov.l   [r4], r5
  FFFFDD85  ED54EC            mov.l   3B0h[r5], r4
  FFFFDD88  7F14              jsr     r4
  FFFFDD8A  6FEF              popm    r14-r15
  FFFFDD8C  6F15              popm    r1-r5
  FFFFDD8E  7F95              rte
