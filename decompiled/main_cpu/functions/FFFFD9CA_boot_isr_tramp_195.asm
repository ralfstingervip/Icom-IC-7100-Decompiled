; ============================================================================
; Function: boot_isr_tramp_195
; Address:  0xFFFFD9CA - 0xFFFFD9E1 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE8C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_195:
  ; XREF IN: 0xFFFFFE8C(Code_Near_Jump)
  FFFFD9CA  6E15              pushm   r1-r5
  FFFFD9CC  6EEF              pushm   r14-r15
  FFFFD9CE  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD9D4  EC45              mov.l   [r4], r5
  FFFFD9D6  ED54C3            mov.l   30Ch[r5], r4
  FFFFD9D9  7F14              jsr     r4
  FFFFD9DB  6FEF              popm    r14-r15
  FFFFD9DD  6F15              popm    r1-r5
  FFFFD9DF  7F95              rte
