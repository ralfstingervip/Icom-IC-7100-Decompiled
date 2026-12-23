; ============================================================================
; Function: boot_isr_tramp_009
; Address:  0xFFFFC92B - 0xFFFFC941 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBA4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_009:
  ; XREF IN: 0xFFFFFBA4(Code_Near_Jump)
  FFFFC92B  6E15              pushm   r1-r5
  FFFFC92D  6EEF              pushm   r14-r15
  FFFFC92F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC935  EC45              mov.l   [r4], r5
  FFFFC937  AA5C              mov.l   24h[r5], r4
  FFFFC939  7F14              jsr     r4
  FFFFC93B  6FEF              popm    r14-r15
  FFFFC93D  6F15              popm    r1-r5
  FFFFC93F  7F95              rte
