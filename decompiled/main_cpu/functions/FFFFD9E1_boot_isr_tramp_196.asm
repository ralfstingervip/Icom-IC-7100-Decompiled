; ============================================================================
; Function: boot_isr_tramp_196
; Address:  0xFFFFD9E1 - 0xFFFFD9F8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE90 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_196:
  ; XREF IN: 0xFFFFFE90(Code_Near_Jump)
  FFFFD9E1  6E15              pushm   r1-r5
  FFFFD9E3  6EEF              pushm   r14-r15
  FFFFD9E5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD9EB  EC45              mov.l   [r4], r5
  FFFFD9ED  ED54C4            mov.l   310h[r5], r4
  FFFFD9F0  7F14              jsr     r4
  FFFFD9F2  6FEF              popm    r14-r15
  FFFFD9F4  6F15              popm    r1-r5
  FFFFD9F6  7F95              rte
