; ============================================================================
; Function: boot_isr_tramp_223
; Address:  0xFFFFDC4E - 0xFFFFDC65 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEFC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_223:
  ; XREF IN: 0xFFFFFEFC(Code_Near_Jump)
  FFFFDC4E  6E15              pushm   r1-r5
  FFFFDC50  6EEF              pushm   r14-r15
  FFFFDC52  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC58  EC45              mov.l   [r4], r5
  FFFFDC5A  ED54DF            mov.l   37Ch[r5], r4
  FFFFDC5D  7F14              jsr     r4
  FFFFDC5F  6FEF              popm    r14-r15
  FFFFDC61  6F15              popm    r1-r5
  FFFFDC63  7F95              rte
