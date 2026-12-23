; ============================================================================
; Function: boot_isr_tramp_043
; Address:  0xFFFFCC22 - 0xFFFFCC39 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC2C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_043:
  ; XREF IN: 0xFFFFFC2C(Code_Near_Jump)
  FFFFCC22  6E15              pushm   r1-r5
  FFFFCC24  6EEF              pushm   r14-r15
  FFFFCC26  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC2C  EC45              mov.l   [r4], r5
  FFFFCC2E  ED542B            mov.l   0ACh[r5], r4
  FFFFCC31  7F14              jsr     r4
  FFFFCC33  6FEF              popm    r14-r15
  FFFFCC35  6F15              popm    r1-r5
  FFFFCC37  7F95              rte
