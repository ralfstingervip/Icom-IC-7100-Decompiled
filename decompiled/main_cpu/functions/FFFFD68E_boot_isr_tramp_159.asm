; ============================================================================
; Function: boot_isr_tramp_159
; Address:  0xFFFFD68E - 0xFFFFD6A5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDFC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_159:
  ; XREF IN: 0xFFFFFDFC(Code_Near_Jump)
  FFFFD68E  6E15              pushm   r1-r5
  FFFFD690  6EEF              pushm   r14-r15
  FFFFD692  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD698  EC45              mov.l   [r4], r5
  FFFFD69A  ED549F            mov.l   27Ch[r5], r4
  FFFFD69D  7F14              jsr     r4
  FFFFD69F  6FEF              popm    r14-r15
  FFFFD6A1  6F15              popm    r1-r5
  FFFFD6A3  7F95              rte
