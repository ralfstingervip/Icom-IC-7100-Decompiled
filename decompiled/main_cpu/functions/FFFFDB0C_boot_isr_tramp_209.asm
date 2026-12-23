; ============================================================================
; Function: boot_isr_tramp_209
; Address:  0xFFFFDB0C - 0xFFFFDB23 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEC4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_209:
  ; XREF IN: 0xFFFFFEC4(Code_Near_Jump)
  FFFFDB0C  6E15              pushm   r1-r5
  FFFFDB0E  6EEF              pushm   r14-r15
  FFFFDB10  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDB16  EC45              mov.l   [r4], r5
  FFFFDB18  ED54D1            mov.l   344h[r5], r4
  FFFFDB1B  7F14              jsr     r4
  FFFFDB1D  6FEF              popm    r14-r15
  FFFFDB1F  6F15              popm    r1-r5
  FFFFDB21  7F95              rte
