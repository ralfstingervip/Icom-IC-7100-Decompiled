; ============================================================================
; Function: boot_isr_tramp_193
; Address:  0xFFFFD99C - 0xFFFFD9B3 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE84 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_193:
  ; XREF IN: 0xFFFFFE84(Code_Near_Jump)
  FFFFD99C  6E15              pushm   r1-r5
  FFFFD99E  6EEF              pushm   r14-r15
  FFFFD9A0  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD9A6  EC45              mov.l   [r4], r5
  FFFFD9A8  ED54C1            mov.l   304h[r5], r4
  FFFFD9AB  7F14              jsr     r4
  FFFFD9AD  6FEF              popm    r14-r15
  FFFFD9AF  6F15              popm    r1-r5
  FFFFD9B1  7F95              rte
