; ============================================================================
; Function: boot_isr_tramp_072
; Address:  0xFFFFCEBD - 0xFFFFCED4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCA0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_072:
  ; XREF IN: 0xFFFFFCA0(Code_Near_Jump)
  FFFFCEBD  6E15              pushm   r1-r5
  FFFFCEBF  6EEF              pushm   r14-r15
  FFFFCEC1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCEC7  EC45              mov.l   [r4], r5
  FFFFCEC9  ED5448            mov.l   120h[r5], r4
  FFFFCECC  7F14              jsr     r4
  FFFFCECE  6FEF              popm    r14-r15
  FFFFCED0  6F15              popm    r1-r5
  FFFFCED2  7F95              rte
