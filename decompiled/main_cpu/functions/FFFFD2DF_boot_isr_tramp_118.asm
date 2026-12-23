; ============================================================================
; Function: boot_isr_tramp_118
; Address:  0xFFFFD2DF - 0xFFFFD2F6 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD58 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_118:
  ; XREF IN: 0xFFFFFD58(Code_Near_Jump)
  FFFFD2DF  6E15              pushm   r1-r5
  FFFFD2E1  6EEF              pushm   r14-r15
  FFFFD2E3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD2E9  EC45              mov.l   [r4], r5
  FFFFD2EB  ED5476            mov.l   1D8h[r5], r4
  FFFFD2EE  7F14              jsr     r4
  FFFFD2F0  6FEF              popm    r14-r15
  FFFFD2F2  6F15              popm    r1-r5
  FFFFD2F4  7F95              rte
