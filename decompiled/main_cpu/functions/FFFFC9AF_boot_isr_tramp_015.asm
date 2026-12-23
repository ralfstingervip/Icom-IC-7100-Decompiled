; ============================================================================
; Function: boot_isr_tramp_015
; Address:  0xFFFFC9AF - 0xFFFFC9C5 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBBC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_015:
  ; XREF IN: 0xFFFFFBBC(Code_Near_Jump)
  FFFFC9AF  6E15              pushm   r1-r5
  FFFFC9B1  6EEF              pushm   r14-r15
  FFFFC9B3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC9B9  EC45              mov.l   [r4], r5
  FFFFC9BB  ABDC              mov.l   3Ch[r5], r4
  FFFFC9BD  7F14              jsr     r4
  FFFFC9BF  6FEF              popm    r14-r15
  FFFFC9C1  6F15              popm    r1-r5
  FFFFC9C3  7F95              rte
