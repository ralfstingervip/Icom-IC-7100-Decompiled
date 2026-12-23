; ============================================================================
; Function: boot_isr_tramp_144
; Address:  0xFFFFD535 - 0xFFFFD54C (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDC0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_144:
  ; XREF IN: 0xFFFFFDC0(Code_Near_Jump)
  FFFFD535  6E15              pushm   r1-r5
  FFFFD537  6EEF              pushm   r14-r15
  FFFFD539  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD53F  EC45              mov.l   [r4], r5
  FFFFD541  ED5490            mov.l   240h[r5], r4
  FFFFD544  7F14              jsr     r4
  FFFFD546  6FEF              popm    r14-r15
  FFFFD548  6F15              popm    r1-r5
  FFFFD54A  7F95              rte
