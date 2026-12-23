; ============================================================================
; Function: boot_isr_tramp_115
; Address:  0xFFFFD29A - 0xFFFFD2B1 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD4C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_115:
  ; XREF IN: 0xFFFFFD4C(Code_Near_Jump)
  FFFFD29A  6E15              pushm   r1-r5
  FFFFD29C  6EEF              pushm   r14-r15
  FFFFD29E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD2A4  EC45              mov.l   [r4], r5
  FFFFD2A6  ED5473            mov.l   1CCh[r5], r4
  FFFFD2A9  7F14              jsr     r4
  FFFFD2AB  6FEF              popm    r14-r15
  FFFFD2AD  6F15              popm    r1-r5
  FFFFD2AF  7F95              rte
