; ============================================================================
; Function: boot_isr_tramp_074
; Address:  0xFFFFCEEB - 0xFFFFCF02 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCA8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_074:
  ; XREF IN: 0xFFFFFCA8(Code_Near_Jump)
  FFFFCEEB  6E15              pushm   r1-r5
  FFFFCEED  6EEF              pushm   r14-r15
  FFFFCEEF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCEF5  EC45              mov.l   [r4], r5
  FFFFCEF7  ED544A            mov.l   128h[r5], r4
  FFFFCEFA  7F14              jsr     r4
  FFFFCEFC  6FEF              popm    r14-r15
  FFFFCEFE  6F15              popm    r1-r5
  FFFFCF00  7F95              rte
