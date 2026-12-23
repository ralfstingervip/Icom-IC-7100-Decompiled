; ============================================================================
; Function: boot_isr_tramp_002
; Address:  0xFFFFC891 - 0xFFFFC8A7 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFB88 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_002:
  ; XREF IN: 0xFFFFFB88(Code_Near_Jump)
  FFFFC891  6E15              pushm   r1-r5
  FFFFC893  6EEF              pushm   r14-r15
  FFFFC895  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFC89B  EC45              mov.l   [r4], r5
  FFFFC89D  A8D4              mov.l   8[r5], r4
  FFFFC89F  7F14              jsr     r4
  FFFFC8A1  6FEF              popm    r14-r15
  FFFFC8A3  6F15              popm    r1-r5
  FFFFC8A5  7F95              rte
