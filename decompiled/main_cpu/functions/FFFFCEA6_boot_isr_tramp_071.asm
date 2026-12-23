; ============================================================================
; Function: boot_isr_tramp_071
; Address:  0xFFFFCEA6 - 0xFFFFCEBD (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC9C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_071:
  ; XREF IN: 0xFFFFFC9C(Code_Near_Jump)
  FFFFCEA6  6E15              pushm   r1-r5
  FFFFCEA8  6EEF              pushm   r14-r15
  FFFFCEAA  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCEB0  EC45              mov.l   [r4], r5
  FFFFCEB2  ED5447            mov.l   11Ch[r5], r4
  FFFFCEB5  7F14              jsr     r4
  FFFFCEB7  6FEF              popm    r14-r15
  FFFFCEB9  6F15              popm    r1-r5
  FFFFCEBB  7F95              rte
