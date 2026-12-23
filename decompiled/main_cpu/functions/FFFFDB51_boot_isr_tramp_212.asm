; ============================================================================
; Function: boot_isr_tramp_212
; Address:  0xFFFFDB51 - 0xFFFFDB68 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFED0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_212:
  ; XREF IN: 0xFFFFFED0(Code_Near_Jump)
  FFFFDB51  6E15              pushm   r1-r5
  FFFFDB53  6EEF              pushm   r14-r15
  FFFFDB55  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDB5B  EC45              mov.l   [r4], r5
  FFFFDB5D  ED54D4            mov.l   350h[r5], r4
  FFFFDB60  7F14              jsr     r4
  FFFFDB62  6FEF              popm    r14-r15
  FFFFDB64  6F15              popm    r1-r5
  FFFFDB66  7F95              rte
