; ============================================================================
; Function: boot_isr_tramp_152
; Address:  0xFFFFD5ED - 0xFFFFD604 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDE0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_152:
  ; XREF IN: 0xFFFFFDE0(Code_Near_Jump)
  FFFFD5ED  6E15              pushm   r1-r5
  FFFFD5EF  6EEF              pushm   r14-r15
  FFFFD5F1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD5F7  EC45              mov.l   [r4], r5
  FFFFD5F9  ED5498            mov.l   260h[r5], r4
  FFFFD5FC  7F14              jsr     r4
  FFFFD5FE  6FEF              popm    r14-r15
  FFFFD600  6F15              popm    r1-r5
  FFFFD602  7F95              rte
