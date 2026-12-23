; ============================================================================
; Function: boot_isr_tramp_122
; Address:  0xFFFFD33B - 0xFFFFD352 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD68 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_122:
  ; XREF IN: 0xFFFFFD68(Code_Near_Jump)
  FFFFD33B  6E15              pushm   r1-r5
  FFFFD33D  6EEF              pushm   r14-r15
  FFFFD33F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD345  EC45              mov.l   [r4], r5
  FFFFD347  ED547A            mov.l   1E8h[r5], r4
  FFFFD34A  7F14              jsr     r4
  FFFFD34C  6FEF              popm    r14-r15
  FFFFD34E  6F15              popm    r1-r5
  FFFFD350  7F95              rte
