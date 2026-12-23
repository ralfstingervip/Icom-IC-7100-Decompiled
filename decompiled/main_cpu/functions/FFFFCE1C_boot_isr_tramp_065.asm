; ============================================================================
; Function: boot_isr_tramp_065
; Address:  0xFFFFCE1C - 0xFFFFCE33 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC84 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_065:
  ; XREF IN: 0xFFFFFC84(Code_Near_Jump)
  FFFFCE1C  6E15              pushm   r1-r5
  FFFFCE1E  6EEF              pushm   r14-r15
  FFFFCE20  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE26  EC45              mov.l   [r4], r5
  FFFFCE28  ED5441            mov.l   104h[r5], r4
  FFFFCE2B  7F14              jsr     r4
  FFFFCE2D  6FEF              popm    r14-r15
  FFFFCE2F  6F15              popm    r1-r5
  FFFFCE31  7F95              rte
