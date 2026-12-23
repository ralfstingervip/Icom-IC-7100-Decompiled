; ============================================================================
; Function: boot_isr_tramp_063
; Address:  0xFFFFCDEE - 0xFFFFCE05 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC7C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_063:
  ; XREF IN: 0xFFFFFC7C(Code_Near_Jump)
  FFFFCDEE  6E15              pushm   r1-r5
  FFFFCDF0  6EEF              pushm   r14-r15
  FFFFCDF2  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCDF8  EC45              mov.l   [r4], r5
  FFFFCDFA  ED543F            mov.l   0FCh[r5], r4
  FFFFCDFD  7F14              jsr     r4
  FFFFCDFF  6FEF              popm    r14-r15
  FFFFCE01  6F15              popm    r1-r5
  FFFFCE03  7F95              rte
