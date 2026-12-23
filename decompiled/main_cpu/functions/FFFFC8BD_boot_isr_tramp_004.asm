; ============================================================================
; Function: boot_isr_tramp_004
; Address:  0xFFFFC8BD - 0xFFFFC8D3 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB90 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_004:
  ; XREF IN: 0xFFFFFB90(Code_Near_Jump)
  FFFFC8BD  6E15              pushm   r1-r5
  FFFFC8BF  6EEF              pushm   r14-r15
  FFFFC8C1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC8C7  EC45              mov.l   [r4], r5
  FFFFC8C9  A954              mov.l   10h[r5], r4
  FFFFC8CB  7F14              jsr     r4
  FFFFC8CD  6FEF              popm    r14-r15
  FFFFC8CF  6F15              popm    r1-r5
  FFFFC8D1  7F95              rte
