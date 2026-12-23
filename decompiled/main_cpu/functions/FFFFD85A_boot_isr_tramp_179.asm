; ============================================================================
; Function: boot_isr_tramp_179
; Address:  0xFFFFD85A - 0xFFFFD871 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE4C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_179:
  ; XREF IN: 0xFFFFFE4C(Code_Near_Jump)
  FFFFD85A  6E15              pushm   r1-r5
  FFFFD85C  6EEF              pushm   r14-r15
  FFFFD85E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD864  EC45              mov.l   [r4], r5
  FFFFD866  ED54B3            mov.l   2CCh[r5], r4
  FFFFD869  7F14              jsr     r4
  FFFFD86B  6FEF              popm    r14-r15
  FFFFD86D  6F15              popm    r1-r5
  FFFFD86F  7F95              rte
