; ============================================================================
; Function: boot_isr_tramp_131
; Address:  0xFFFFD40A - 0xFFFFD421 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD8C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_131:
  ; XREF IN: 0xFFFFFD8C(Code_Near_Jump)
  FFFFD40A  6E15              pushm   r1-r5
  FFFFD40C  6EEF              pushm   r14-r15
  FFFFD40E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD414  EC45              mov.l   [r4], r5
  FFFFD416  ED5483            mov.l   20Ch[r5], r4
  FFFFD419  7F14              jsr     r4
  FFFFD41B  6FEF              popm    r14-r15
  FFFFD41D  6F15              popm    r1-r5
  FFFFD41F  7F95              rte
