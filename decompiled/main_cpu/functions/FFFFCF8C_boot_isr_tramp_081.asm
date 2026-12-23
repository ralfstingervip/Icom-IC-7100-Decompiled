; ============================================================================
; Function: boot_isr_tramp_081
; Address:  0xFFFFCF8C - 0xFFFFCFA3 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCC4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_081:
  ; XREF IN: 0xFFFFFCC4(Code_Near_Jump)
  FFFFCF8C  6E15              pushm   r1-r5
  FFFFCF8E  6EEF              pushm   r14-r15
  FFFFCF90  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF96  EC45              mov.l   [r4], r5
  FFFFCF98  ED5451            mov.l   144h[r5], r4
  FFFFCF9B  7F14              jsr     r4
  FFFFCF9D  6FEF              popm    r14-r15
  FFFFCF9F  6F15              popm    r1-r5
  FFFFCFA1  7F95              rte
