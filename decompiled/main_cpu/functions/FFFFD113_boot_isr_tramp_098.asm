; ============================================================================
; Function: boot_isr_tramp_098
; Address:  0xFFFFD113 - 0xFFFFD12A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD08 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_098:
  ; XREF IN: 0xFFFFFD08(Code_Near_Jump)
  FFFFD113  6E15              pushm   r1-r5
  FFFFD115  6EEF              pushm   r14-r15
  FFFFD117  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD11D  EC45              mov.l   [r4], r5
  FFFFD11F  ED5462            mov.l   188h[r5], r4
  FFFFD122  7F14              jsr     r4
  FFFFD124  6FEF              popm    r14-r15
  FFFFD126  6F15              popm    r1-r5
  FFFFD128  7F95              rte
