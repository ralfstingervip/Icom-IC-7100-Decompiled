; ============================================================================
; Function: boot_isr_tramp_008
; Address:  0xFFFFC915 - 0xFFFFC92B (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBA0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_008:
  ; XREF IN: 0xFFFFFBA0(Code_Near_Jump)
  FFFFC915  6E15              pushm   r1-r5
  FFFFC917  6EEF              pushm   r14-r15
  FFFFC919  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC91F  EC45              mov.l   [r4], r5
  FFFFC921  AA54              mov.l   20h[r5], r4
  FFFFC923  7F14              jsr     r4
  FFFFC925  6FEF              popm    r14-r15
  FFFFC927  6F15              popm    r1-r5
  FFFFC929  7F95              rte
