; ============================================================================
; Function: boot_isr_tramp_014
; Address:  0xFFFFC999 - 0xFFFFC9AF (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBB8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_014:
  ; XREF IN: 0xFFFFFBB8(Code_Near_Jump)
  FFFFC999  6E15              pushm   r1-r5
  FFFFC99B  6EEF              pushm   r14-r15
  FFFFC99D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC9A3  EC45              mov.l   [r4], r5
  FFFFC9A5  ABD4              mov.l   38h[r5], r4
  FFFFC9A7  7F14              jsr     r4
  FFFFC9A9  6FEF              popm    r14-r15
  FFFFC9AB  6F15              popm    r1-r5
  FFFFC9AD  7F95              rte
