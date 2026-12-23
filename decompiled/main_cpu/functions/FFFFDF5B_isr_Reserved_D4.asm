; ============================================================================
; Function: isr_Reserved_D4
; Address:  0xFFFFDF5B - 0xFFFFDF71 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFFD4 (non-func) [Code_Near_Jump]
; ============================================================================

isr_Reserved_D4:
  ; XREF IN: 0xFFFFFFD4(Code_Near_Jump)
  FFFFDF5B  6E15              pushm   r1-r5
  FFFFDF5D  6EEF              pushm   r14-r15
  FFFFDF5F  FB42E8BFFFFF      mov.l   #ptr_app_fvect_table, r4; BE32 -> 0xFFF00400 (app_fvect_table)  ; XREF OUT: 0xFFFFBFE8:ptr_app_fvect_table
  FFFFDF65  EC45              mov.l   [r4], r5
  FFFFDF67  AD5C              mov.l   54h[r5], r4
  FFFFDF69  7F14              jsr     r4
  FFFFDF6B  6FEF              popm    r14-r15
  FFFFDF6D  6F15              popm    r1-r5
  FFFFDF6F  7F95              rte
