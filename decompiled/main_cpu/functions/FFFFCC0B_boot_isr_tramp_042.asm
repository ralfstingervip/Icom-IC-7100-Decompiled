; ============================================================================
; Function: boot_isr_tramp_042
; Address:  0xFFFFCC0B - 0xFFFFCC22 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC28 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_042:
  ; XREF IN: 0xFFFFFC28(Code_Near_Jump)
  FFFFCC0B  6E15              pushm   r1-r5
  FFFFCC0D  6EEF              pushm   r14-r15
  FFFFCC0F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCC15  EC45              mov.l   [r4], r5
  FFFFCC17  ED542A            mov.l   0A8h[r5], r4
  FFFFCC1A  7F14              jsr     r4
  FFFFCC1C  6FEF              popm    r14-r15
  FFFFCC1E  6F15              popm    r1-r5
  FFFFCC20  7F95              rte
