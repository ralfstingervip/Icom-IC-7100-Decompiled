; ============================================================================
; Function: boot_isr_tramp_187
; Address:  0xFFFFD912 - 0xFFFFD929 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE6C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_187:
  ; XREF IN: 0xFFFFFE6C(Code_Near_Jump)
  FFFFD912  6E15              pushm   r1-r5
  FFFFD914  6EEF              pushm   r14-r15
  FFFFD916  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD91C  EC45              mov.l   [r4], r5
  FFFFD91E  ED54BB            mov.l   2ECh[r5], r4
  FFFFD921  7F14              jsr     r4
  FFFFD923  6FEF              popm    r14-r15
  FFFFD925  6F15              popm    r1-r5
  FFFFD927  7F95              rte
