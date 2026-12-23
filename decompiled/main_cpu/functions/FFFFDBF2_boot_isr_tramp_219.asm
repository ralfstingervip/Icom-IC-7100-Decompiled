; ============================================================================
; Function: boot_isr_tramp_219
; Address:  0xFFFFDBF2 - 0xFFFFDC09 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEEC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_219:
  ; XREF IN: 0xFFFFFEEC(Code_Near_Jump)
  FFFFDBF2  6E15              pushm   r1-r5
  FFFFDBF4  6EEF              pushm   r14-r15
  FFFFDBF6  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDBFC  EC45              mov.l   [r4], r5
  FFFFDBFE  ED54DB            mov.l   36Ch[r5], r4
  FFFFDC01  7F14              jsr     r4
  FFFFDC03  6FEF              popm    r14-r15
  FFFFDC05  6F15              popm    r1-r5
  FFFFDC07  7F95              rte
