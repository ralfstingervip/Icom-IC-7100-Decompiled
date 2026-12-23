; ============================================================================
; Function: boot_isr_tramp_099
; Address:  0xFFFFD12A - 0xFFFFD141 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD0C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_099:
  ; XREF IN: 0xFFFFFD0C(Code_Near_Jump)
  FFFFD12A  6E15              pushm   r1-r5
  FFFFD12C  6EEF              pushm   r14-r15
  FFFFD12E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD134  EC45              mov.l   [r4], r5
  FFFFD136  ED5463            mov.l   18Ch[r5], r4
  FFFFD139  7F14              jsr     r4
  FFFFD13B  6FEF              popm    r14-r15
  FFFFD13D  6F15              popm    r1-r5
  FFFFD13F  7F95              rte
