; ============================================================================
; Function: boot_isr_tramp_119
; Address:  0xFFFFD2F6 - 0xFFFFD30D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD5C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_119:
  ; XREF IN: 0xFFFFFD5C(Code_Near_Jump)
  FFFFD2F6  6E15              pushm   r1-r5
  FFFFD2F8  6EEF              pushm   r14-r15
  FFFFD2FA  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD300  EC45              mov.l   [r4], r5
  FFFFD302  ED5477            mov.l   1DCh[r5], r4
  FFFFD305  7F14              jsr     r4
  FFFFD307  6FEF              popm    r14-r15
  FFFFD309  6F15              popm    r1-r5
  FFFFD30B  7F95              rte
