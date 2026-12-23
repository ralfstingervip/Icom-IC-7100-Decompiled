; ============================================================================
; Function: boot_isr_tramp_007
; Address:  0xFFFFC8FF - 0xFFFFC915 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB9C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_007:
  ; XREF IN: 0xFFFFFB9C(Code_Near_Jump)
  FFFFC8FF  6E15              pushm   r1-r5
  FFFFC901  6EEF              pushm   r14-r15
  FFFFC903  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC909  EC45              mov.l   [r4], r5
  FFFFC90B  A9DC              mov.l   1Ch[r5], r4
  FFFFC90D  7F14              jsr     r4
  FFFFC90F  6FEF              popm    r14-r15
  FFFFC911  6F15              popm    r1-r5
  FFFFC913  7F95              rte
