; ============================================================================
; Function: boot_isr_tramp_189
; Address:  0xFFFFD940 - 0xFFFFD957 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE74 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_189:
  ; XREF IN: 0xFFFFFE74(Code_Near_Jump)
  FFFFD940  6E15              pushm   r1-r5
  FFFFD942  6EEF              pushm   r14-r15
  FFFFD944  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD94A  EC45              mov.l   [r4], r5
  FFFFD94C  ED54BD            mov.l   2F4h[r5], r4
  FFFFD94F  7F14              jsr     r4
  FFFFD951  6FEF              popm    r14-r15
  FFFFD953  6F15              popm    r1-r5
  FFFFD955  7F95              rte
