; ============================================================================
; Function: boot_isr_tramp_101
; Address:  0xFFFFD158 - 0xFFFFD16F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD14 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_101:
  ; XREF IN: 0xFFFFFD14(Code_Near_Jump)
  FFFFD158  6E15              pushm   r1-r5
  FFFFD15A  6EEF              pushm   r14-r15
  FFFFD15C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD162  EC45              mov.l   [r4], r5
  FFFFD164  ED5465            mov.l   194h[r5], r4
  FFFFD167  7F14              jsr     r4
  FFFFD169  6FEF              popm    r14-r15
  FFFFD16B  6F15              popm    r1-r5
  FFFFD16D  7F95              rte
