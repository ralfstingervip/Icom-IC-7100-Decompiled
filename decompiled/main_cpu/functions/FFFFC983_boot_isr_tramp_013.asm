; ============================================================================
; Function: boot_isr_tramp_013
; Address:  0xFFFFC983 - 0xFFFFC999 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBB4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_013:
  ; XREF IN: 0xFFFFFBB4(Code_Near_Jump)
  FFFFC983  6E15              pushm   r1-r5
  FFFFC985  6EEF              pushm   r14-r15
  FFFFC987  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC98D  EC45              mov.l   [r4], r5
  FFFFC98F  AB5C              mov.l   34h[r5], r4
  FFFFC991  7F14              jsr     r4
  FFFFC993  6FEF              popm    r14-r15
  FFFFC995  6F15              popm    r1-r5
  FFFFC997  7F95              rte
