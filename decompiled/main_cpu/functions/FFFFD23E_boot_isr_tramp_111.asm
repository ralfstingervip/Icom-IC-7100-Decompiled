; ============================================================================
; Function: boot_isr_tramp_111
; Address:  0xFFFFD23E - 0xFFFFD255 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD3C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_111:
  ; XREF IN: 0xFFFFFD3C(Code_Near_Jump)
  FFFFD23E  6E15              pushm   r1-r5
  FFFFD240  6EEF              pushm   r14-r15
  FFFFD242  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD248  EC45              mov.l   [r4], r5
  FFFFD24A  ED546F            mov.l   1BCh[r5], r4
  FFFFD24D  7F14              jsr     r4
  FFFFD24F  6FEF              popm    r14-r15
  FFFFD251  6F15              popm    r1-r5
  FFFFD253  7F95              rte
