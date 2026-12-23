; ============================================================================
; Function: boot_isr_tramp_106
; Address:  0xFFFFD1CB - 0xFFFFD1E2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD28 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_106:
  ; XREF IN: 0xFFFFFD28(Code_Near_Jump)
  FFFFD1CB  6E15              pushm   r1-r5
  FFFFD1CD  6EEF              pushm   r14-r15
  FFFFD1CF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD1D5  EC45              mov.l   [r4], r5
  FFFFD1D7  ED546A            mov.l   1A8h[r5], r4
  FFFFD1DA  7F14              jsr     r4
  FFFFD1DC  6FEF              popm    r14-r15
  FFFFD1DE  6F15              popm    r1-r5
  FFFFD1E0  7F95              rte
