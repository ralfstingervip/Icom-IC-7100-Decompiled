; ============================================================================
; Function: boot_isr_tramp_097
; Address:  0xFFFFD0FC - 0xFFFFD113 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD04 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_097:
  ; XREF IN: 0xFFFFFD04(Code_Near_Jump)
  FFFFD0FC  6E15              pushm   r1-r5
  FFFFD0FE  6EEF              pushm   r14-r15
  FFFFD100  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD106  EC45              mov.l   [r4], r5
  FFFFD108  ED5461            mov.l   184h[r5], r4
  FFFFD10B  7F14              jsr     r4
  FFFFD10D  6FEF              popm    r14-r15
  FFFFD10F  6F15              popm    r1-r5
  FFFFD111  7F95              rte
