; ============================================================================
; Function: boot_isr_tramp_011
; Address:  0xFFFFC957 - 0xFFFFC96D (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBAC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_011:
  ; XREF IN: 0xFFFFFBAC(Code_Near_Jump)
  FFFFC957  6E15              pushm   r1-r5
  FFFFC959  6EEF              pushm   r14-r15
  FFFFC95B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC961  EC45              mov.l   [r4], r5
  FFFFC963  AADC              mov.l   2Ch[r5], r4
  FFFFC965  7F14              jsr     r4
  FFFFC967  6FEF              popm    r14-r15
  FFFFC969  6F15              popm    r1-r5
  FFFFC96B  7F95              rte
