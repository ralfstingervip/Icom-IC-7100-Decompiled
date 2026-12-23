; ============================================================================
; Function: boot_isr_tramp_045
; Address:  0xFFFFCC50 - 0xFFFFCC67 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC34 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_045:
  ; XREF IN: 0xFFFFFC34(Code_Near_Jump)
  FFFFCC50  6E15              pushm   r1-r5
  FFFFCC52  6EEF              pushm   r14-r15
  FFFFCC54  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC5A  EC45              mov.l   [r4], r5
  FFFFCC5C  ED542D            mov.l   0B4h[r5], r4
  FFFFCC5F  7F14              jsr     r4
  FFFFCC61  6FEF              popm    r14-r15
  FFFFCC63  6F15              popm    r1-r5
  FFFFCC65  7F95              rte
