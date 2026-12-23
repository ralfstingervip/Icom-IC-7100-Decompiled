; ============================================================================
; Function: boot_isr_tramp_132
; Address:  0xFFFFD421 - 0xFFFFD438 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD90 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_132:
  ; XREF IN: 0xFFFFFD90(Code_Near_Jump)
  FFFFD421  6E15              pushm   r1-r5
  FFFFD423  6EEF              pushm   r14-r15
  FFFFD425  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD42B  EC45              mov.l   [r4], r5
  FFFFD42D  ED5484            mov.l   210h[r5], r4
  FFFFD430  7F14              jsr     r4
  FFFFD432  6FEF              popm    r14-r15
  FFFFD434  6F15              popm    r1-r5
  FFFFD436  7F95              rte
