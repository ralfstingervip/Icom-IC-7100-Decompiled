; ============================================================================
; Function: boot_isr_tramp_163
; Address:  0xFFFFD6EA - 0xFFFFD701 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE0C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_163:
  ; XREF IN: 0xFFFFFE0C(Code_Near_Jump)
  FFFFD6EA  6E15              pushm   r1-r5
  FFFFD6EC  6EEF              pushm   r14-r15
  FFFFD6EE  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD6F4  EC45              mov.l   [r4], r5
  FFFFD6F6  ED54A3            mov.l   28Ch[r5], r4
  FFFFD6F9  7F14              jsr     r4
  FFFFD6FB  6FEF              popm    r14-r15
  FFFFD6FD  6F15              popm    r1-r5
  FFFFD6FF  7F95              rte
