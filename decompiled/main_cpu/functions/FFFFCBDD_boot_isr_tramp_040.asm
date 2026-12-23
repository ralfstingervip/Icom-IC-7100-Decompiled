; ============================================================================
; Function: boot_isr_tramp_040
; Address:  0xFFFFCBDD - 0xFFFFCBF4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC20 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_040:
  ; XREF IN: 0xFFFFFC20(Code_Near_Jump)
  FFFFCBDD  6E15              pushm   r1-r5
  FFFFCBDF  6EEF              pushm   r14-r15
  FFFFCBE1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCBE7  EC45              mov.l   [r4], r5
  FFFFCBE9  ED5428            mov.l   0A0h[r5], r4
  FFFFCBEC  7F14              jsr     r4
  FFFFCBEE  6FEF              popm    r14-r15
  FFFFCBF0  6F15              popm    r1-r5
  FFFFCBF2  7F95              rte
