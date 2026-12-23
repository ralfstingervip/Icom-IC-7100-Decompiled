; ============================================================================
; Function: isr_NMI
; Address:  0xFFFFE021 - 0xFFFFE037 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFF8 (non-func) [Code_Near_Jump]
; ============================================================================

isr_NMI:
  ; XREF IN: 0xFFFFFFF8(Code_Near_Jump)
  FFFFE021  6E15              pushm   r1-r5
  FFFFE023  6EEF              pushm   r14-r15
  FFFFE025  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFE02B  EC45              mov.l   [r4], r5
  FFFFE02D  AFD4              mov.l   78h[r5], r4
  FFFFE02F  7F14              jsr     r4
  FFFFE031  6FEF              popm    r14-r15
  FFFFE033  6F15              popm    r1-r5
  FFFFE035  7F95              rte
