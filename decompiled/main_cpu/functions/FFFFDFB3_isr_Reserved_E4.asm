; ============================================================================
; Function: isr_Reserved_E4
; Address:  0xFFFFDFB3 - 0xFFFFDFC9 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFE4 (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_E4:
  ; XREF IN: 0xFFFFFFE4(Code_Near_Jump)
  FFFFDFB3  6E15              pushm   r1-r5
  FFFFDFB5  6EEF              pushm   r14-r15
  FFFFDFB7  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDFBD  EC45              mov.l   [r4], r5
  FFFFDFBF  AE5C              mov.l   64h[r5], r4
  FFFFDFC1  7F14              jsr     r4
  FFFFDFC3  6FEF              popm    r14-r15
  FFFFDFC5  6F15              popm    r1-r5
  FFFFDFC7  7F95              rte
