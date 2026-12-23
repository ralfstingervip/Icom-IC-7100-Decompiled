; ============================================================================
; Function: boot_isr_tramp_165
; Address:  0xFFFFD718 - 0xFFFFD72F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE14 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_165:
  ; XREF IN: 0xFFFFFE14(Code_Near_Jump)
  FFFFD718  6E15              pushm   r1-r5
  FFFFD71A  6EEF              pushm   r14-r15
  FFFFD71C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD722  EC45              mov.l   [r4], r5
  FFFFD724  ED54A5            mov.l   294h[r5], r4
  FFFFD727  7F14              jsr     r4
  FFFFD729  6FEF              popm    r14-r15
  FFFFD72B  6F15              popm    r1-r5
  FFFFD72D  7F95              rte
