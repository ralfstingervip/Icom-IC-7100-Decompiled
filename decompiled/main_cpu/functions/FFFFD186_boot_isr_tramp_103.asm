; ============================================================================
; Function: boot_isr_tramp_103
; Address:  0xFFFFD186 - 0xFFFFD19D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD1C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_103:
  ; XREF IN: 0xFFFFFD1C(Code_Near_Jump)
  FFFFD186  6E15              pushm   r1-r5
  FFFFD188  6EEF              pushm   r14-r15
  FFFFD18A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD190  EC45              mov.l   [r4], r5
  FFFFD192  ED5467            mov.l   19Ch[r5], r4
  FFFFD195  7F14              jsr     r4
  FFFFD197  6FEF              popm    r14-r15
  FFFFD199  6F15              popm    r1-r5
  FFFFD19B  7F95              rte
