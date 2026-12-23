; ============================================================================
; Function: boot_isr_tramp_231
; Address:  0xFFFFDD06 - 0xFFFFDD1D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF1C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_231:
  ; XREF IN: 0xFFFFFF1C(Code_Near_Jump)
  FFFFDD06  6E15              pushm   r1-r5
  FFFFDD08  6EEF              pushm   r14-r15
  FFFFDD0A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDD10  EC45              mov.l   [r4], r5
  FFFFDD12  ED54E7            mov.l   39Ch[r5], r4
  FFFFDD15  7F14              jsr     r4
  FFFFDD17  6FEF              popm    r14-r15
  FFFFDD19  6F15              popm    r1-r5
  FFFFDD1B  7F95              rte
