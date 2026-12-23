; ============================================================================
; Function: boot_isr_tramp_175
; Address:  0xFFFFD7FE - 0xFFFFD815 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE3C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_175:
  ; XREF IN: 0xFFFFFE3C(Code_Near_Jump)
  FFFFD7FE  6E15              pushm   r1-r5
  FFFFD800  6EEF              pushm   r14-r15
  FFFFD802  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD808  EC45              mov.l   [r4], r5
  FFFFD80A  ED54AF            mov.l   2BCh[r5], r4
  FFFFD80D  7F14              jsr     r4
  FFFFD80F  6FEF              popm    r14-r15
  FFFFD811  6F15              popm    r1-r5
  FFFFD813  7F95              rte
