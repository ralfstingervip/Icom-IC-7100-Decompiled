; ============================================================================
; Function: boot_isr_tramp_222
; Address:  0xFFFFDC37 - 0xFFFFDC4E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEF8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_222:
  ; XREF IN: 0xFFFFFEF8(Code_Near_Jump)
  FFFFDC37  6E15              pushm   r1-r5
  FFFFDC39  6EEF              pushm   r14-r15
  FFFFDC3B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC41  EC45              mov.l   [r4], r5
  FFFFDC43  ED54DE            mov.l   378h[r5], r4
  FFFFDC46  7F14              jsr     r4
  FFFFDC48  6FEF              popm    r14-r15
  FFFFDC4A  6F15              popm    r1-r5
  FFFFDC4C  7F95              rte
