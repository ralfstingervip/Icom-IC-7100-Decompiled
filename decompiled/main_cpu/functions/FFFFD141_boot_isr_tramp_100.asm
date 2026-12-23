; ============================================================================
; Function: boot_isr_tramp_100
; Address:  0xFFFFD141 - 0xFFFFD158 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD10 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_100:
  ; XREF IN: 0xFFFFFD10(Code_Near_Jump)
  FFFFD141  6E15              pushm   r1-r5
  FFFFD143  6EEF              pushm   r14-r15
  FFFFD145  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD14B  EC45              mov.l   [r4], r5
  FFFFD14D  ED5464            mov.l   190h[r5], r4
  FFFFD150  7F14              jsr     r4
  FFFFD152  6FEF              popm    r14-r15
  FFFFD154  6F15              popm    r1-r5
  FFFFD156  7F95              rte
