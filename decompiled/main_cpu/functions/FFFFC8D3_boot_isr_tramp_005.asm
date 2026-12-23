; ============================================================================
; Function: boot_isr_tramp_005
; Address:  0xFFFFC8D3 - 0xFFFFC8E9 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB94 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_005:
  ; XREF IN: 0xFFFFFB94(Code_Near_Jump)
  FFFFC8D3  6E15              pushm   r1-r5
  FFFFC8D5  6EEF              pushm   r14-r15
  FFFFC8D7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC8DD  EC45              mov.l   [r4], r5
  FFFFC8DF  A95C              mov.l   14h[r5], r4
  FFFFC8E1  7F14              jsr     r4
  FFFFC8E3  6FEF              popm    r14-r15
  FFFFC8E5  6F15              popm    r1-r5
  FFFFC8E7  7F95              rte
