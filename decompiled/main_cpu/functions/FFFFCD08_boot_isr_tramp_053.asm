; ============================================================================
; Function: boot_isr_tramp_053
; Address:  0xFFFFCD08 - 0xFFFFCD1F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC54 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_053:
  ; XREF IN: 0xFFFFFC54(Code_Near_Jump)
  FFFFCD08  6E15              pushm   r1-r5
  FFFFCD0A  6EEF              pushm   r14-r15
  FFFFCD0C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD12  EC45              mov.l   [r4], r5
  FFFFCD14  ED5435            mov.l   0D4h[r5], r4
  FFFFCD17  7F14              jsr     r4
  FFFFCD19  6FEF              popm    r14-r15
  FFFFCD1B  6F15              popm    r1-r5
  FFFFCD1D  7F95              rte
