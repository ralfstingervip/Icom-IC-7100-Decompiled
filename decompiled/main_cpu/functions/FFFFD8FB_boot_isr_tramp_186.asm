; ============================================================================
; Function: boot_isr_tramp_186
; Address:  0xFFFFD8FB - 0xFFFFD912 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE68 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_186:
  ; XREF IN: 0xFFFFFE68(Code_Near_Jump)
  FFFFD8FB  6E15              pushm   r1-r5
  FFFFD8FD  6EEF              pushm   r14-r15
  FFFFD8FF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD905  EC45              mov.l   [r4], r5
  FFFFD907  ED54BA            mov.l   2E8h[r5], r4
  FFFFD90A  7F14              jsr     r4
  FFFFD90C  6FEF              popm    r14-r15
  FFFFD90E  6F15              popm    r1-r5
  FFFFD910  7F95              rte
