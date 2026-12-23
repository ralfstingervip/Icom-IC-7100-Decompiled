; ============================================================================
; Function: boot_isr_tramp_117
; Address:  0xFFFFD2C8 - 0xFFFFD2DF (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD54 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_117:
  ; XREF IN: 0xFFFFFD54(Code_Near_Jump)
  FFFFD2C8  6E15              pushm   r1-r5
  FFFFD2CA  6EEF              pushm   r14-r15
  FFFFD2CC  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD2D2  EC45              mov.l   [r4], r5
  FFFFD2D4  ED5475            mov.l   1D4h[r5], r4
  FFFFD2D7  7F14              jsr     r4
  FFFFD2D9  6FEF              popm    r14-r15
  FFFFD2DB  6F15              popm    r1-r5
  FFFFD2DD  7F95              rte
