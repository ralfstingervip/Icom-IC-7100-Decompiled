; ============================================================================
; Function: boot_isr_tramp_148
; Address:  0xFFFFD591 - 0xFFFFD5A8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDD0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_148:
  ; XREF IN: 0xFFFFFDD0(Code_Near_Jump)
  FFFFD591  6E15              pushm   r1-r5
  FFFFD593  6EEF              pushm   r14-r15
  FFFFD595  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD59B  EC45              mov.l   [r4], r5
  FFFFD59D  ED5494            mov.l   250h[r5], r4
  FFFFD5A0  7F14              jsr     r4
  FFFFD5A2  6FEF              popm    r14-r15
  FFFFD5A4  6F15              popm    r1-r5
  FFFFD5A6  7F95              rte
