; ============================================================================
; Function: boot_isr_tramp_085
; Address:  0xFFFFCFE8 - 0xFFFFCFFF (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCD4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_085:
  ; XREF IN: 0xFFFFFCD4(Code_Near_Jump)
  FFFFCFE8  6E15              pushm   r1-r5
  FFFFCFEA  6EEF              pushm   r14-r15
  FFFFCFEC  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCFF2  EC45              mov.l   [r4], r5
  FFFFCFF4  ED5455            mov.l   154h[r5], r4
  FFFFCFF7  7F14              jsr     r4
  FFFFCFF9  6FEF              popm    r14-r15
  FFFFCFFB  6F15              popm    r1-r5
  FFFFCFFD  7F95              rte
