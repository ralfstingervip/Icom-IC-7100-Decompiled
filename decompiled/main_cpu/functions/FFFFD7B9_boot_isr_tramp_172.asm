; ============================================================================
; Function: boot_isr_tramp_172
; Address:  0xFFFFD7B9 - 0xFFFFD7D0 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE30 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_172:
  ; XREF IN: 0xFFFFFE30(Code_Near_Jump)
  FFFFD7B9  6E15              pushm   r1-r5
  FFFFD7BB  6EEF              pushm   r14-r15
  FFFFD7BD  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD7C3  EC45              mov.l   [r4], r5
  FFFFD7C5  ED54AC            mov.l   2B0h[r5], r4
  FFFFD7C8  7F14              jsr     r4
  FFFFD7CA  6FEF              popm    r14-r15
  FFFFD7CC  6F15              popm    r1-r5
  FFFFD7CE  7F95              rte
