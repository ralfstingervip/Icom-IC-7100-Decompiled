; ============================================================================
; Function: boot_isr_tramp_177
; Address:  0xFFFFD82C - 0xFFFFD843 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE44 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_177:
  ; XREF IN: 0xFFFFFE44(Code_Near_Jump)
  FFFFD82C  6E15              pushm   r1-r5
  FFFFD82E  6EEF              pushm   r14-r15
  FFFFD830  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD836  EC45              mov.l   [r4], r5
  FFFFD838  ED54B1            mov.l   2C4h[r5], r4
  FFFFD83B  7F14              jsr     r4
  FFFFD83D  6FEF              popm    r14-r15
  FFFFD83F  6F15              popm    r1-r5
  FFFFD841  7F95              rte
