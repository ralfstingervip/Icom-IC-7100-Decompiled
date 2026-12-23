; ============================================================================
; Function: boot_isr_tramp_062
; Address:  0xFFFFCDD7 - 0xFFFFCDEE (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC78 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_062:
  ; XREF IN: 0xFFFFFC78(Code_Near_Jump)
  FFFFCDD7  6E15              pushm   r1-r5
  FFFFCDD9  6EEF              pushm   r14-r15
  FFFFCDDB  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCDE1  EC45              mov.l   [r4], r5
  FFFFCDE3  ED543E            mov.l   0F8h[r5], r4
  FFFFCDE6  7F14              jsr     r4
  FFFFCDE8  6FEF              popm    r14-r15
  FFFFCDEA  6F15              popm    r1-r5
  FFFFCDEC  7F95              rte
