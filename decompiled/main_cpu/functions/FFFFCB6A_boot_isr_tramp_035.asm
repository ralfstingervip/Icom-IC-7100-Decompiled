; ============================================================================
; Function: boot_isr_tramp_035
; Address:  0xFFFFCB6A - 0xFFFFCB81 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC0C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_035:
  ; XREF IN: 0xFFFFFC0C(Code_Near_Jump)
  FFFFCB6A  6E15              pushm   r1-r5
  FFFFCB6C  6EEF              pushm   r14-r15
  FFFFCB6E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB74  EC45              mov.l   [r4], r5
  FFFFCB76  ED5423            mov.l   8Ch[r5], r4
  FFFFCB79  7F14              jsr     r4
  FFFFCB7B  6FEF              popm    r14-r15
  FFFFCB7D  6F15              popm    r1-r5
  FFFFCB7F  7F95              rte
