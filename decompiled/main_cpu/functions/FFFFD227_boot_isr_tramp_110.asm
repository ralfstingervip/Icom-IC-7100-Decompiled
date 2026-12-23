; ============================================================================
; Function: boot_isr_tramp_110
; Address:  0xFFFFD227 - 0xFFFFD23E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD38 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_110:
  ; XREF IN: 0xFFFFFD38(Code_Near_Jump)
  FFFFD227  6E15              pushm   r1-r5
  FFFFD229  6EEF              pushm   r14-r15
  FFFFD22B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD231  EC45              mov.l   [r4], r5
  FFFFD233  ED546E            mov.l   1B8h[r5], r4
  FFFFD236  7F14              jsr     r4
  FFFFD238  6FEF              popm    r14-r15
  FFFFD23A  6F15              popm    r1-r5
  FFFFD23C  7F95              rte
