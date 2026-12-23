; ============================================================================
; Function: boot_isr_tramp_171
; Address:  0xFFFFD7A2 - 0xFFFFD7B9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE2C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_171:
  ; XREF IN: 0xFFFFFE2C(Code_Near_Jump)
  FFFFD7A2  6E15              pushm   r1-r5
  FFFFD7A4  6EEF              pushm   r14-r15
  FFFFD7A6  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD7AC  EC45              mov.l   [r4], r5
  FFFFD7AE  ED54AB            mov.l   2ACh[r5], r4
  FFFFD7B1  7F14              jsr     r4
  FFFFD7B3  6FEF              popm    r14-r15
  FFFFD7B5  6F15              popm    r1-r5
  FFFFD7B7  7F95              rte
