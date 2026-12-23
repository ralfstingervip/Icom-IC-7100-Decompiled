; ============================================================================
; Function: isr_Reserved_F0
; Address:  0xFFFFDFF5 - 0xFFFFE00B (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFF0 (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_F0:
  ; XREF IN: 0xFFFFFFF0(Code_Near_Jump)
  FFFFDFF5  6E15              pushm   r1-r5
  FFFFDFF7  6EEF              pushm   r14-r15
  FFFFDFF9  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDFFF  EC45              mov.l   [r4], r5
  FFFFE001  AF54              mov.l   70h[r5], r4
  FFFFE003  7F14              jsr     r4
  FFFFE005  6FEF              popm    r14-r15
  FFFFE007  6F15              popm    r1-r5
  FFFFE009  7F95              rte
