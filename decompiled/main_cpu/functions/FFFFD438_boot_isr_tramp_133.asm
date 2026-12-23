; ============================================================================
; Function: boot_isr_tramp_133
; Address:  0xFFFFD438 - 0xFFFFD44F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD94 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_133:
  ; XREF IN: 0xFFFFFD94(Code_Near_Jump)
  FFFFD438  6E15              pushm   r1-r5
  FFFFD43A  6EEF              pushm   r14-r15
  FFFFD43C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD442  EC45              mov.l   [r4], r5
  FFFFD444  ED5485            mov.l   214h[r5], r4
  FFFFD447  7F14              jsr     r4
  FFFFD449  6FEF              popm    r14-r15
  FFFFD44B  6F15              popm    r1-r5
  FFFFD44D  7F95              rte
