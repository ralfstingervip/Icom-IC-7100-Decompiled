; ============================================================================
; Function: boot_isr_tramp_088
; Address:  0xFFFFD02D - 0xFFFFD044 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCE0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_088:
  ; XREF IN: 0xFFFFFCE0(Code_Near_Jump)
  FFFFD02D  6E15              pushm   r1-r5
  FFFFD02F  6EEF              pushm   r14-r15
  FFFFD031  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD037  EC45              mov.l   [r4], r5
  FFFFD039  ED5458            mov.l   160h[r5], r4
  FFFFD03C  7F14              jsr     r4
  FFFFD03E  6FEF              popm    r14-r15
  FFFFD040  6F15              popm    r1-r5
  FFFFD042  7F95              rte
