; ============================================================================
; Function: boot_isr_tramp_031
; Address:  0xFFFFCB0F - 0xFFFFCB25 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBFC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_031:
  ; XREF IN: 0xFFFFFBFC(Code_Near_Jump)
  FFFFCB0F  6E15              pushm   r1-r5
  FFFFCB11  6EEF              pushm   r14-r15
  FFFFCB13  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB19  EC45              mov.l   [r4], r5
  FFFFCB1B  AFDC              mov.l   7Ch[r5], r4
  FFFFCB1D  7F14              jsr     r4
  FFFFCB1F  6FEF              popm    r14-r15
  FFFFCB21  6F15              popm    r1-r5
  FFFFCB23  7F95              rte
