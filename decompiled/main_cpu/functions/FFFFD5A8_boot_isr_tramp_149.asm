; ============================================================================
; Function: boot_isr_tramp_149
; Address:  0xFFFFD5A8 - 0xFFFFD5BF (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDD4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_149:
  ; XREF IN: 0xFFFFFDD4(Code_Near_Jump)
  FFFFD5A8  6E15              pushm   r1-r5
  FFFFD5AA  6EEF              pushm   r14-r15
  FFFFD5AC  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD5B2  EC45              mov.l   [r4], r5
  FFFFD5B4  ED5495            mov.l   254h[r5], r4
  FFFFD5B7  7F14              jsr     r4
  FFFFD5B9  6FEF              popm    r14-r15
  FFFFD5BB  6F15              popm    r1-r5
  FFFFD5BD  7F95              rte
