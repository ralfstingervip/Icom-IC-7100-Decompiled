; ============================================================================
; Function: boot_isr_tramp_253
; Address:  0xFFFFDF00 - 0xFFFFDF17 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF74 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_253:
  ; XREF IN: 0xFFFFFF74(Code_Near_Jump)
  FFFFDF00  6E15              pushm   r1-r5
  FFFFDF02  6EEF              pushm   r14-r15
  FFFFDF04  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDF0A  EC45              mov.l   [r4], r5
  FFFFDF0C  ED54FD            mov.l   3F4h[r5], r4
  FFFFDF0F  7F14              jsr     r4
  FFFFDF11  6FEF              popm    r14-r15
  FFFFDF13  6F15              popm    r1-r5
  FFFFDF15  7F95              rte
