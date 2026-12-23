; ============================================================================
; Function: boot_isr_tramp_019
; Address:  0xFFFFCA07 - 0xFFFFCA1D (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBCC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_019:
  ; XREF IN: 0xFFFFFBCC(Code_Near_Jump)
  FFFFCA07  6E15              pushm   r1-r5
  FFFFCA09  6EEF              pushm   r14-r15
  FFFFCA0B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA11  EC45              mov.l   [r4], r5
  FFFFCA13  ACDC              mov.l   4Ch[r5], r4
  FFFFCA15  7F14              jsr     r4
  FFFFCA17  6FEF              popm    r14-r15
  FFFFCA19  6F15              popm    r1-r5
  FFFFCA1B  7F95              rte
