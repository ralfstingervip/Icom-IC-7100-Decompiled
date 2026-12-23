; ============================================================================
; Function: isr_Reserved_F4
; Address:  0xFFFFE00B - 0xFFFFE021 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFF4 (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_F4:
  ; XREF IN: 0xFFFFFFF4(Code_Near_Jump)
  FFFFE00B  6E15              pushm   r1-r5
  FFFFE00D  6EEF              pushm   r14-r15
  FFFFE00F  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFE015  EC45              mov.l   [r4], r5
  FFFFE017  AF5C              mov.l   74h[r5], r4
  FFFFE019  7F14              jsr     r4
  FFFFE01B  6FEF              popm    r14-r15
  FFFFE01D  6F15              popm    r1-r5
  FFFFE01F  7F95              rte
