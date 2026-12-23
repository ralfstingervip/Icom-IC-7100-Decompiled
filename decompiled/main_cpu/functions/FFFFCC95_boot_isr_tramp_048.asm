; ============================================================================
; Function: boot_isr_tramp_048
; Address:  0xFFFFCC95 - 0xFFFFCCAC (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC40 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_048:
  ; XREF IN: 0xFFFFFC40(Code_Near_Jump)
  FFFFCC95  6E15              pushm   r1-r5
  FFFFCC97  6EEF              pushm   r14-r15
  FFFFCC99  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC9F  EC45              mov.l   [r4], r5
  FFFFCCA1  ED5430            mov.l   0C0h[r5], r4
  FFFFCCA4  7F14              jsr     r4
  FFFFCCA6  6FEF              popm    r14-r15
  FFFFCCA8  6F15              popm    r1-r5
  FFFFCCAA  7F95              rte
