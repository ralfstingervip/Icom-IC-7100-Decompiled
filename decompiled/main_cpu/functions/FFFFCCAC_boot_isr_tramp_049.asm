; ============================================================================
; Function: boot_isr_tramp_049
; Address:  0xFFFFCCAC - 0xFFFFCCC3 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC44 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_049:
  ; XREF IN: 0xFFFFFC44(Code_Near_Jump)
  FFFFCCAC  6E15              pushm   r1-r5
  FFFFCCAE  6EEF              pushm   r14-r15
  FFFFCCB0  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCCB6  EC45              mov.l   [r4], r5
  FFFFCCB8  ED5431            mov.l   0C4h[r5], r4
  FFFFCCBB  7F14              jsr     r4
  FFFFCCBD  6FEF              popm    r14-r15
  FFFFCCBF  6F15              popm    r1-r5
  FFFFCCC1  7F95              rte
