; ============================================================================
; Function: boot_isr_tramp_125
; Address:  0xFFFFD380 - 0xFFFFD397 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD74 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_125:
  ; XREF IN: 0xFFFFFD74(Code_Near_Jump)
  FFFFD380  6E15              pushm   r1-r5
  FFFFD382  6EEF              pushm   r14-r15
  FFFFD384  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD38A  EC45              mov.l   [r4], r5
  FFFFD38C  ED547D            mov.l   1F4h[r5], r4
  FFFFD38F  7F14              jsr     r4
  FFFFD391  6FEF              popm    r14-r15
  FFFFD393  6F15              popm    r1-r5
  FFFFD395  7F95              rte
