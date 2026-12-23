; ============================================================================
; Function: boot_isr_tramp_094
; Address:  0xFFFFD0B7 - 0xFFFFD0CE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCF8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_094:
  ; XREF IN: 0xFFFFFCF8(Code_Near_Jump)
  FFFFD0B7  6E15              pushm   r1-r5
  FFFFD0B9  6EEF              pushm   r14-r15
  FFFFD0BB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD0C1  EC45              mov.l   [r4], r5
  FFFFD0C3  ED545E            mov.l   178h[r5], r4
  FFFFD0C6  7F14              jsr     r4
  FFFFD0C8  6FEF              popm    r14-r15
  FFFFD0CA  6F15              popm    r1-r5
  FFFFD0CC  7F95              rte
