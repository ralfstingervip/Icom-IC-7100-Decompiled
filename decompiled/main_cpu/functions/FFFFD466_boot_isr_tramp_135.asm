; ============================================================================
; Function: boot_isr_tramp_135
; Address:  0xFFFFD466 - 0xFFFFD47D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD9C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_135:
  ; XREF IN: 0xFFFFFD9C(Code_Near_Jump)
  FFFFD466  6E15              pushm   r1-r5
  FFFFD468  6EEF              pushm   r14-r15
  FFFFD46A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD470  EC45              mov.l   [r4], r5
  FFFFD472  ED5487            mov.l   21Ch[r5], r4
  FFFFD475  7F14              jsr     r4
  FFFFD477  6FEF              popm    r14-r15
  FFFFD479  6F15              popm    r1-r5
  FFFFD47B  7F95              rte
