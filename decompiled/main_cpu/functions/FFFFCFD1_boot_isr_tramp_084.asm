; ============================================================================
; Function: boot_isr_tramp_084
; Address:  0xFFFFCFD1 - 0xFFFFCFE8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCD0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_084:
  ; XREF IN: 0xFFFFFCD0(Code_Near_Jump)
  FFFFCFD1  6E15              pushm   r1-r5
  FFFFCFD3  6EEF              pushm   r14-r15
  FFFFCFD5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCFDB  EC45              mov.l   [r4], r5
  FFFFCFDD  ED5454            mov.l   150h[r5], r4
  FFFFCFE0  7F14              jsr     r4
  FFFFCFE2  6FEF              popm    r14-r15
  FFFFCFE4  6F15              popm    r1-r5
  FFFFCFE6  7F95              rte
