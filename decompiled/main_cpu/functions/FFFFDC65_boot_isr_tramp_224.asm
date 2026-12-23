; ============================================================================
; Function: boot_isr_tramp_224
; Address:  0xFFFFDC65 - 0xFFFFDC7C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF00 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_224:
  ; XREF IN: 0xFFFFFF00(Code_Near_Jump)
  FFFFDC65  6E15              pushm   r1-r5
  FFFFDC67  6EEF              pushm   r14-r15
  FFFFDC69  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC6F  EC45              mov.l   [r4], r5
  FFFFDC71  ED54E0            mov.l   380h[r5], r4
  FFFFDC74  7F14              jsr     r4
  FFFFDC76  6FEF              popm    r14-r15
  FFFFDC78  6F15              popm    r1-r5
  FFFFDC7A  7F95              rte
