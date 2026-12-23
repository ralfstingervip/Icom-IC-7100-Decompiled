; ============================================================================
; Function: boot_isr_tramp_016
; Address:  0xFFFFC9C5 - 0xFFFFC9DB (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBC0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_016:
  ; XREF IN: 0xFFFFFBC0(Code_Near_Jump)
  FFFFC9C5  6E15              pushm   r1-r5
  FFFFC9C7  6EEF              pushm   r14-r15
  FFFFC9C9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC9CF  EC45              mov.l   [r4], r5
  FFFFC9D1  AC54              mov.l   40h[r5], r4
  FFFFC9D3  7F14              jsr     r4
  FFFFC9D5  6FEF              popm    r14-r15
  FFFFC9D7  6F15              popm    r1-r5
  FFFFC9D9  7F95              rte
