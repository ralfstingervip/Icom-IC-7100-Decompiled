; ============================================================================
; Function: boot_isr_tramp_058
; Address:  0xFFFFCD7B - 0xFFFFCD92 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC68 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_058:
  ; XREF IN: 0xFFFFFC68(Code_Near_Jump)
  FFFFCD7B  6E15              pushm   r1-r5
  FFFFCD7D  6EEF              pushm   r14-r15
  FFFFCD7F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD85  EC45              mov.l   [r4], r5
  FFFFCD87  ED543A            mov.l   0E8h[r5], r4
  FFFFCD8A  7F14              jsr     r4
  FFFFCD8C  6FEF              popm    r14-r15
  FFFFCD8E  6F15              popm    r1-r5
  FFFFCD90  7F95              rte
