; ============================================================================
; Function: boot_isr_tramp_128
; Address:  0xFFFFD3C5 - 0xFFFFD3DC (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD80 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_128:
  ; XREF IN: 0xFFFFFD80(Code_Near_Jump)
  FFFFD3C5  6E15              pushm   r1-r5
  FFFFD3C7  6EEF              pushm   r14-r15
  FFFFD3C9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD3CF  EC45              mov.l   [r4], r5
  FFFFD3D1  ED5480            mov.l   200h[r5], r4
  FFFFD3D4  7F14              jsr     r4
  FFFFD3D6  6FEF              popm    r14-r15
  FFFFD3D8  6F15              popm    r1-r5
  FFFFD3DA  7F95              rte
