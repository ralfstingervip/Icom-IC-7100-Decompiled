; ============================================================================
; Function: boot_isr_tramp_168
; Address:  0xFFFFD75D - 0xFFFFD774 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE20 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_168:
  ; XREF IN: 0xFFFFFE20(Code_Near_Jump)
  FFFFD75D  6E15              pushm   r1-r5
  FFFFD75F  6EEF              pushm   r14-r15
  FFFFD761  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD767  EC45              mov.l   [r4], r5
  FFFFD769  ED54A8            mov.l   2A0h[r5], r4
  FFFFD76C  7F14              jsr     r4
  FFFFD76E  6FEF              popm    r14-r15
  FFFFD770  6F15              popm    r1-r5
  FFFFD772  7F95              rte
