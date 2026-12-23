; ============================================================================
; Function: boot_isr_tramp_046
; Address:  0xFFFFCC67 - 0xFFFFCC7E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC38 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_046:
  ; XREF IN: 0xFFFFFC38(Code_Near_Jump)
  FFFFCC67  6E15              pushm   r1-r5
  FFFFCC69  6EEF              pushm   r14-r15
  FFFFCC6B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC71  EC45              mov.l   [r4], r5
  FFFFCC73  ED542E            mov.l   0B8h[r5], r4
  FFFFCC76  7F14              jsr     r4
  FFFFCC78  6FEF              popm    r14-r15
  FFFFCC7A  6F15              popm    r1-r5
  FFFFCC7C  7F95              rte
