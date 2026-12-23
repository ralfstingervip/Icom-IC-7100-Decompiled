; ============================================================================
; Function: boot_isr_tramp_121
; Address:  0xFFFFD324 - 0xFFFFD33B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD64 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_121:
  ; XREF IN: 0xFFFFFD64(Code_Near_Jump)
  FFFFD324  6E15              pushm   r1-r5
  FFFFD326  6EEF              pushm   r14-r15
  FFFFD328  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD32E  EC45              mov.l   [r4], r5
  FFFFD330  ED5479            mov.l   1E4h[r5], r4
  FFFFD333  7F14              jsr     r4
  FFFFD335  6FEF              popm    r14-r15
  FFFFD337  6F15              popm    r1-r5
  FFFFD339  7F95              rte
