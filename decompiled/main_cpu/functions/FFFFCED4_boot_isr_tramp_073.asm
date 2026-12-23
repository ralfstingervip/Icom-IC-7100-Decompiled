; ============================================================================
; Function: boot_isr_tramp_073
; Address:  0xFFFFCED4 - 0xFFFFCEEB (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCA4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_073:
  ; XREF IN: 0xFFFFFCA4(Code_Near_Jump)
  FFFFCED4  6E15              pushm   r1-r5
  FFFFCED6  6EEF              pushm   r14-r15
  FFFFCED8  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCEDE  EC45              mov.l   [r4], r5
  FFFFCEE0  ED5449            mov.l   124h[r5], r4
  FFFFCEE3  7F14              jsr     r4
  FFFFCEE5  6FEF              popm    r14-r15
  FFFFCEE7  6F15              popm    r1-r5
  FFFFCEE9  7F95              rte
