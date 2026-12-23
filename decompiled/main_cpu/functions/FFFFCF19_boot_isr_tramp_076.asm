; ============================================================================
; Function: boot_isr_tramp_076
; Address:  0xFFFFCF19 - 0xFFFFCF30 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCB0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_076:
  ; XREF IN: 0xFFFFFCB0(Code_Near_Jump)
  FFFFCF19  6E15              pushm   r1-r5
  FFFFCF1B  6EEF              pushm   r14-r15
  FFFFCF1D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCF23  EC45              mov.l   [r4], r5
  FFFFCF25  ED544C            mov.l   130h[r5], r4
  FFFFCF28  7F14              jsr     r4
  FFFFCF2A  6FEF              popm    r14-r15
  FFFFCF2C  6F15              popm    r1-r5
  FFFFCF2E  7F95              rte
