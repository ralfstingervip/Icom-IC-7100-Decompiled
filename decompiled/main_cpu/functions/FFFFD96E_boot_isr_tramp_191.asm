; ============================================================================
; Function: boot_isr_tramp_191
; Address:  0xFFFFD96E - 0xFFFFD985 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE7C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_191:
  ; XREF IN: 0xFFFFFE7C(Code_Near_Jump)
  FFFFD96E  6E15              pushm   r1-r5
  FFFFD970  6EEF              pushm   r14-r15
  FFFFD972  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD978  EC45              mov.l   [r4], r5
  FFFFD97A  ED54BF            mov.l   2FCh[r5], r4
  FFFFD97D  7F14              jsr     r4
  FFFFD97F  6FEF              popm    r14-r15
  FFFFD981  6F15              popm    r1-r5
  FFFFD983  7F95              rte
