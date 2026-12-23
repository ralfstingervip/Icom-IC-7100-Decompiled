; ============================================================================
; Function: boot_isr_tramp_077
; Address:  0xFFFFCF30 - 0xFFFFCF47 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCB4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_077:
  ; XREF IN: 0xFFFFFCB4(Code_Near_Jump)
  FFFFCF30  6E15              pushm   r1-r5
  FFFFCF32  6EEF              pushm   r14-r15
  FFFFCF34  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF3A  EC45              mov.l   [r4], r5
  FFFFCF3C  ED544D            mov.l   134h[r5], r4
  FFFFCF3F  7F14              jsr     r4
  FFFFCF41  6FEF              popm    r14-r15
  FFFFCF43  6F15              popm    r1-r5
  FFFFCF45  7F95              rte
