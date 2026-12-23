; ============================================================================
; Function: boot_isr_tramp_173
; Address:  0xFFFFD7D0 - 0xFFFFD7E7 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE34 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_173:
  ; XREF IN: 0xFFFFFE34(Code_Near_Jump)
  FFFFD7D0  6E15              pushm   r1-r5
  FFFFD7D2  6EEF              pushm   r14-r15
  FFFFD7D4  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD7DA  EC45              mov.l   [r4], r5
  FFFFD7DC  ED54AD            mov.l   2B4h[r5], r4
  FFFFD7DF  7F14              jsr     r4
  FFFFD7E1  6FEF              popm    r14-r15
  FFFFD7E3  6F15              popm    r1-r5
  FFFFD7E5  7F95              rte
