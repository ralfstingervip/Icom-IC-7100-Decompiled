; ============================================================================
; Function: boot_isr_tramp_252
; Address:  0xFFFFDEE9 - 0xFFFFDF00 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF70 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_252:
  ; XREF IN: 0xFFFFFF70(Code_Near_Jump)
  FFFFDEE9  6E15              pushm   r1-r5
  FFFFDEEB  6EEF              pushm   r14-r15
  FFFFDEED  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDEF3  EC45              mov.l   [r4], r5
  FFFFDEF5  ED54FC            mov.l   3F0h[r5], r4
  FFFFDEF8  7F14              jsr     r4
  FFFFDEFA  6FEF              popm    r14-r15
  FFFFDEFC  6F15              popm    r1-r5
  FFFFDEFE  7F95              rte
