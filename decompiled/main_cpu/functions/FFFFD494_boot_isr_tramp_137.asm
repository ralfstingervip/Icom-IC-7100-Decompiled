; ============================================================================
; Function: boot_isr_tramp_137
; Address:  0xFFFFD494 - 0xFFFFD4AB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDA4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_137:
  ; XREF IN: 0xFFFFFDA4(Code_Near_Jump)
  FFFFD494  6E15              pushm   r1-r5
  FFFFD496  6EEF              pushm   r14-r15
  FFFFD498  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD49E  EC45              mov.l   [r4], r5
  FFFFD4A0  ED5489            mov.l   224h[r5], r4
  FFFFD4A3  7F14              jsr     r4
  FFFFD4A5  6FEF              popm    r14-r15
  FFFFD4A7  6F15              popm    r1-r5
  FFFFD4A9  7F95              rte
