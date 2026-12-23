; ============================================================================
; Function: boot_isr_tramp_204
; Address:  0xFFFFDA99 - 0xFFFFDAB0 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEB0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_204:
  ; XREF IN: 0xFFFFFEB0(Code_Near_Jump)
  FFFFDA99  6E15              pushm   r1-r5
  FFFFDA9B  6EEF              pushm   r14-r15
  FFFFDA9D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDAA3  EC45              mov.l   [r4], r5
  FFFFDAA5  ED54CC            mov.l   330h[r5], r4
  FFFFDAA8  7F14              jsr     r4
  FFFFDAAA  6FEF              popm    r14-r15
  FFFFDAAC  6F15              popm    r1-r5
  FFFFDAAE  7F95              rte
