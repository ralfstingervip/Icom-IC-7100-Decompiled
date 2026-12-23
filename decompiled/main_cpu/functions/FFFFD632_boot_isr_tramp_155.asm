; ============================================================================
; Function: boot_isr_tramp_155
; Address:  0xFFFFD632 - 0xFFFFD649 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDEC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_155:
  ; XREF IN: 0xFFFFFDEC(Code_Near_Jump)
  FFFFD632  6E15              pushm   r1-r5
  FFFFD634  6EEF              pushm   r14-r15
  FFFFD636  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD63C  EC45              mov.l   [r4], r5
  FFFFD63E  ED549B            mov.l   26Ch[r5], r4
  FFFFD641  7F14              jsr     r4
  FFFFD643  6FEF              popm    r14-r15
  FFFFD645  6F15              popm    r1-r5
  FFFFD647  7F95              rte
