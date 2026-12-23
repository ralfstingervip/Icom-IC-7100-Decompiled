; ============================================================================
; Function: boot_isr_tramp_169
; Address:  0xFFFFD774 - 0xFFFFD78B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE24 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_169:
  ; XREF IN: 0xFFFFFE24(Code_Near_Jump)
  FFFFD774  6E15              pushm   r1-r5
  FFFFD776  6EEF              pushm   r14-r15
  FFFFD778  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD77E  EC45              mov.l   [r4], r5
  FFFFD780  ED54A9            mov.l   2A4h[r5], r4
  FFFFD783  7F14              jsr     r4
  FFFFD785  6FEF              popm    r14-r15
  FFFFD787  6F15              popm    r1-r5
  FFFFD789  7F95              rte
