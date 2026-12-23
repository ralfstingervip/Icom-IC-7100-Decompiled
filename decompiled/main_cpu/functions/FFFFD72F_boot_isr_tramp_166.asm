; ============================================================================
; Function: boot_isr_tramp_166
; Address:  0xFFFFD72F - 0xFFFFD746 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE18 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_166:
  ; XREF IN: 0xFFFFFE18(Code_Near_Jump)
  FFFFD72F  6E15              pushm   r1-r5
  FFFFD731  6EEF              pushm   r14-r15
  FFFFD733  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD739  EC45              mov.l   [r4], r5
  FFFFD73B  ED54A6            mov.l   298h[r5], r4
  FFFFD73E  7F14              jsr     r4
  FFFFD740  6FEF              popm    r14-r15
  FFFFD742  6F15              popm    r1-r5
  FFFFD744  7F95              rte
