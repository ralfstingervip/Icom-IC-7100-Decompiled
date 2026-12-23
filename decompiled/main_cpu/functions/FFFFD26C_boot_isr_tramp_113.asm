; ============================================================================
; Function: boot_isr_tramp_113
; Address:  0xFFFFD26C - 0xFFFFD283 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD44 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_113:
  ; XREF IN: 0xFFFFFD44(Code_Near_Jump)
  FFFFD26C  6E15              pushm   r1-r5
  FFFFD26E  6EEF              pushm   r14-r15
  FFFFD270  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD276  EC45              mov.l   [r4], r5
  FFFFD278  ED5471            mov.l   1C4h[r5], r4
  FFFFD27B  7F14              jsr     r4
  FFFFD27D  6FEF              popm    r14-r15
  FFFFD27F  6F15              popm    r1-r5
  FFFFD281  7F95              rte
