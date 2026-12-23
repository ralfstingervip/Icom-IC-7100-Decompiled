; ============================================================================
; Function: boot_isr_tramp_064
; Address:  0xFFFFCE05 - 0xFFFFCE1C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC80 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_064:
  ; XREF IN: 0xFFFFFC80(Code_Near_Jump)
  FFFFCE05  6E15              pushm   r1-r5
  FFFFCE07  6EEF              pushm   r14-r15
  FFFFCE09  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE0F  EC45              mov.l   [r4], r5
  FFFFCE11  ED5440            mov.l   100h[r5], r4
  FFFFCE14  7F14              jsr     r4
  FFFFCE16  6FEF              popm    r14-r15
  FFFFCE18  6F15              popm    r1-r5
  FFFFCE1A  7F95              rte
