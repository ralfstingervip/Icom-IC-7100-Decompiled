; ============================================================================
; Function: boot_isr_tramp_080
; Address:  0xFFFFCF75 - 0xFFFFCF8C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCC0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_080:
  ; XREF IN: 0xFFFFFCC0(Code_Near_Jump)
  FFFFCF75  6E15              pushm   r1-r5
  FFFFCF77  6EEF              pushm   r14-r15
  FFFFCF79  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF7F  EC45              mov.l   [r4], r5
  FFFFCF81  ED5450            mov.l   140h[r5], r4
  FFFFCF84  7F14              jsr     r4
  FFFFCF86  6FEF              popm    r14-r15
  FFFFCF88  6F15              popm    r1-r5
  FFFFCF8A  7F95              rte
