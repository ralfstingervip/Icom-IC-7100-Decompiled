; ============================================================================
; Function: boot_isr_tramp_102
; Address:  0xFFFFD16F - 0xFFFFD186 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD18 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_102:
  ; XREF IN: 0xFFFFFD18(Code_Near_Jump)
  FFFFD16F  6E15              pushm   r1-r5
  FFFFD171  6EEF              pushm   r14-r15
  FFFFD173  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD179  EC45              mov.l   [r4], r5
  FFFFD17B  ED5466            mov.l   198h[r5], r4
  FFFFD17E  7F14              jsr     r4
  FFFFD180  6FEF              popm    r14-r15
  FFFFD182  6F15              popm    r1-r5
  FFFFD184  7F95              rte
