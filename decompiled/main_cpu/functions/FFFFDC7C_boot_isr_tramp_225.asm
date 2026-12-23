; ============================================================================
; Function: boot_isr_tramp_225
; Address:  0xFFFFDC7C - 0xFFFFDC93 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF04 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_225:
  ; XREF IN: 0xFFFFFF04(Code_Near_Jump)
  FFFFDC7C  6E15              pushm   r1-r5
  FFFFDC7E  6EEF              pushm   r14-r15
  FFFFDC80  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC86  EC45              mov.l   [r4], r5
  FFFFDC88  ED54E1            mov.l   384h[r5], r4
  FFFFDC8B  7F14              jsr     r4
  FFFFDC8D  6FEF              popm    r14-r15
  FFFFDC8F  6F15              popm    r1-r5
  FFFFDC91  7F95              rte
