; ============================================================================
; Function: boot_isr_tramp_139
; Address:  0xFFFFD4C2 - 0xFFFFD4D9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDAC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_139:
  ; XREF IN: 0xFFFFFDAC(Code_Near_Jump)
  FFFFD4C2  6E15              pushm   r1-r5
  FFFFD4C4  6EEF              pushm   r14-r15
  FFFFD4C6  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD4CC  EC45              mov.l   [r4], r5
  FFFFD4CE  ED548B            mov.l   22Ch[r5], r4
  FFFFD4D1  7F14              jsr     r4
  FFFFD4D3  6FEF              popm    r14-r15
  FFFFD4D5  6F15              popm    r1-r5
  FFFFD4D7  7F95              rte
