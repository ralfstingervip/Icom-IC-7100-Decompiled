; ============================================================================
; Function: boot_isr_tramp_197
; Address:  0xFFFFD9F8 - 0xFFFFDA0F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE94 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_197:
  ; XREF IN: 0xFFFFFE94(Code_Near_Jump)
  FFFFD9F8  6E15              pushm   r1-r5
  FFFFD9FA  6EEF              pushm   r14-r15
  FFFFD9FC  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA02  EC45              mov.l   [r4], r5
  FFFFDA04  ED54C5            mov.l   314h[r5], r4
  FFFFDA07  7F14              jsr     r4
  FFFFDA09  6FEF              popm    r14-r15
  FFFFDA0B  6F15              popm    r1-r5
  FFFFDA0D  7F95              rte
