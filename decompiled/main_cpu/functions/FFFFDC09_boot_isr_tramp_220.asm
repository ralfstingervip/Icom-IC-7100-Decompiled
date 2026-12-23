; ============================================================================
; Function: boot_isr_tramp_220
; Address:  0xFFFFDC09 - 0xFFFFDC20 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEF0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_220:
  ; XREF IN: 0xFFFFFEF0(Code_Near_Jump)
  FFFFDC09  6E15              pushm   r1-r5
  FFFFDC0B  6EEF              pushm   r14-r15
  FFFFDC0D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC13  EC45              mov.l   [r4], r5
  FFFFDC15  ED54DC            mov.l   370h[r5], r4
  FFFFDC18  7F14              jsr     r4
  FFFFDC1A  6FEF              popm    r14-r15
  FFFFDC1C  6F15              popm    r1-r5
  FFFFDC1E  7F95              rte
