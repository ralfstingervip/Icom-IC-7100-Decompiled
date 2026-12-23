; ============================================================================
; Function: boot_isr_tramp_030
; Address:  0xFFFFCAF9 - 0xFFFFCB0F (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBF8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_030:
  ; XREF IN: 0xFFFFFBF8(Code_Near_Jump)
  FFFFCAF9  6E15              pushm   r1-r5
  FFFFCAFB  6EEF              pushm   r14-r15
  FFFFCAFD  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB03  EC45              mov.l   [r4], r5
  FFFFCB05  AFD4              mov.l   78h[r5], r4
  FFFFCB07  7F14              jsr     r4
  FFFFCB09  6FEF              popm    r14-r15
  FFFFCB0B  6F15              popm    r1-r5
  FFFFCB0D  7F95              rte
