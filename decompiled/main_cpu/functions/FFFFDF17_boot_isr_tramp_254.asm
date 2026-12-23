; ============================================================================
; Function: boot_isr_tramp_254
; Address:  0xFFFFDF17 - 0xFFFFDF2E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF78 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_254:
  ; XREF IN: 0xFFFFFF78(Code_Near_Jump)
  FFFFDF17  6E15              pushm   r1-r5
  FFFFDF19  6EEF              pushm   r14-r15
  FFFFDF1B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDF21  EC45              mov.l   [r4], r5
  FFFFDF23  ED54FE            mov.l   3F8h[r5], r4
  FFFFDF26  7F14              jsr     r4
  FFFFDF28  6FEF              popm    r14-r15
  FFFFDF2A  6F15              popm    r1-r5
  FFFFDF2C  7F95              rte
