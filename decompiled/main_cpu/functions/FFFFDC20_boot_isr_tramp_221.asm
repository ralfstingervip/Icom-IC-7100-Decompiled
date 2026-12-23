; ============================================================================
; Function: boot_isr_tramp_221
; Address:  0xFFFFDC20 - 0xFFFFDC37 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEF4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_221:
  ; XREF IN: 0xFFFFFEF4(Code_Near_Jump)
  FFFFDC20  6E15              pushm   r1-r5
  FFFFDC22  6EEF              pushm   r14-r15
  FFFFDC24  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC2A  EC45              mov.l   [r4], r5
  FFFFDC2C  ED54DD            mov.l   374h[r5], r4
  FFFFDC2F  7F14              jsr     r4
  FFFFDC31  6FEF              popm    r14-r15
  FFFFDC33  6F15              popm    r1-r5
  FFFFDC35  7F95              rte
