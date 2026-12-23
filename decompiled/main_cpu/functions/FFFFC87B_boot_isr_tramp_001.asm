; ============================================================================
; Function: boot_isr_tramp_001
; Address:  0xFFFFC87B - 0xFFFFC891 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB84 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_001:
  ; XREF IN: 0xFFFFFB84(Code_Near_Jump)
  FFFFC87B  6E15              pushm   r1-r5
  FFFFC87D  6EEF              pushm   r14-r15
  FFFFC87F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC885  EC45              mov.l   [r4], r5
  FFFFC887  A85C              mov.l   4[r5], r4
  FFFFC889  7F14              jsr     r4
  FFFFC88B  6FEF              popm    r14-r15
  FFFFC88D  6F15              popm    r1-r5
  FFFFC88F  7F95              rte
