; ============================================================================
; Function: boot_isr_tramp_018
; Address:  0xFFFFC9F1 - 0xFFFFCA07 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBC8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_018:
  ; XREF IN: 0xFFFFFBC8(Code_Near_Jump)
  FFFFC9F1  6E15              pushm   r1-r5
  FFFFC9F3  6EEF              pushm   r14-r15
  FFFFC9F5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC9FB  EC45              mov.l   [r4], r5
  FFFFC9FD  ACD4              mov.l   48h[r5], r4
  FFFFC9FF  7F14              jsr     r4
  FFFFCA01  6FEF              popm    r14-r15
  FFFFCA03  6F15              popm    r1-r5
  FFFFCA05  7F95              rte
