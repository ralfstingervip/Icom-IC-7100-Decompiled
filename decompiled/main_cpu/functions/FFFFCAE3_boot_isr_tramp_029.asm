; ============================================================================
; Function: boot_isr_tramp_029
; Address:  0xFFFFCAE3 - 0xFFFFCAF9 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBF4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_029:
  ; XREF IN: 0xFFFFFBF4(Code_Near_Jump)
  FFFFCAE3  6E15              pushm   r1-r5
  FFFFCAE5  6EEF              pushm   r14-r15
  FFFFCAE7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCAED  EC45              mov.l   [r4], r5
  FFFFCAEF  AF5C              mov.l   74h[r5], r4
  FFFFCAF1  7F14              jsr     r4
  FFFFCAF3  6FEF              popm    r14-r15
  FFFFCAF5  6F15              popm    r1-r5
  FFFFCAF7  7F95              rte
