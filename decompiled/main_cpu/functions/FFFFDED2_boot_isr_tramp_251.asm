; ============================================================================
; Function: boot_isr_tramp_251
; Address:  0xFFFFDED2 - 0xFFFFDEE9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF6C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_251:
  ; XREF IN: 0xFFFFFF6C(Code_Near_Jump)
  FFFFDED2  6E15              pushm   r1-r5
  FFFFDED4  6EEF              pushm   r14-r15
  FFFFDED6  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDEDC  EC45              mov.l   [r4], r5
  FFFFDEDE  ED54FB            mov.l   3ECh[r5], r4
  FFFFDEE1  7F14              jsr     r4
  FFFFDEE3  6FEF              popm    r14-r15
  FFFFDEE5  6F15              popm    r1-r5
  FFFFDEE7  7F95              rte
