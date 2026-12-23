; ============================================================================
; Function: isr_UndefinedInst
; Address:  0xFFFFDF45 - 0xFFFFDF5B (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFD0 (non-func) [Code_Near_Jump]
; ============================================================================

isr_UndefinedInst:
  ; XREF IN: 0xFFFFFFD0(Code_Near_Jump)
  FFFFDF45  6E15              pushm   r1-r5
  FFFFDF47  6EEF              pushm   r14-r15
  FFFFDF49  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDF4F  EC45              mov.l   [r4], r5
  FFFFDF51  AD54              mov.l   50h[r5], r4
  FFFFDF53  7F14              jsr     r4
  FFFFDF55  6FEF              popm    r14-r15
  FFFFDF57  6F15              popm    r1-r5
  FFFFDF59  7F95              rte
