; ============================================================================
; Function: boot_isr_tramp_025
; Address:  0xFFFFCA8B - 0xFFFFCAA1 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBE4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_025:
  ; XREF IN: 0xFFFFFBE4(Code_Near_Jump)
  FFFFCA8B  6E15              pushm   r1-r5
  FFFFCA8D  6EEF              pushm   r14-r15
  FFFFCA8F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA95  EC45              mov.l   [r4], r5
  FFFFCA97  AE5C              mov.l   64h[r5], r4
  FFFFCA99  7F14              jsr     r4
  FFFFCA9B  6FEF              popm    r14-r15
  FFFFCA9D  6F15              popm    r1-r5
  FFFFCA9F  7F95              rte
