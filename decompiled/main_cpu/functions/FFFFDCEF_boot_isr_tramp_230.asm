; ============================================================================
; Function: boot_isr_tramp_230
; Address:  0xFFFFDCEF - 0xFFFFDD06 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF18 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_230:
  ; XREF IN: 0xFFFFFF18(Code_Near_Jump)
  FFFFDCEF  6E15              pushm   r1-r5
  FFFFDCF1  6EEF              pushm   r14-r15
  FFFFDCF3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDCF9  EC45              mov.l   [r4], r5
  FFFFDCFB  ED54E6            mov.l   398h[r5], r4
  FFFFDCFE  7F14              jsr     r4
  FFFFDD00  6FEF              popm    r14-r15
  FFFFDD02  6F15              popm    r1-r5
  FFFFDD04  7F95              rte
