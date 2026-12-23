; ============================================================================
; Function: boot_isr_tramp_240
; Address:  0xFFFFDDD5 - 0xFFFFDDEC (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF40 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_240:
  ; XREF IN: 0xFFFFFF40(Code_Near_Jump)
  FFFFDDD5  6E15              pushm   r1-r5
  FFFFDDD7  6EEF              pushm   r14-r15
  FFFFDDD9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDDDF  EC45              mov.l   [r4], r5
  FFFFDDE1  ED54F0            mov.l   3C0h[r5], r4
  FFFFDDE4  7F14              jsr     r4
  FFFFDDE6  6FEF              popm    r14-r15
  FFFFDDE8  6F15              popm    r1-r5
  FFFFDDEA  7F95              rte
