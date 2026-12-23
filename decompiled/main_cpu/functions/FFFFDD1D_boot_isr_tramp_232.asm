; ============================================================================
; Function: boot_isr_tramp_232
; Address:  0xFFFFDD1D - 0xFFFFDD34 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF20 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_232:
  ; XREF IN: 0xFFFFFF20(Code_Near_Jump)
  FFFFDD1D  6E15              pushm   r1-r5
  FFFFDD1F  6EEF              pushm   r14-r15
  FFFFDD21  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD27  EC45              mov.l   [r4], r5
  FFFFDD29  ED54E8            mov.l   3A0h[r5], r4
  FFFFDD2C  7F14              jsr     r4
  FFFFDD2E  6FEF              popm    r14-r15
  FFFFDD30  6F15              popm    r1-r5
  FFFFDD32  7F95              rte
