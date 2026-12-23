; ============================================================================
; Function: boot_isr_tramp_037
; Address:  0xFFFFCB98 - 0xFFFFCBAF (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC14 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_037:
  ; XREF IN: 0xFFFFFC14(Code_Near_Jump)
  FFFFCB98  6E15              pushm   r1-r5
  FFFFCB9A  6EEF              pushm   r14-r15
  FFFFCB9C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCBA2  EC45              mov.l   [r4], r5
  FFFFCBA4  ED5425            mov.l   94h[r5], r4
  FFFFCBA7  7F14              jsr     r4
  FFFFCBA9  6FEF              popm    r14-r15
  FFFFCBAB  6F15              popm    r1-r5
  FFFFCBAD  7F95              rte
