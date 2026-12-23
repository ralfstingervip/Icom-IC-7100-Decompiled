; ============================================================================
; Function: boot_isr_tramp_078
; Address:  0xFFFFCF47 - 0xFFFFCF5E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCB8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_078:
  ; XREF IN: 0xFFFFFCB8(Code_Near_Jump)
  FFFFCF47  6E15              pushm   r1-r5
  FFFFCF49  6EEF              pushm   r14-r15
  FFFFCF4B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF51  EC45              mov.l   [r4], r5
  FFFFCF53  ED544E            mov.l   138h[r5], r4
  FFFFCF56  7F14              jsr     r4
  FFFFCF58  6FEF              popm    r14-r15
  FFFFCF5A  6F15              popm    r1-r5
  FFFFCF5C  7F95              rte
