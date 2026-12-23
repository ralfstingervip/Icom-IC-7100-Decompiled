; ============================================================================
; Function: boot_isr_tramp_176
; Address:  0xFFFFD815 - 0xFFFFD82C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE40 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_176:
  ; XREF IN: 0xFFFFFE40(Code_Near_Jump)
  FFFFD815  6E15              pushm   r1-r5
  FFFFD817  6EEF              pushm   r14-r15
  FFFFD819  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD81F  EC45              mov.l   [r4], r5
  FFFFD821  ED54B0            mov.l   2C0h[r5], r4
  FFFFD824  7F14              jsr     r4
  FFFFD826  6FEF              popm    r14-r15
  FFFFD828  6F15              popm    r1-r5
  FFFFD82A  7F95              rte
