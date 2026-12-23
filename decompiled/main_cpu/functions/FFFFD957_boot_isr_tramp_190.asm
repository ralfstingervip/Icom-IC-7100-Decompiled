; ============================================================================
; Function: boot_isr_tramp_190
; Address:  0xFFFFD957 - 0xFFFFD96E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE78 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_190:
  ; XREF IN: 0xFFFFFE78(Code_Near_Jump)
  FFFFD957  6E15              pushm   r1-r5
  FFFFD959  6EEF              pushm   r14-r15
  FFFFD95B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD961  EC45              mov.l   [r4], r5
  FFFFD963  ED54BE            mov.l   2F8h[r5], r4
  FFFFD966  7F14              jsr     r4
  FFFFD968  6FEF              popm    r14-r15
  FFFFD96A  6F15              popm    r1-r5
  FFFFD96C  7F95              rte
