; ============================================================================
; Function: boot_isr_tramp_010
; Address:  0xFFFFC941 - 0xFFFFC957 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBA8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_010:
  ; XREF IN: 0xFFFFFBA8(Code_Near_Jump)
  FFFFC941  6E15              pushm   r1-r5
  FFFFC943  6EEF              pushm   r14-r15
  FFFFC945  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC94B  EC45              mov.l   [r4], r5
  FFFFC94D  AAD4              mov.l   28h[r5], r4
  FFFFC94F  7F14              jsr     r4
  FFFFC951  6FEF              popm    r14-r15
  FFFFC953  6F15              popm    r1-r5
  FFFFC955  7F95              rte
