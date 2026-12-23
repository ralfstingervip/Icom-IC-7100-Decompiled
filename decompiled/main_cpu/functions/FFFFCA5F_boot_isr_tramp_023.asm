; ============================================================================
; Function: boot_isr_tramp_023
; Address:  0xFFFFCA5F - 0xFFFFCA75 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBDC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_023:
  ; XREF IN: 0xFFFFFBDC(Code_Near_Jump)
  FFFFCA5F  6E15              pushm   r1-r5
  FFFFCA61  6EEF              pushm   r14-r15
  FFFFCA63  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA69  EC45              mov.l   [r4], r5
  FFFFCA6B  ADDC              mov.l   5Ch[r5], r4
  FFFFCA6D  7F14              jsr     r4
  FFFFCA6F  6FEF              popm    r14-r15
  FFFFCA71  6F15              popm    r1-r5
  FFFFCA73  7F95              rte
