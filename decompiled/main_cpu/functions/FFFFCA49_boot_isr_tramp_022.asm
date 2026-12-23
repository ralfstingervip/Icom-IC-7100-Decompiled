; ============================================================================
; Function: boot_isr_tramp_022
; Address:  0xFFFFCA49 - 0xFFFFCA5F (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBD8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_022:
  ; XREF IN: 0xFFFFFBD8(Code_Near_Jump)
  FFFFCA49  6E15              pushm   r1-r5
  FFFFCA4B  6EEF              pushm   r14-r15
  FFFFCA4D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA53  EC45              mov.l   [r4], r5
  FFFFCA55  ADD4              mov.l   58h[r5], r4
  FFFFCA57  7F14              jsr     r4
  FFFFCA59  6FEF              popm    r14-r15
  FFFFCA5B  6F15              popm    r1-r5
  FFFFCA5D  7F95              rte
