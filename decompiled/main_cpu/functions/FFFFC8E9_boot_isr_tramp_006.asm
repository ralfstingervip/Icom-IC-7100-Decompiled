; ============================================================================
; Function: boot_isr_tramp_006
; Address:  0xFFFFC8E9 - 0xFFFFC8FF (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB98 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_006:
  ; XREF IN: 0xFFFFFB98(Code_Near_Jump)
  FFFFC8E9  6E15              pushm   r1-r5
  FFFFC8EB  6EEF              pushm   r14-r15
  FFFFC8ED  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC8F3  EC45              mov.l   [r4], r5
  FFFFC8F5  A9D4              mov.l   18h[r5], r4
  FFFFC8F7  7F14              jsr     r4
  FFFFC8F9  6FEF              popm    r14-r15
  FFFFC8FB  6F15              popm    r1-r5
  FFFFC8FD  7F95              rte
