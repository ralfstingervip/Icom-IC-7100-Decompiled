; ============================================================================
; Function: boot_isr_tramp_199
; Address:  0xFFFFDA26 - 0xFFFFDA3D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE9C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_199:
  ; XREF IN: 0xFFFFFE9C(Code_Near_Jump)
  FFFFDA26  6E15              pushm   r1-r5
  FFFFDA28  6EEF              pushm   r14-r15
  FFFFDA2A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA30  EC45              mov.l   [r4], r5
  FFFFDA32  ED54C7            mov.l   31Ch[r5], r4
  FFFFDA35  7F14              jsr     r4
  FFFFDA37  6FEF              popm    r14-r15
  FFFFDA39  6F15              popm    r1-r5
  FFFFDA3B  7F95              rte
