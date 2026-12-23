; ============================================================================
; Function: boot_isr_tramp_245
; Address:  0xFFFFDE48 - 0xFFFFDE5F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF54 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_245:
  ; XREF IN: 0xFFFFFF54(Code_Near_Jump)
  FFFFDE48  6E15              pushm   r1-r5
  FFFFDE4A  6EEF              pushm   r14-r15
  FFFFDE4C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDE52  EC45              mov.l   [r4], r5
  FFFFDE54  ED54F5            mov.l   3D4h[r5], r4
  FFFFDE57  7F14              jsr     r4
  FFFFDE59  6FEF              popm    r14-r15
  FFFFDE5B  6F15              popm    r1-r5
  FFFFDE5D  7F95              rte
