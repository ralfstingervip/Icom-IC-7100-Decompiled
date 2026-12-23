; ============================================================================
; Function: boot_isr_tramp_158
; Address:  0xFFFFD677 - 0xFFFFD68E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDF8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_158:
  ; XREF IN: 0xFFFFFDF8(Code_Near_Jump)
  FFFFD677  6E15              pushm   r1-r5
  FFFFD679  6EEF              pushm   r14-r15
  FFFFD67B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD681  EC45              mov.l   [r4], r5
  FFFFD683  ED549E            mov.l   278h[r5], r4
  FFFFD686  7F14              jsr     r4
  FFFFD688  6FEF              popm    r14-r15
  FFFFD68A  6F15              popm    r1-r5
  FFFFD68C  7F95              rte
