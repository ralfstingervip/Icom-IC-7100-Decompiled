; ============================================================================
; Function: boot_isr_tramp_093
; Address:  0xFFFFD0A0 - 0xFFFFD0B7 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCF4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_093:
  ; XREF IN: 0xFFFFFCF4(Code_Near_Jump)
  FFFFD0A0  6E15              pushm   r1-r5
  FFFFD0A2  6EEF              pushm   r14-r15
  FFFFD0A4  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD0AA  EC45              mov.l   [r4], r5
  FFFFD0AC  ED545D            mov.l   174h[r5], r4
  FFFFD0AF  7F14              jsr     r4
  FFFFD0B1  6FEF              popm    r14-r15
  FFFFD0B3  6F15              popm    r1-r5
  FFFFD0B5  7F95              rte
