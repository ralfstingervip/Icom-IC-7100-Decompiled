; ============================================================================
; Function: boot_isr_tramp_150
; Address:  0xFFFFD5BF - 0xFFFFD5D6 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDD8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_150:
  ; XREF IN: 0xFFFFFDD8(Code_Near_Jump)
  FFFFD5BF  6E15              pushm   r1-r5
  FFFFD5C1  6EEF              pushm   r14-r15
  FFFFD5C3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD5C9  EC45              mov.l   [r4], r5
  FFFFD5CB  ED5496            mov.l   258h[r5], r4
  FFFFD5CE  7F14              jsr     r4
  FFFFD5D0  6FEF              popm    r14-r15
  FFFFD5D2  6F15              popm    r1-r5
  FFFFD5D4  7F95              rte
