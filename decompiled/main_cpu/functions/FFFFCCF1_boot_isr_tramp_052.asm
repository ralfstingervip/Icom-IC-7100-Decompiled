; ============================================================================
; Function: boot_isr_tramp_052
; Address:  0xFFFFCCF1 - 0xFFFFCD08 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC50 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_052:
  ; XREF IN: 0xFFFFFC50(Code_Near_Jump)
  FFFFCCF1  6E15              pushm   r1-r5
  FFFFCCF3  6EEF              pushm   r14-r15
  FFFFCCF5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCCFB  EC45              mov.l   [r4], r5
  FFFFCCFD  ED5434            mov.l   0D0h[r5], r4
  FFFFCD00  7F14              jsr     r4
  FFFFCD02  6FEF              popm    r14-r15
  FFFFCD04  6F15              popm    r1-r5
  FFFFCD06  7F95              rte
