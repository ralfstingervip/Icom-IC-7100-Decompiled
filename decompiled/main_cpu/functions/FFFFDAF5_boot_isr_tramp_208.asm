; ============================================================================
; Function: boot_isr_tramp_208
; Address:  0xFFFFDAF5 - 0xFFFFDB0C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEC0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_208:
  ; XREF IN: 0xFFFFFEC0(Code_Near_Jump)
  FFFFDAF5  6E15              pushm   r1-r5
  FFFFDAF7  6EEF              pushm   r14-r15
  FFFFDAF9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDAFF  EC45              mov.l   [r4], r5
  FFFFDB01  ED54D0            mov.l   340h[r5], r4
  FFFFDB04  7F14              jsr     r4
  FFFFDB06  6FEF              popm    r14-r15
  FFFFDB08  6F15              popm    r1-r5
  FFFFDB0A  7F95              rte
