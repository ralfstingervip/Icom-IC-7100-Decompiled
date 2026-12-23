; ============================================================================
; Function: boot_isr_tramp_235
; Address:  0xFFFFDD62 - 0xFFFFDD79 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF2C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_235:
  ; XREF IN: 0xFFFFFF2C(Code_Near_Jump)
  FFFFDD62  6E15              pushm   r1-r5
  FFFFDD64  6EEF              pushm   r14-r15
  FFFFDD66  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD6C  EC45              mov.l   [r4], r5
  FFFFDD6E  ED54EB            mov.l   3ACh[r5], r4
  FFFFDD71  7F14              jsr     r4
  FFFFDD73  6FEF              popm    r14-r15
  FFFFDD75  6F15              popm    r1-r5
  FFFFDD77  7F95              rte
