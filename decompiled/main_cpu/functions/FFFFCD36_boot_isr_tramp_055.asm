; ============================================================================
; Function: boot_isr_tramp_055
; Address:  0xFFFFCD36 - 0xFFFFCD4D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC5C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_055:
  ; XREF IN: 0xFFFFFC5C(Code_Near_Jump)
  FFFFCD36  6E15              pushm   r1-r5
  FFFFCD38  6EEF              pushm   r14-r15
  FFFFCD3A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD40  EC45              mov.l   [r4], r5
  FFFFCD42  ED5437            mov.l   0DCh[r5], r4
  FFFFCD45  7F14              jsr     r4
  FFFFCD47  6FEF              popm    r14-r15
  FFFFCD49  6F15              popm    r1-r5
  FFFFCD4B  7F95              rte
