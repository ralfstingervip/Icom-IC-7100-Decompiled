; ============================================================================
; Function: boot_isr_tramp_151
; Address:  0xFFFFD5D6 - 0xFFFFD5ED (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDDC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_151:
  ; XREF IN: 0xFFFFFDDC(Code_Near_Jump)
  FFFFD5D6  6E15              pushm   r1-r5
  FFFFD5D8  6EEF              pushm   r14-r15
  FFFFD5DA  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD5E0  EC45              mov.l   [r4], r5
  FFFFD5E2  ED5497            mov.l   25Ch[r5], r4
  FFFFD5E5  7F14              jsr     r4
  FFFFD5E7  6FEF              popm    r14-r15
  FFFFD5E9  6F15              popm    r1-r5
  FFFFD5EB  7F95              rte
