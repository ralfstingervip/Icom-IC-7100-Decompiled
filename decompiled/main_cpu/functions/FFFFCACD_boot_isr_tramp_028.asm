; ============================================================================
; Function: boot_isr_tramp_028
; Address:  0xFFFFCACD - 0xFFFFCAE3 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBF0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_028:
  ; XREF IN: 0xFFFFFBF0(Code_Near_Jump)
  FFFFCACD  6E15              pushm   r1-r5
  FFFFCACF  6EEF              pushm   r14-r15
  FFFFCAD1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCAD7  EC45              mov.l   [r4], r5
  FFFFCAD9  AF54              mov.l   70h[r5], r4
  FFFFCADB  7F14              jsr     r4
  FFFFCADD  6FEF              popm    r14-r15
  FFFFCADF  6F15              popm    r1-r5
  FFFFCAE1  7F95              rte
