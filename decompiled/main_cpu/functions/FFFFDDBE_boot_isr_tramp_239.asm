; ============================================================================
; Function: boot_isr_tramp_239
; Address:  0xFFFFDDBE - 0xFFFFDDD5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF3C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_239:
  ; XREF IN: 0xFFFFFF3C(Code_Near_Jump)
  FFFFDDBE  6E15              pushm   r1-r5
  FFFFDDC0  6EEF              pushm   r14-r15
  FFFFDDC2  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDDC8  EC45              mov.l   [r4], r5
  FFFFDDCA  ED54EF            mov.l   3BCh[r5], r4
  FFFFDDCD  7F14              jsr     r4
  FFFFDDCF  6FEF              popm    r14-r15
  FFFFDDD1  6F15              popm    r1-r5
  FFFFDDD3  7F95              rte
