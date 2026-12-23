; ============================================================================
; Function: boot_isr_tramp_087
; Address:  0xFFFFD016 - 0xFFFFD02D (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCDC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_087:
  ; XREF IN: 0xFFFFFCDC(Code_Near_Jump)
  FFFFD016  6E15              pushm   r1-r5
  FFFFD018  6EEF              pushm   r14-r15
  FFFFD01A  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD020  EC45              mov.l   [r4], r5
  FFFFD022  ED5457            mov.l   15Ch[r5], r4
  FFFFD025  7F14              jsr     r4
  FFFFD027  6FEF              popm    r14-r15
  FFFFD029  6F15              popm    r1-r5
  FFFFD02B  7F95              rte
