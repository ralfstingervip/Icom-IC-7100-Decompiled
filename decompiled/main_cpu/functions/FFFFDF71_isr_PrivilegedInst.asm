; ============================================================================
; Function: isr_PrivilegedInst
; Address:  0xFFFFDF71 - 0xFFFFDF87 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFD8 (non-func) [Code_Near_Jump]
; ============================================================================

isr_PrivilegedInst:
  ; XREF IN: 0xFFFFFFD8(Code_Near_Jump)
  FFFFDF71  6E15              pushm   r1-r5
  FFFFDF73  6EEF              pushm   r14-r15
  FFFFDF75  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDF7B  EC45              mov.l   [r4], r5
  FFFFDF7D  ADD4              mov.l   58h[r5], r4
  FFFFDF7F  7F14              jsr     r4
  FFFFDF81  6FEF              popm    r14-r15
  FFFFDF83  6F15              popm    r1-r5
  FFFFDF85  7F95              rte
