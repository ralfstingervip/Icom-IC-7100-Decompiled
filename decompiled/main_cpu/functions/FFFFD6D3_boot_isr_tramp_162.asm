; ============================================================================
; Function: boot_isr_tramp_162
; Address:  0xFFFFD6D3 - 0xFFFFD6EA (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE08 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_162:
  ; XREF IN: 0xFFFFFE08(Code_Near_Jump)
  FFFFD6D3  6E15              pushm   r1-r5
  FFFFD6D5  6EEF              pushm   r14-r15
  FFFFD6D7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD6DD  EC45              mov.l   [r4], r5
  FFFFD6DF  ED54A2            mov.l   288h[r5], r4
  FFFFD6E2  7F14              jsr     r4
  FFFFD6E4  6FEF              popm    r14-r15
  FFFFD6E6  6F15              popm    r1-r5
  FFFFD6E8  7F95              rte
