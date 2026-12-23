; ============================================================================
; Function: boot_isr_tramp_000
; Address:  0xFFFFC865 - 0xFFFFC87B (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB80 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_000:
  ; XREF IN: 0xFFFFFB80(Code_Near_Jump)
  FFFFC865  6E15              pushm   r1-r5
  FFFFC867  6EEF              pushm   r14-r15
  FFFFC869  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC86F  EC45              mov.l   [r4], r5
  FFFFC871  EC54              mov.l   [r5], r4
  FFFFC873  7F14              jsr     r4
  FFFFC875  6FEF              popm    r14-r15
  FFFFC877  6F15              popm    r1-r5
  FFFFC879  7F95              rte
