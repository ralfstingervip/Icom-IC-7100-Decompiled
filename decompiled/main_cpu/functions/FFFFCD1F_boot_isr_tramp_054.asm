; ============================================================================
; Function: boot_isr_tramp_054
; Address:  0xFFFFCD1F - 0xFFFFCD36 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC58 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_054:
  ; XREF IN: 0xFFFFFC58(Code_Near_Jump)
  FFFFCD1F  6E15              pushm   r1-r5
  FFFFCD21  6EEF              pushm   r14-r15
  FFFFCD23  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD29  EC45              mov.l   [r4], r5
  FFFFCD2B  ED5436            mov.l   0D8h[r5], r4
  FFFFCD2E  7F14              jsr     r4
  FFFFCD30  6FEF              popm    r14-r15
  FFFFCD32  6F15              popm    r1-r5
  FFFFCD34  7F95              rte
