; ============================================================================
; Function: boot_isr_tramp_017
; Address:  0xFFFFC9DB - 0xFFFFC9F1 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBC4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_017:
  ; XREF IN: 0xFFFFFBC4(Code_Near_Jump)
  FFFFC9DB  6E15              pushm   r1-r5
  FFFFC9DD  6EEF              pushm   r14-r15
  FFFFC9DF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC9E5  EC45              mov.l   [r4], r5
  FFFFC9E7  AC5C              mov.l   44h[r5], r4
  FFFFC9E9  7F14              jsr     r4
  FFFFC9EB  6FEF              popm    r14-r15
  FFFFC9ED  6F15              popm    r1-r5
  FFFFC9EF  7F95              rte
