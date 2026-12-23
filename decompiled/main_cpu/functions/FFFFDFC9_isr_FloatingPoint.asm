; ============================================================================
; Function: isr_FloatingPoint
; Address:  0xFFFFDFC9 - 0xFFFFDFDF (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFE8 (non-func) [Code_Near_Jump]
; ============================================================================

isr_FloatingPoint:
  ; XREF IN: 0xFFFFFFE8(Code_Near_Jump)
  FFFFDFC9  6E15              pushm   r1-r5
  FFFFDFCB  6EEF              pushm   r14-r15
  FFFFDFCD  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDFD3  EC45              mov.l   [r4], r5
  FFFFDFD5  AED4              mov.l   68h[r5], r4
  FFFFDFD7  7F14              jsr     r4
  FFFFDFD9  6FEF              popm    r14-r15
  FFFFDFDB  6F15              popm    r1-r5
  FFFFDFDD  7F95              rte
