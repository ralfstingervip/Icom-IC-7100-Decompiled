; ============================================================================
; Function: boot_isr_tramp_079
; Address:  0xFFFFCF5E - 0xFFFFCF75 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCBC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_079:
  ; XREF IN: 0xFFFFFCBC(Code_Near_Jump)
  FFFFCF5E  6E15              pushm   r1-r5
  FFFFCF60  6EEF              pushm   r14-r15
  FFFFCF62  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF68  EC45              mov.l   [r4], r5
  FFFFCF6A  ED544F            mov.l   13Ch[r5], r4
  FFFFCF6D  7F14              jsr     r4
  FFFFCF6F  6FEF              popm    r14-r15
  FFFFCF71  6F15              popm    r1-r5
  FFFFCF73  7F95              rte
