; ============================================================================
; Function: boot_isr_tramp_120
; Address:  0xFFFFD30D - 0xFFFFD324 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD60 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_120:
  ; XREF IN: 0xFFFFFD60(Code_Near_Jump)
  FFFFD30D  6E15              pushm   r1-r5
  FFFFD30F  6EEF              pushm   r14-r15
  FFFFD311  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD317  EC45              mov.l   [r4], r5
  FFFFD319  ED5478            mov.l   1E0h[r5], r4
  FFFFD31C  7F14              jsr     r4
  FFFFD31E  6FEF              popm    r14-r15
  FFFFD320  6F15              popm    r1-r5
  FFFFD322  7F95              rte
