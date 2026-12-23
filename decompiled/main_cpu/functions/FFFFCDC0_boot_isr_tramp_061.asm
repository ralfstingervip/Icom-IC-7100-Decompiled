; ============================================================================
; Function: boot_isr_tramp_061
; Address:  0xFFFFCDC0 - 0xFFFFCDD7 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC74 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_061:
  ; XREF IN: 0xFFFFFC74(Code_Near_Jump)
  FFFFCDC0  6E15              pushm   r1-r5
  FFFFCDC2  6EEF              pushm   r14-r15
  FFFFCDC4  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCDCA  EC45              mov.l   [r4], r5
  FFFFCDCC  ED543D            mov.l   0F4h[r5], r4
  FFFFCDCF  7F14              jsr     r4
  FFFFCDD1  6FEF              popm    r14-r15
  FFFFCDD3  6F15              popm    r1-r5
  FFFFCDD5  7F95              rte
