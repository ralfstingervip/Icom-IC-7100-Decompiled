; ============================================================================
; Function: boot_isr_tramp_255
; Address:  0xFFFFDF2E - 0xFFFFDF45 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF7C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_255:
  ; XREF IN: 0xFFFFFF7C(Code_Near_Jump)
  FFFFDF2E  6E15              pushm   r1-r5
  FFFFDF30  6EEF              pushm   r14-r15
  FFFFDF32  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDF38  EC45              mov.l   [r4], r5
  FFFFDF3A  ED54FF            mov.l   3FCh[r5], r4
  FFFFDF3D  7F14              jsr     r4
  FFFFDF3F  6FEF              popm    r14-r15
  FFFFDF41  6F15              popm    r1-r5
  FFFFDF43  7F95              rte
