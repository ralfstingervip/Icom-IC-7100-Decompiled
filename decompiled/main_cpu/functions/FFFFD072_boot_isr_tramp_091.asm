; ============================================================================
; Function: boot_isr_tramp_091
; Address:  0xFFFFD072 - 0xFFFFD089 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCEC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_091:
  ; XREF IN: 0xFFFFFCEC(Code_Near_Jump)
  FFFFD072  6E15              pushm   r1-r5
  FFFFD074  6EEF              pushm   r14-r15
  FFFFD076  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD07C  EC45              mov.l   [r4], r5
  FFFFD07E  ED545B            mov.l   16Ch[r5], r4
  FFFFD081  7F14              jsr     r4
  FFFFD083  6FEF              popm    r14-r15
  FFFFD085  6F15              popm    r1-r5
  FFFFD087  7F95              rte
