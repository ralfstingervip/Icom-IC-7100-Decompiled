; ============================================================================
; Function: boot_isr_tramp_185
; Address:  0xFFFFD8E4 - 0xFFFFD8FB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE64 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_185:
  ; XREF IN: 0xFFFFFE64(Code_Near_Jump)
  FFFFD8E4  6E15              pushm   r1-r5
  FFFFD8E6  6EEF              pushm   r14-r15
  FFFFD8E8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD8EE  EC45              mov.l   [r4], r5
  FFFFD8F0  ED54B9            mov.l   2E4h[r5], r4
  FFFFD8F3  7F14              jsr     r4
  FFFFD8F5  6FEF              popm    r14-r15
  FFFFD8F7  6F15              popm    r1-r5
  FFFFD8F9  7F95              rte
