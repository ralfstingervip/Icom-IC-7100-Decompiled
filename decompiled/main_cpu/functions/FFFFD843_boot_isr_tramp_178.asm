; ============================================================================
; Function: boot_isr_tramp_178
; Address:  0xFFFFD843 - 0xFFFFD85A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE48 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_178:
  ; XREF IN: 0xFFFFFE48(Code_Near_Jump)
  FFFFD843  6E15              pushm   r1-r5
  FFFFD845  6EEF              pushm   r14-r15
  FFFFD847  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD84D  EC45              mov.l   [r4], r5
  FFFFD84F  ED54B2            mov.l   2C8h[r5], r4
  FFFFD852  7F14              jsr     r4
  FFFFD854  6FEF              popm    r14-r15
  FFFFD856  6F15              popm    r1-r5
  FFFFD858  7F95              rte
