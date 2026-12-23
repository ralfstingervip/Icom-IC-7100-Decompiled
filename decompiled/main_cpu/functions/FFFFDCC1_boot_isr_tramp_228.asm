; ============================================================================
; Function: boot_isr_tramp_228
; Address:  0xFFFFDCC1 - 0xFFFFDCD8 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF10 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_228:
  ; XREF IN: 0xFFFFFF10(Code_Near_Jump)
  FFFFDCC1  6E15              pushm   r1-r5
  FFFFDCC3  6EEF              pushm   r14-r15
  FFFFDCC5  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDCCB  EC45              mov.l   [r4], r5
  FFFFDCCD  ED54E4            mov.l   390h[r5], r4
  FFFFDCD0  7F14              jsr     r4
  FFFFDCD2  6FEF              popm    r14-r15
  FFFFDCD4  6F15              popm    r1-r5
  FFFFDCD6  7F95              rte
