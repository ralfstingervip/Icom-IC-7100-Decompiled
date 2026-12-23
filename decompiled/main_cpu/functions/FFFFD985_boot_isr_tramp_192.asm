; ============================================================================
; Function: boot_isr_tramp_192
; Address:  0xFFFFD985 - 0xFFFFD99C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE80 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_192:
  ; XREF IN: 0xFFFFFE80(Code_Near_Jump)
  FFFFD985  6E15              pushm   r1-r5
  FFFFD987  6EEF              pushm   r14-r15
  FFFFD989  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD98F  EC45              mov.l   [r4], r5
  FFFFD991  ED54C0            mov.l   300h[r5], r4
  FFFFD994  7F14              jsr     r4
  FFFFD996  6FEF              popm    r14-r15
  FFFFD998  6F15              popm    r1-r5
  FFFFD99A  7F95              rte
