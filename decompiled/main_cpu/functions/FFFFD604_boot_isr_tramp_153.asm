; ============================================================================
; Function: boot_isr_tramp_153
; Address:  0xFFFFD604 - 0xFFFFD61B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDE4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_153:
  ; XREF IN: 0xFFFFFDE4(Code_Near_Jump)
  FFFFD604  6E15              pushm   r1-r5
  FFFFD606  6EEF              pushm   r14-r15
  FFFFD608  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD60E  EC45              mov.l   [r4], r5
  FFFFD610  ED5499            mov.l   264h[r5], r4
  FFFFD613  7F14              jsr     r4
  FFFFD615  6FEF              popm    r14-r15
  FFFFD617  6F15              popm    r1-r5
  FFFFD619  7F95              rte
