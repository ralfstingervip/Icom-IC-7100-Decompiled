; ============================================================================
; Function: boot_isr_tramp_126
; Address:  0xFFFFD397 - 0xFFFFD3AE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD78 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_126:
  ; XREF IN: 0xFFFFFD78(Code_Near_Jump)
  FFFFD397  6E15              pushm   r1-r5
  FFFFD399  6EEF              pushm   r14-r15
  FFFFD39B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD3A1  EC45              mov.l   [r4], r5
  FFFFD3A3  ED547E            mov.l   1F8h[r5], r4
  FFFFD3A6  7F14              jsr     r4
  FFFFD3A8  6FEF              popm    r14-r15
  FFFFD3AA  6F15              popm    r1-r5
  FFFFD3AC  7F95              rte
