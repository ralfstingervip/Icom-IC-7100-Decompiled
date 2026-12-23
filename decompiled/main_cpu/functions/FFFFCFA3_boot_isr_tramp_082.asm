; ============================================================================
; Function: boot_isr_tramp_082
; Address:  0xFFFFCFA3 - 0xFFFFCFBA (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCC8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_082:
  ; XREF IN: 0xFFFFFCC8(Code_Near_Jump)
  FFFFCFA3  6E15              pushm   r1-r5
  FFFFCFA5  6EEF              pushm   r14-r15
  FFFFCFA7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCFAD  EC45              mov.l   [r4], r5
  FFFFCFAF  ED5452            mov.l   148h[r5], r4
  FFFFCFB2  7F14              jsr     r4
  FFFFCFB4  6FEF              popm    r14-r15
  FFFFCFB6  6F15              popm    r1-r5
  FFFFCFB8  7F95              rte
