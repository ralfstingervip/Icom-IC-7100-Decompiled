; ============================================================================
; Function: boot_isr_tramp_124
; Address:  0xFFFFD369 - 0xFFFFD380 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD70 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_124:
  ; XREF IN: 0xFFFFFD70(Code_Near_Jump)
  FFFFD369  6E15              pushm   r1-r5
  FFFFD36B  6EEF              pushm   r14-r15
  FFFFD36D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD373  EC45              mov.l   [r4], r5
  FFFFD375  ED547C            mov.l   1F0h[r5], r4
  FFFFD378  7F14              jsr     r4
  FFFFD37A  6FEF              popm    r14-r15
  FFFFD37C  6F15              popm    r1-r5
  FFFFD37E  7F95              rte
