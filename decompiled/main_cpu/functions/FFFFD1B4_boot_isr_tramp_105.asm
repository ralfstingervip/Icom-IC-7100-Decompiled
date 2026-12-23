; ============================================================================
; Function: boot_isr_tramp_105
; Address:  0xFFFFD1B4 - 0xFFFFD1CB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD24 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_105:
  ; XREF IN: 0xFFFFFD24(Code_Near_Jump)
  FFFFD1B4  6E15              pushm   r1-r5
  FFFFD1B6  6EEF              pushm   r14-r15
  FFFFD1B8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD1BE  EC45              mov.l   [r4], r5
  FFFFD1C0  ED5469            mov.l   1A4h[r5], r4
  FFFFD1C3  7F14              jsr     r4
  FFFFD1C5  6FEF              popm    r14-r15
  FFFFD1C7  6F15              popm    r1-r5
  FFFFD1C9  7F95              rte
