; ============================================================================
; Function: boot_isr_tramp_167
; Address:  0xFFFFD746 - 0xFFFFD75D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE1C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_167:
  ; XREF IN: 0xFFFFFE1C(Code_Near_Jump)
  FFFFD746  6E15              pushm   r1-r5
  FFFFD748  6EEF              pushm   r14-r15
  FFFFD74A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD750  EC45              mov.l   [r4], r5
  FFFFD752  ED54A7            mov.l   29Ch[r5], r4
  FFFFD755  7F14              jsr     r4
  FFFFD757  6FEF              popm    r14-r15
  FFFFD759  6F15              popm    r1-r5
  FFFFD75B  7F95              rte
