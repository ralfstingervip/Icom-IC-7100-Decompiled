; ============================================================================
; Function: boot_isr_tramp_041
; Address:  0xFFFFCBF4 - 0xFFFFCC0B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC24 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_041:
  ; XREF IN: 0xFFFFFC24(Code_Near_Jump)
  FFFFCBF4  6E15              pushm   r1-r5
  FFFFCBF6  6EEF              pushm   r14-r15
  FFFFCBF8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCBFE  EC45              mov.l   [r4], r5
  FFFFCC00  ED5429            mov.l   0A4h[r5], r4
  FFFFCC03  7F14              jsr     r4
  FFFFCC05  6FEF              popm    r14-r15
  FFFFCC07  6F15              popm    r1-r5
  FFFFCC09  7F95              rte
