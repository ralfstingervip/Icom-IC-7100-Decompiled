; ============================================================================
; Function: boot_isr_tramp_056
; Address:  0xFFFFCD4D - 0xFFFFCD64 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC60 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_056:
  ; XREF IN: 0xFFFFFC60(Code_Near_Jump)
  FFFFCD4D  6E15              pushm   r1-r5
  FFFFCD4F  6EEF              pushm   r14-r15
  FFFFCD51  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD57  EC45              mov.l   [r4], r5
  FFFFCD59  ED5438            mov.l   0E0h[r5], r4
  FFFFCD5C  7F14              jsr     r4
  FFFFCD5E  6FEF              popm    r14-r15
  FFFFCD60  6F15              popm    r1-r5
  FFFFCD62  7F95              rte
