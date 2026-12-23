; ============================================================================
; Function: boot_isr_tramp_183
; Address:  0xFFFFD8B6 - 0xFFFFD8CD (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE5C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_183:
  ; XREF IN: 0xFFFFFE5C(Code_Near_Jump)
  FFFFD8B6  6E15              pushm   r1-r5
  FFFFD8B8  6EEF              pushm   r14-r15
  FFFFD8BA  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD8C0  EC45              mov.l   [r4], r5
  FFFFD8C2  ED54B7            mov.l   2DCh[r5], r4
  FFFFD8C5  7F14              jsr     r4
  FFFFD8C7  6FEF              popm    r14-r15
  FFFFD8C9  6F15              popm    r1-r5
  FFFFD8CB  7F95              rte
