; ============================================================================
; Function: boot_isr_tramp_130
; Address:  0xFFFFD3F3 - 0xFFFFD40A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD88 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_130:
  ; XREF IN: 0xFFFFFD88(Code_Near_Jump)
  FFFFD3F3  6E15              pushm   r1-r5
  FFFFD3F5  6EEF              pushm   r14-r15
  FFFFD3F7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD3FD  EC45              mov.l   [r4], r5
  FFFFD3FF  ED5482            mov.l   208h[r5], r4
  FFFFD402  7F14              jsr     r4
  FFFFD404  6FEF              popm    r14-r15
  FFFFD406  6F15              popm    r1-r5
  FFFFD408  7F95              rte
