; ============================================================================
; Function: boot_isr_tramp_021
; Address:  0xFFFFCA33 - 0xFFFFCA49 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBD4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_021:
  ; XREF IN: 0xFFFFFBD4(Code_Near_Jump)
  FFFFCA33  6E15              pushm   r1-r5
  FFFFCA35  6EEF              pushm   r14-r15
  FFFFCA37  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA3D  EC45              mov.l   [r4], r5
  FFFFCA3F  AD5C              mov.l   54h[r5], r4
  FFFFCA41  7F14              jsr     r4
  FFFFCA43  6FEF              popm    r14-r15
  FFFFCA45  6F15              popm    r1-r5
  FFFFCA47  7F95              rte
