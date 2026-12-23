; ============================================================================
; Function: boot_isr_tramp_227
; Address:  0xFFFFDCAA - 0xFFFFDCC1 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF0C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_227:
  ; XREF IN: 0xFFFFFF0C(Code_Near_Jump)
  FFFFDCAA  6E15              pushm   r1-r5
  FFFFDCAC  6EEF              pushm   r14-r15
  FFFFDCAE  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDCB4  EC45              mov.l   [r4], r5
  FFFFDCB6  ED54E3            mov.l   38Ch[r5], r4
  FFFFDCB9  7F14              jsr     r4
  FFFFDCBB  6FEF              popm    r14-r15
  FFFFDCBD  6F15              popm    r1-r5
  FFFFDCBF  7F95              rte
