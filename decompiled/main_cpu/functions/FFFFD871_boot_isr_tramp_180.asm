; ============================================================================
; Function: boot_isr_tramp_180
; Address:  0xFFFFD871 - 0xFFFFD888 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE50 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_180:
  ; XREF IN: 0xFFFFFE50(Code_Near_Jump)
  FFFFD871  6E15              pushm   r1-r5
  FFFFD873  6EEF              pushm   r14-r15
  FFFFD875  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD87B  EC45              mov.l   [r4], r5
  FFFFD87D  ED54B4            mov.l   2D0h[r5], r4
  FFFFD880  7F14              jsr     r4
  FFFFD882  6FEF              popm    r14-r15
  FFFFD884  6F15              popm    r1-r5
  FFFFD886  7F95              rte
