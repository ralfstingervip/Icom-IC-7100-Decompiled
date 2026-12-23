; ============================================================================
; Function: boot_isr_tramp_032
; Address:  0xFFFFCB25 - 0xFFFFCB3C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC00 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_032:
  ; XREF IN: 0xFFFFFC00(Code_Near_Jump)
  FFFFCB25  6E15              pushm   r1-r5
  FFFFCB27  6EEF              pushm   r14-r15
  FFFFCB29  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB2F  EC45              mov.l   [r4], r5
  FFFFCB31  ED5420            mov.l   80h[r5], r4
  FFFFCB34  7F14              jsr     r4
  FFFFCB36  6FEF              popm    r14-r15
  FFFFCB38  6F15              popm    r1-r5
  FFFFCB3A  7F95              rte
