; ============================================================================
; Function: boot_isr_tramp_012
; Address:  0xFFFFC96D - 0xFFFFC983 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBB0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_012:
  ; XREF IN: 0xFFFFFBB0(Code_Near_Jump)
  FFFFC96D  6E15              pushm   r1-r5
  FFFFC96F  6EEF              pushm   r14-r15
  FFFFC971  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC977  EC45              mov.l   [r4], r5
  FFFFC979  AB54              mov.l   30h[r5], r4
  FFFFC97B  7F14              jsr     r4
  FFFFC97D  6FEF              popm    r14-r15
  FFFFC97F  6F15              popm    r1-r5
  FFFFC981  7F95              rte
