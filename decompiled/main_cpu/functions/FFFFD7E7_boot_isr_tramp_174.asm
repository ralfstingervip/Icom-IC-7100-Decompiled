; ============================================================================
; Function: boot_isr_tramp_174
; Address:  0xFFFFD7E7 - 0xFFFFD7FE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE38 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_174:
  ; XREF IN: 0xFFFFFE38(Code_Near_Jump)
  FFFFD7E7  6E15              pushm   r1-r5
  FFFFD7E9  6EEF              pushm   r14-r15
  FFFFD7EB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD7F1  EC45              mov.l   [r4], r5
  FFFFD7F3  ED54AE            mov.l   2B8h[r5], r4
  FFFFD7F6  7F14              jsr     r4
  FFFFD7F8  6FEF              popm    r14-r15
  FFFFD7FA  6F15              popm    r1-r5
  FFFFD7FC  7F95              rte
