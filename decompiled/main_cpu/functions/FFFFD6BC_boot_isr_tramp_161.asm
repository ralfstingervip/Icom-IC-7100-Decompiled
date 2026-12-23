; ============================================================================
; Function: boot_isr_tramp_161
; Address:  0xFFFFD6BC - 0xFFFFD6D3 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE04 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_161:
  ; XREF IN: 0xFFFFFE04(Code_Near_Jump)
  FFFFD6BC  6E15              pushm   r1-r5
  FFFFD6BE  6EEF              pushm   r14-r15
  FFFFD6C0  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD6C6  EC45              mov.l   [r4], r5
  FFFFD6C8  ED54A1            mov.l   284h[r5], r4
  FFFFD6CB  7F14              jsr     r4
  FFFFD6CD  6FEF              popm    r14-r15
  FFFFD6CF  6F15              popm    r1-r5
  FFFFD6D1  7F95              rte
