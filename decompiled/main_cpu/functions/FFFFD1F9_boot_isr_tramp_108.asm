; ============================================================================
; Function: boot_isr_tramp_108
; Address:  0xFFFFD1F9 - 0xFFFFD210 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD30 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_108:
  ; XREF IN: 0xFFFFFD30(Code_Near_Jump)
  FFFFD1F9  6E15              pushm   r1-r5
  FFFFD1FB  6EEF              pushm   r14-r15
  FFFFD1FD  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD203  EC45              mov.l   [r4], r5
  FFFFD205  ED546C            mov.l   1B0h[r5], r4
  FFFFD208  7F14              jsr     r4
  FFFFD20A  6FEF              popm    r14-r15
  FFFFD20C  6F15              popm    r1-r5
  FFFFD20E  7F95              rte
