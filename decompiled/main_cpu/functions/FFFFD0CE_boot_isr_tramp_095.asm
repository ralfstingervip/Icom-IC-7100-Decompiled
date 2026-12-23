; ============================================================================
; Function: boot_isr_tramp_095
; Address:  0xFFFFD0CE - 0xFFFFD0E5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCFC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_095:
  ; XREF IN: 0xFFFFFCFC(Code_Near_Jump)
  FFFFD0CE  6E15              pushm   r1-r5
  FFFFD0D0  6EEF              pushm   r14-r15
  FFFFD0D2  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD0D8  EC45              mov.l   [r4], r5
  FFFFD0DA  ED545F            mov.l   17Ch[r5], r4
  FFFFD0DD  7F14              jsr     r4
  FFFFD0DF  6FEF              popm    r14-r15
  FFFFD0E1  6F15              popm    r1-r5
  FFFFD0E3  7F95              rte
