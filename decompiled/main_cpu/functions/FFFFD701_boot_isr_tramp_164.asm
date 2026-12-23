; ============================================================================
; Function: boot_isr_tramp_164
; Address:  0xFFFFD701 - 0xFFFFD718 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE10 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_164:
  ; XREF IN: 0xFFFFFE10(Code_Near_Jump)
  FFFFD701  6E15              pushm   r1-r5
  FFFFD703  6EEF              pushm   r14-r15
  FFFFD705  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD70B  EC45              mov.l   [r4], r5
  FFFFD70D  ED54A4            mov.l   290h[r5], r4
  FFFFD710  7F14              jsr     r4
  FFFFD712  6FEF              popm    r14-r15
  FFFFD714  6F15              popm    r1-r5
  FFFFD716  7F95              rte
