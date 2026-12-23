; ============================================================================
; Function: boot_isr_tramp_024
; Address:  0xFFFFCA75 - 0xFFFFCA8B (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFBE0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_024:
  ; XREF IN: 0xFFFFFBE0(Code_Near_Jump)
  FFFFCA75  6E15              pushm   r1-r5
  FFFFCA77  6EEF              pushm   r14-r15
  FFFFCA79  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCA7F  EC45              mov.l   [r4], r5
  FFFFCA81  AE54              mov.l   60h[r5], r4
  FFFFCA83  7F14              jsr     r4
  FFFFCA85  6FEF              popm    r14-r15
  FFFFCA87  6F15              popm    r1-r5
  FFFFCA89  7F95              rte
