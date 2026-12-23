; ============================================================================
; Function: boot_isr_tramp_069
; Address:  0xFFFFCE78 - 0xFFFFCE8F (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC94 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_069:
  ; XREF IN: 0xFFFFFC94(Code_Near_Jump)
  FFFFCE78  6E15              pushm   r1-r5
  FFFFCE7A  6EEF              pushm   r14-r15
  FFFFCE7C  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE82  EC45              mov.l   [r4], r5
  FFFFCE84  ED5445            mov.l   114h[r5], r4
  FFFFCE87  7F14              jsr     r4
  FFFFCE89  6FEF              popm    r14-r15
  FFFFCE8B  6F15              popm    r1-r5
  FFFFCE8D  7F95              rte
