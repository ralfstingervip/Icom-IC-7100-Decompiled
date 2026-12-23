; ============================================================================
; Function: boot_isr_tramp_213
; Address:  0xFFFFDB68 - 0xFFFFDB7F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFED4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_213:
  ; XREF IN: 0xFFFFFED4(Code_Near_Jump)
  FFFFDB68  6E15              pushm   r1-r5
  FFFFDB6A  6EEF              pushm   r14-r15
  FFFFDB6C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDB72  EC45              mov.l   [r4], r5
  FFFFDB74  ED54D5            mov.l   354h[r5], r4
  FFFFDB77  7F14              jsr     r4
  FFFFDB79  6FEF              popm    r14-r15
  FFFFDB7B  6F15              popm    r1-r5
  FFFFDB7D  7F95              rte
