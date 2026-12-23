; ============================================================================
; Function: boot_isr_tramp_044
; Address:  0xFFFFCC39 - 0xFFFFCC50 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC30 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_044:
  ; XREF IN: 0xFFFFFC30(Code_Near_Jump)
  FFFFCC39  6E15              pushm   r1-r5
  FFFFCC3B  6EEF              pushm   r14-r15
  FFFFCC3D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC43  EC45              mov.l   [r4], r5
  FFFFCC45  ED542C            mov.l   0B0h[r5], r4
  FFFFCC48  7F14              jsr     r4
  FFFFCC4A  6FEF              popm    r14-r15
  FFFFCC4C  6F15              popm    r1-r5
  FFFFCC4E  7F95              rte
