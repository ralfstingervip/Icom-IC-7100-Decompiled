; ============================================================================
; Function: boot_isr_tramp_138
; Address:  0xFFFFD4AB - 0xFFFFD4C2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDA8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_138:
  ; XREF IN: 0xFFFFFDA8(Code_Near_Jump)
  FFFFD4AB  6E15              pushm   r1-r5
  FFFFD4AD  6EEF              pushm   r14-r15
  FFFFD4AF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD4B5  EC45              mov.l   [r4], r5
  FFFFD4B7  ED548A            mov.l   228h[r5], r4
  FFFFD4BA  7F14              jsr     r4
  FFFFD4BC  6FEF              popm    r14-r15
  FFFFD4BE  6F15              popm    r1-r5
  FFFFD4C0  7F95              rte
