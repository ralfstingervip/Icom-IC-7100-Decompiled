; ============================================================================
; Function: boot_isr_tramp_003
; Address:  0xFFFFC8A7 - 0xFFFFC8BD (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB8C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_003:
  ; XREF IN: 0xFFFFFB8C(Code_Near_Jump)
  FFFFC8A7  6E15              pushm   r1-r5
  FFFFC8A9  6EEF              pushm   r14-r15
  FFFFC8AB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC8B1  EC45              mov.l   [r4], r5
  FFFFC8B3  A8DC              mov.l   0Ch[r5], r4
  FFFFC8B5  7F14              jsr     r4
  FFFFC8B7  6FEF              popm    r14-r15
  FFFFC8B9  6F15              popm    r1-r5
  FFFFC8BB  7F95              rte
