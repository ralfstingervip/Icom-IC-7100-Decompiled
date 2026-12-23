; ============================================================================
; Function: boot_isr_tramp_201
; Address:  0xFFFFDA54 - 0xFFFFDA6B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEA4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_201:
  ; XREF IN: 0xFFFFFEA4(Code_Near_Jump)
  FFFFDA54  6E15              pushm   r1-r5
  FFFFDA56  6EEF              pushm   r14-r15
  FFFFDA58  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA5E  EC45              mov.l   [r4], r5
  FFFFDA60  ED54C9            mov.l   324h[r5], r4
  FFFFDA63  7F14              jsr     r4
  FFFFDA65  6FEF              popm    r14-r15
  FFFFDA67  6F15              popm    r1-r5
  FFFFDA69  7F95              rte
