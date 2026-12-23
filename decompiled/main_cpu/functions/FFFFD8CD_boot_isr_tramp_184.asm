; ============================================================================
; Function: boot_isr_tramp_184
; Address:  0xFFFFD8CD - 0xFFFFD8E4 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE60 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_184:
  ; XREF IN: 0xFFFFFE60(Code_Near_Jump)
  FFFFD8CD  6E15              pushm   r1-r5
  FFFFD8CF  6EEF              pushm   r14-r15
  FFFFD8D1  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD8D7  EC45              mov.l   [r4], r5
  FFFFD8D9  ED54B8            mov.l   2E0h[r5], r4
  FFFFD8DC  7F14              jsr     r4
  FFFFD8DE  6FEF              popm    r14-r15
  FFFFD8E0  6F15              popm    r1-r5
  FFFFD8E2  7F95              rte
