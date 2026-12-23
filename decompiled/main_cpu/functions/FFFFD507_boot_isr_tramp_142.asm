; ============================================================================
; Function: boot_isr_tramp_142
; Address:  0xFFFFD507 - 0xFFFFD51E (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDB8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_142:
  ; XREF IN: 0xFFFFFDB8(Code_Near_Jump)
  FFFFD507  6E15              pushm   r1-r5
  FFFFD509  6EEF              pushm   r14-r15
  FFFFD50B  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD511  EC45              mov.l   [r4], r5
  FFFFD513  ED548E            mov.l   238h[r5], r4
  FFFFD516  7F14              jsr     r4
  FFFFD518  6FEF              popm    r14-r15
  FFFFD51A  6F15              popm    r1-r5
  FFFFD51C  7F95              rte
