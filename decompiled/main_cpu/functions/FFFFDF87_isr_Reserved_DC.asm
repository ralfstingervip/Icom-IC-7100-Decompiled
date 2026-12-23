; ============================================================================
; Function: isr_Reserved_DC
; Address:  0xFFFFDF87 - 0xFFFFDF9D (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFDC (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_DC:
  ; XREF IN: 0xFFFFFFDC(Code_Near_Jump)
  FFFFDF87  6E15              pushm   r1-r5
  FFFFDF89  6EEF              pushm   r14-r15
  FFFFDF8B  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDF91  EC45              mov.l   [r4], r5
  FFFFDF93  ADDC              mov.l   5Ch[r5], r4
  FFFFDF95  7F14              jsr     r4
  FFFFDF97  6FEF              popm    r14-r15
  FFFFDF99  6F15              popm    r1-r5
  FFFFDF9B  7F95              rte
