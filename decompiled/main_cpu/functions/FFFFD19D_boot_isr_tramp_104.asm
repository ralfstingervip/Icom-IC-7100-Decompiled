; ============================================================================
; Function: boot_isr_tramp_104
; Address:  0xFFFFD19D - 0xFFFFD1B4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD20 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_104:
  ; XREF IN: 0xFFFFFD20(Code_Near_Jump)
  FFFFD19D  6E15              pushm   r1-r5
  FFFFD19F  6EEF              pushm   r14-r15
  FFFFD1A1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD1A7  EC45              mov.l   [r4], r5
  FFFFD1A9  ED5468            mov.l   1A0h[r5], r4
  FFFFD1AC  7F14              jsr     r4
  FFFFD1AE  6FEF              popm    r14-r15
  FFFFD1B0  6F15              popm    r1-r5
  FFFFD1B2  7F95              rte
