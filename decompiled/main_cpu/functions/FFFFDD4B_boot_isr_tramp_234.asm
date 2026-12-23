; ============================================================================
; Function: boot_isr_tramp_234
; Address:  0xFFFFDD4B - 0xFFFFDD62 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF28 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_234:
  ; XREF IN: 0xFFFFFF28(Code_Near_Jump)
  FFFFDD4B  6E15              pushm   r1-r5
  FFFFDD4D  6EEF              pushm   r14-r15
  FFFFDD4F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD55  EC45              mov.l   [r4], r5
  FFFFDD57  ED54EA            mov.l   3A8h[r5], r4
  FFFFDD5A  7F14              jsr     r4
  FFFFDD5C  6FEF              popm    r14-r15
  FFFFDD5E  6F15              popm    r1-r5
  FFFFDD60  7F95              rte
