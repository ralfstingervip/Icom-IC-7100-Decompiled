; ============================================================================
; Function: boot_isr_tramp_060
; Address:  0xFFFFCDA9 - 0xFFFFCDC0 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC70 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_060:
  ; XREF IN: 0xFFFFFC70(Code_Near_Jump)
  FFFFCDA9  6E15              pushm   r1-r5
  FFFFCDAB  6EEF              pushm   r14-r15
  FFFFCDAD  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCDB3  EC45              mov.l   [r4], r5
  FFFFCDB5  ED543C            mov.l   0F0h[r5], r4
  FFFFCDB8  7F14              jsr     r4
  FFFFCDBA  6FEF              popm    r14-r15
  FFFFCDBC  6F15              popm    r1-r5
  FFFFCDBE  7F95              rte
