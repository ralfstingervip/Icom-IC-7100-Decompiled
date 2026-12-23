; ============================================================================
; Function: boot_isr_tramp_134
; Address:  0xFFFFD44F - 0xFFFFD466 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD98 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_134:
  ; XREF IN: 0xFFFFFD98(Code_Near_Jump)
  FFFFD44F  6E15              pushm   r1-r5
  FFFFD451  6EEF              pushm   r14-r15
  FFFFD453  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD459  EC45              mov.l   [r4], r5
  FFFFD45B  ED5486            mov.l   218h[r5], r4
  FFFFD45E  7F14              jsr     r4
  FFFFD460  6FEF              popm    r14-r15
  FFFFD462  6F15              popm    r1-r5
  FFFFD464  7F95              rte
