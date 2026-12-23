; ============================================================================
; Function: boot_isr_tramp_112
; Address:  0xFFFFD255 - 0xFFFFD26C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD40 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_112:
  ; XREF IN: 0xFFFFFD40(Code_Near_Jump)
  FFFFD255  6E15              pushm   r1-r5
  FFFFD257  6EEF              pushm   r14-r15
  FFFFD259  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD25F  EC45              mov.l   [r4], r5
  FFFFD261  ED5470            mov.l   1C0h[r5], r4
  FFFFD264  7F14              jsr     r4
  FFFFD266  6FEF              popm    r14-r15
  FFFFD268  6F15              popm    r1-r5
  FFFFD26A  7F95              rte
