; ============================================================================
; Function: boot_isr_tramp_114
; Address:  0xFFFFD283 - 0xFFFFD29A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD48 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_114:
  ; XREF IN: 0xFFFFFD48(Code_Near_Jump)
  FFFFD283  6E15              pushm   r1-r5
  FFFFD285  6EEF              pushm   r14-r15
  FFFFD287  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD28D  EC45              mov.l   [r4], r5
  FFFFD28F  ED5472            mov.l   1C8h[r5], r4
  FFFFD292  7F14              jsr     r4
  FFFFD294  6FEF              popm    r14-r15
  FFFFD296  6F15              popm    r1-r5
  FFFFD298  7F95              rte
