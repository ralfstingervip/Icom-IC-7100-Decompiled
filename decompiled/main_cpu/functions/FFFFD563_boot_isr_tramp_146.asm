; ============================================================================
; Function: boot_isr_tramp_146
; Address:  0xFFFFD563 - 0xFFFFD57A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDC8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_146:
  ; XREF IN: 0xFFFFFDC8(Code_Near_Jump)
  FFFFD563  6E15              pushm   r1-r5
  FFFFD565  6EEF              pushm   r14-r15
  FFFFD567  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD56D  EC45              mov.l   [r4], r5
  FFFFD56F  ED5492            mov.l   248h[r5], r4
  FFFFD572  7F14              jsr     r4
  FFFFD574  6FEF              popm    r14-r15
  FFFFD576  6F15              popm    r1-r5
  FFFFD578  7F95              rte
