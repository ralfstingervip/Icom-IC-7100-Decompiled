; ============================================================================
; Function: boot_isr_tramp_129
; Address:  0xFFFFD3DC - 0xFFFFD3F3 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD84 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_129:
  ; XREF IN: 0xFFFFFD84(Code_Near_Jump)
  FFFFD3DC  6E15              pushm   r1-r5
  FFFFD3DE  6EEF              pushm   r14-r15
  FFFFD3E0  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD3E6  EC45              mov.l   [r4], r5
  FFFFD3E8  ED5481            mov.l   204h[r5], r4
  FFFFD3EB  7F14              jsr     r4
  FFFFD3ED  6FEF              popm    r14-r15
  FFFFD3EF  6F15              popm    r1-r5
  FFFFD3F1  7F95              rte
