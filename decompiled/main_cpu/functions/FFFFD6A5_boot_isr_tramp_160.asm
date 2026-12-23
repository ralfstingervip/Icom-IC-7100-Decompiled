; ============================================================================
; Function: boot_isr_tramp_160
; Address:  0xFFFFD6A5 - 0xFFFFD6BC (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE00 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_160:
  ; XREF IN: 0xFFFFFE00(Code_Near_Jump)
  FFFFD6A5  6E15              pushm   r1-r5
  FFFFD6A7  6EEF              pushm   r14-r15
  FFFFD6A9  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD6AF  EC45              mov.l   [r4], r5
  FFFFD6B1  ED54A0            mov.l   280h[r5], r4
  FFFFD6B4  7F14              jsr     r4
  FFFFD6B6  6FEF              popm    r14-r15
  FFFFD6B8  6F15              popm    r1-r5
  FFFFD6BA  7F95              rte
