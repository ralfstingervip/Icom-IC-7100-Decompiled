; ============================================================================
; Function: isr_Reserved_E0
; Address:  0xFFFFDF9D - 0xFFFFDFB3 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFE0 (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_E0:
  ; XREF IN: 0xFFFFFFE0(Code_Near_Jump)
  FFFFDF9D  6E15              pushm   r1-r5
  FFFFDF9F  6EEF              pushm   r14-r15
  FFFFDFA1  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDFA7  EC45              mov.l   [r4], r5
  FFFFDFA9  AE54              mov.l   60h[r5], r4
  FFFFDFAB  7F14              jsr     r4
  FFFFDFAD  6FEF              popm    r14-r15
  FFFFDFAF  6F15              popm    r1-r5
  FFFFDFB1  7F95              rte
