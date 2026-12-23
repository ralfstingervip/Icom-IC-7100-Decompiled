; ============================================================================
; Function: boot_isr_tramp_116
; Address:  0xFFFFD2B1 - 0xFFFFD2C8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD50 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_116:
  ; XREF IN: 0xFFFFFD50(Code_Near_Jump)
  FFFFD2B1  6E15              pushm   r1-r5
  FFFFD2B3  6EEF              pushm   r14-r15
  FFFFD2B5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD2BB  EC45              mov.l   [r4], r5
  FFFFD2BD  ED5474            mov.l   1D0h[r5], r4
  FFFFD2C0  7F14              jsr     r4
  FFFFD2C2  6FEF              popm    r14-r15
  FFFFD2C4  6F15              popm    r1-r5
  FFFFD2C6  7F95              rte
