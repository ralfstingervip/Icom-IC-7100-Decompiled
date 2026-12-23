; ============================================================================
; Function: boot_isr_tramp_238
; Address:  0xFFFFDDA7 - 0xFFFFDDBE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF38 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_238:
  ; XREF IN: 0xFFFFFF38(Code_Near_Jump)
  FFFFDDA7  6E15              pushm   r1-r5
  FFFFDDA9  6EEF              pushm   r14-r15
  FFFFDDAB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDDB1  EC45              mov.l   [r4], r5
  FFFFDDB3  ED54EE            mov.l   3B8h[r5], r4
  FFFFDDB6  7F14              jsr     r4
  FFFFDDB8  6FEF              popm    r14-r15
  FFFFDDBA  6F15              popm    r1-r5
  FFFFDDBC  7F95              rte
