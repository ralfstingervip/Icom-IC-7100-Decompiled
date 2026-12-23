; ============================================================================
; Function: boot_isr_tramp_123
; Address:  0xFFFFD352 - 0xFFFFD369 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD6C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_123:
  ; XREF IN: 0xFFFFFD6C(Code_Near_Jump)
  FFFFD352  6E15              pushm   r1-r5
  FFFFD354  6EEF              pushm   r14-r15
  FFFFD356  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD35C  EC45              mov.l   [r4], r5
  FFFFD35E  ED547B            mov.l   1ECh[r5], r4
  FFFFD361  7F14              jsr     r4
  FFFFD363  6FEF              popm    r14-r15
  FFFFD365  6F15              popm    r1-r5
  FFFFD367  7F95              rte
