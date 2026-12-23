; ============================================================================
; Function: boot_isr_tramp_200
; Address:  0xFFFFDA3D - 0xFFFFDA54 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEA0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_200:
  ; XREF IN: 0xFFFFFEA0(Code_Near_Jump)
  FFFFDA3D  6E15              pushm   r1-r5
  FFFFDA3F  6EEF              pushm   r14-r15
  FFFFDA41  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA47  EC45              mov.l   [r4], r5
  FFFFDA49  ED54C8            mov.l   320h[r5], r4
  FFFFDA4C  7F14              jsr     r4
  FFFFDA4E  6FEF              popm    r14-r15
  FFFFDA50  6F15              popm    r1-r5
  FFFFDA52  7F95              rte
