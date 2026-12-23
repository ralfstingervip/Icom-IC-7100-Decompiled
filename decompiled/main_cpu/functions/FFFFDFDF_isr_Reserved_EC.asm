; ============================================================================
; Function: isr_Reserved_EC
; Address:  0xFFFFDFDF - 0xFFFFDFF5 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFEC (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_EC:
  ; XREF IN: 0xFFFFFFEC(Code_Near_Jump)
  FFFFDFDF  6E15              pushm   r1-r5
  FFFFDFE1  6EEF              pushm   r14-r15
  FFFFDFE3  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDFE9  EC45              mov.l   [r4], r5
  FFFFDFEB  AEDC              mov.l   6Ch[r5], r4
  FFFFDFED  7F14              jsr     r4
  FFFFDFEF  6FEF              popm    r14-r15
  FFFFDFF1  6F15              popm    r1-r5
  FFFFDFF3  7F95              rte
