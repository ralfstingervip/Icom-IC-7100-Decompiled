; ============================================================================
; Function: boot_isr_tramp_140
; Address:  0xFFFFD4D9 - 0xFFFFD4F0 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDB0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_140:
  ; XREF IN: 0xFFFFFDB0(Code_Near_Jump)
  FFFFD4D9  6E15              pushm   r1-r5
  FFFFD4DB  6EEF              pushm   r14-r15
  FFFFD4DD  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD4E3  EC45              mov.l   [r4], r5
  FFFFD4E5  ED548C            mov.l   230h[r5], r4
  FFFFD4E8  7F14              jsr     r4
  FFFFD4EA  6FEF              popm    r14-r15
  FFFFD4EC  6F15              popm    r1-r5
  FFFFD4EE  7F95              rte
