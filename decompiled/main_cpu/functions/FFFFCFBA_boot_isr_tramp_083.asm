; ============================================================================
; Function: boot_isr_tramp_083
; Address:  0xFFFFCFBA - 0xFFFFCFD1 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCCC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_083:
  ; XREF IN: 0xFFFFFCCC(Code_Near_Jump)
  FFFFCFBA  6E15              pushm   r1-r5
  FFFFCFBC  6EEF              pushm   r14-r15
  FFFFCFBE  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCFC4  EC45              mov.l   [r4], r5
  FFFFCFC6  ED5453            mov.l   14Ch[r5], r4
  FFFFCFC9  7F14              jsr     r4
  FFFFCFCB  6FEF              popm    r14-r15
  FFFFCFCD  6F15              popm    r1-r5
  FFFFCFCF  7F95              rte
