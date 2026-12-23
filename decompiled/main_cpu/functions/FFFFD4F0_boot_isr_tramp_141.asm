; ============================================================================
; Function: boot_isr_tramp_141
; Address:  0xFFFFD4F0 - 0xFFFFD507 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDB4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_141:
  ; XREF IN: 0xFFFFFDB4(Code_Near_Jump)
  FFFFD4F0  6E15              pushm   r1-r5
  FFFFD4F2  6EEF              pushm   r14-r15
  FFFFD4F4  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD4FA  EC45              mov.l   [r4], r5
  FFFFD4FC  ED548D            mov.l   234h[r5], r4
  FFFFD4FF  7F14              jsr     r4
  FFFFD501  6FEF              popm    r14-r15
  FFFFD503  6F15              popm    r1-r5
  FFFFD505  7F95              rte
