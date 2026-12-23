; ============================================================================
; Function: boot_isr_tramp_188
; Address:  0xFFFFD929 - 0xFFFFD940 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE70 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_188:
  ; XREF IN: 0xFFFFFE70(Code_Near_Jump)
  FFFFD929  6E15              pushm   r1-r5
  FFFFD92B  6EEF              pushm   r14-r15
  FFFFD92D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD933  EC45              mov.l   [r4], r5
  FFFFD935  ED54BC            mov.l   2F0h[r5], r4
  FFFFD938  7F14              jsr     r4
  FFFFD93A  6FEF              popm    r14-r15
  FFFFD93C  6F15              popm    r1-r5
  FFFFD93E  7F95              rte
