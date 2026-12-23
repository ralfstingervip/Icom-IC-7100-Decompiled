; ============================================================================
; Function: boot_isr_tramp_170
; Address:  0xFFFFD78B - 0xFFFFD7A2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE28 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_170:
  ; XREF IN: 0xFFFFFE28(Code_Near_Jump)
  FFFFD78B  6E15              pushm   r1-r5
  FFFFD78D  6EEF              pushm   r14-r15
  FFFFD78F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD795  EC45              mov.l   [r4], r5
  FFFFD797  ED54AA            mov.l   2A8h[r5], r4
  FFFFD79A  7F14              jsr     r4
  FFFFD79C  6FEF              popm    r14-r15
  FFFFD79E  6F15              popm    r1-r5
  FFFFD7A0  7F95              rte
