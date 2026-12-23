; ============================================================================
; Function: boot_isr_tramp_194
; Address:  0xFFFFD9B3 - 0xFFFFD9CA (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE88 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_194:
  ; XREF IN: 0xFFFFFE88(Code_Near_Jump)
  FFFFD9B3  6E15              pushm   r1-r5
  FFFFD9B5  6EEF              pushm   r14-r15
  FFFFD9B7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD9BD  EC45              mov.l   [r4], r5
  FFFFD9BF  ED54C2            mov.l   308h[r5], r4
  FFFFD9C2  7F14              jsr     r4
  FFFFD9C4  6FEF              popm    r14-r15
  FFFFD9C6  6F15              popm    r1-r5
  FFFFD9C8  7F95              rte
