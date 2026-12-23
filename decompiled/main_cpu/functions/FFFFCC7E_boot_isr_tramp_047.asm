; ============================================================================
; Function: boot_isr_tramp_047
; Address:  0xFFFFCC7E - 0xFFFFCC95 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC3C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_047:
  ; XREF IN: 0xFFFFFC3C(Code_Near_Jump)
  FFFFCC7E  6E15              pushm   r1-r5
  FFFFCC80  6EEF              pushm   r14-r15
  FFFFCC82  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC88  EC45              mov.l   [r4], r5
  FFFFCC8A  ED542F            mov.l   0BCh[r5], r4
  FFFFCC8D  7F14              jsr     r4
  FFFFCC8F  6FEF              popm    r14-r15
  FFFFCC91  6F15              popm    r1-r5
  FFFFCC93  7F95              rte
