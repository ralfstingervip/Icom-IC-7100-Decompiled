; ============================================================================
; Function: boot_isr_tramp_154
; Address:  0xFFFFD61B - 0xFFFFD632 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDE8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_154:
  ; XREF IN: 0xFFFFFDE8(Code_Near_Jump)
  FFFFD61B  6E15              pushm   r1-r5
  FFFFD61D  6EEF              pushm   r14-r15
  FFFFD61F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD625  EC45              mov.l   [r4], r5
  FFFFD627  ED549A            mov.l   268h[r5], r4
  FFFFD62A  7F14              jsr     r4
  FFFFD62C  6FEF              popm    r14-r15
  FFFFD62E  6F15              popm    r1-r5
  FFFFD630  7F95              rte
