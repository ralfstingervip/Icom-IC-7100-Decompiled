; ============================================================================
; Function: boot_isr_tramp_247
; Address:  0xFFFFDE76 - 0xFFFFDE8D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF5C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_247:
  ; XREF IN: 0xFFFFFF5C(Code_Near_Jump)
  FFFFDE76  6E15              pushm   r1-r5
  FFFFDE78  6EEF              pushm   r14-r15
  FFFFDE7A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE80  EC45              mov.l   [r4], r5
  FFFFDE82  ED54F7            mov.l   3DCh[r5], r4
  FFFFDE85  7F14              jsr     r4
  FFFFDE87  6FEF              popm    r14-r15
  FFFFDE89  6F15              popm    r1-r5
  FFFFDE8B  7F95              rte
