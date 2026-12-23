; ============================================================================
; Function: boot_isr_tramp_075
; Address:  0xFFFFCF02 - 0xFFFFCF19 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCAC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_075:
  ; XREF IN: 0xFFFFFCAC(Code_Near_Jump)
  FFFFCF02  6E15              pushm   r1-r5
  FFFFCF04  6EEF              pushm   r14-r15
  FFFFCF06  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF0C  EC45              mov.l   [r4], r5
  FFFFCF0E  ED544B            mov.l   12Ch[r5], r4
  FFFFCF11  7F14              jsr     r4
  FFFFCF13  6FEF              popm    r14-r15
  FFFFCF15  6F15              popm    r1-r5
  FFFFCF17  7F95              rte
