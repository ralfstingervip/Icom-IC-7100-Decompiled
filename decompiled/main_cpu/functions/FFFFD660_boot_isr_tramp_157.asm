; ============================================================================
; Function: boot_isr_tramp_157
; Address:  0xFFFFD660 - 0xFFFFD677 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDF4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_157:
  ; XREF IN: 0xFFFFFDF4(Code_Near_Jump)
  FFFFD660  6E15              pushm   r1-r5
  FFFFD662  6EEF              pushm   r14-r15
  FFFFD664  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD66A  EC45              mov.l   [r4], r5
  FFFFD66C  ED549D            mov.l   274h[r5], r4
  FFFFD66F  7F14              jsr     r4
  FFFFD671  6FEF              popm    r14-r15
  FFFFD673  6F15              popm    r1-r5
  FFFFD675  7F95              rte
