; ============================================================================
; Function: boot_isr_tramp_198
; Address:  0xFFFFDA0F - 0xFFFFDA26 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE98 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_198:
  ; XREF IN: 0xFFFFFE98(Code_Near_Jump)
  FFFFDA0F  6E15              pushm   r1-r5
  FFFFDA11  6EEF              pushm   r14-r15
  FFFFDA13  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA19  EC45              mov.l   [r4], r5
  FFFFDA1B  ED54C6            mov.l   318h[r5], r4
  FFFFDA1E  7F14              jsr     r4
  FFFFDA20  6FEF              popm    r14-r15
  FFFFDA22  6F15              popm    r1-r5
  FFFFDA24  7F95              rte
