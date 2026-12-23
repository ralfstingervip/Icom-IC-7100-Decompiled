; ============================================================================
; Function: boot_isr_tramp_038
; Address:  0xFFFFCBAF - 0xFFFFCBC6 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC18 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_038:
  ; XREF IN: 0xFFFFFC18(Code_Near_Jump)
  FFFFCBAF  6E15              pushm   r1-r5
  FFFFCBB1  6EEF              pushm   r14-r15
  FFFFCBB3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCBB9  EC45              mov.l   [r4], r5
  FFFFCBBB  ED5426            mov.l   98h[r5], r4
  FFFFCBBE  7F14              jsr     r4
  FFFFCBC0  6FEF              popm    r14-r15
  FFFFCBC2  6F15              popm    r1-r5
  FFFFCBC4  7F95              rte
