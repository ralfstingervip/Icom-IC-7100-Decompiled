; ============================================================================
; Function: boot_isr_tramp_059
; Address:  0xFFFFCD92 - 0xFFFFCDA9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC6C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_059:
  ; XREF IN: 0xFFFFFC6C(Code_Near_Jump)
  FFFFCD92  6E15              pushm   r1-r5
  FFFFCD94  6EEF              pushm   r14-r15
  FFFFCD96  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD9C  EC45              mov.l   [r4], r5
  FFFFCD9E  ED543B            mov.l   0ECh[r5], r4
  FFFFCDA1  7F14              jsr     r4
  FFFFCDA3  6FEF              popm    r14-r15
  FFFFCDA5  6F15              popm    r1-r5
  FFFFCDA7  7F95              rte
