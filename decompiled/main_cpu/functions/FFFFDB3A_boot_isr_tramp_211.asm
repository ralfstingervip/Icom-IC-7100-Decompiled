; ============================================================================
; Function: boot_isr_tramp_211
; Address:  0xFFFFDB3A - 0xFFFFDB51 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFECC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_211:
  ; XREF IN: 0xFFFFFECC(Code_Near_Jump)
  FFFFDB3A  6E15              pushm   r1-r5
  FFFFDB3C  6EEF              pushm   r14-r15
  FFFFDB3E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDB44  EC45              mov.l   [r4], r5
  FFFFDB46  ED54D3            mov.l   34Ch[r5], r4
  FFFFDB49  7F14              jsr     r4
  FFFFDB4B  6FEF              popm    r14-r15
  FFFFDB4D  6F15              popm    r1-r5
  FFFFDB4F  7F95              rte
