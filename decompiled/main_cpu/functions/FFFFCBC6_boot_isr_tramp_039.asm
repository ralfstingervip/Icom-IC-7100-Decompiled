; ============================================================================
; Function: boot_isr_tramp_039
; Address:  0xFFFFCBC6 - 0xFFFFCBDD (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC1C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_039:
  ; XREF IN: 0xFFFFFC1C(Code_Near_Jump)
  FFFFCBC6  6E15              pushm   r1-r5
  FFFFCBC8  6EEF              pushm   r14-r15
  FFFFCBCA  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCBD0  EC45              mov.l   [r4], r5
  FFFFCBD2  ED5427            mov.l   9Ch[r5], r4
  FFFFCBD5  7F14              jsr     r4
  FFFFCBD7  6FEF              popm    r14-r15
  FFFFCBD9  6F15              popm    r1-r5
  FFFFCBDB  7F95              rte
