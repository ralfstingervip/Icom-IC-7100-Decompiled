; ============================================================================
; Function: boot_isr_tramp_242
; Address:  0xFFFFDE03 - 0xFFFFDE1A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF48 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_242:
  ; XREF IN: 0xFFFFFF48(Code_Near_Jump)
  FFFFDE03  6E15              pushm   r1-r5
  FFFFDE05  6EEF              pushm   r14-r15
  FFFFDE07  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE0D  EC45              mov.l   [r4], r5
  FFFFDE0F  ED54F2            mov.l   3C8h[r5], r4
  FFFFDE12  7F14              jsr     r4
  FFFFDE14  6FEF              popm    r14-r15
  FFFFDE16  6F15              popm    r1-r5
  FFFFDE18  7F95              rte
