; ============================================================================
; Function: boot_isr_tramp_096
; Address:  0xFFFFD0E5 - 0xFFFFD0FC (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD00 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_096:
  ; XREF IN: 0xFFFFFD00(Code_Near_Jump)
  FFFFD0E5  6E15              pushm   r1-r5
  FFFFD0E7  6EEF              pushm   r14-r15
  FFFFD0E9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD0EF  EC45              mov.l   [r4], r5
  FFFFD0F1  ED5460            mov.l   180h[r5], r4
  FFFFD0F4  7F14              jsr     r4
  FFFFD0F6  6FEF              popm    r14-r15
  FFFFD0F8  6F15              popm    r1-r5
  FFFFD0FA  7F95              rte
