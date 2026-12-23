; ============================================================================
; Function: boot_isr_tramp_156
; Address:  0xFFFFD649 - 0xFFFFD660 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDF0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_156:
  ; XREF IN: 0xFFFFFDF0(Code_Near_Jump)
  FFFFD649  6E15              pushm   r1-r5
  FFFFD64B  6EEF              pushm   r14-r15
  FFFFD64D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD653  EC45              mov.l   [r4], r5
  FFFFD655  ED549C            mov.l   270h[r5], r4
  FFFFD658  7F14              jsr     r4
  FFFFD65A  6FEF              popm    r14-r15
  FFFFD65C  6F15              popm    r1-r5
  FFFFD65E  7F95              rte
