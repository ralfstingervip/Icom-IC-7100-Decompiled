; ============================================================================
; Function: boot_isr_tramp_086
; Address:  0xFFFFCFFF - 0xFFFFD016 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCD8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_086:
  ; XREF IN: 0xFFFFFCD8(Code_Near_Jump)
  FFFFCFFF  6E15              pushm   r1-r5
  FFFFD001  6EEF              pushm   r14-r15
  FFFFD003  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD009  EC45              mov.l   [r4], r5
  FFFFD00B  ED5456            mov.l   158h[r5], r4
  FFFFD00E  7F14              jsr     r4
  FFFFD010  6FEF              popm    r14-r15
  FFFFD012  6F15              popm    r1-r5
  FFFFD014  7F95              rte
