; ============================================================================
; Function: boot_isr_tramp_020
; Address:  0xFFFFCA1D - 0xFFFFCA33 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBD0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_020:
  ; XREF IN: 0xFFFFFBD0(Code_Near_Jump)
  FFFFCA1D  6E15              pushm   r1-r5
  FFFFCA1F  6EEF              pushm   r14-r15
  FFFFCA21  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA27  EC45              mov.l   [r4], r5
  FFFFCA29  AD54              mov.l   50h[r5], r4
  FFFFCA2B  7F14              jsr     r4
  FFFFCA2D  6FEF              popm    r14-r15
  FFFFCA2F  6F15              popm    r1-r5
  FFFFCA31  7F95              rte
