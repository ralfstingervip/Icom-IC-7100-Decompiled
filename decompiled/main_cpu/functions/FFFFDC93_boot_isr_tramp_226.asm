; ============================================================================
; Function: boot_isr_tramp_226
; Address:  0xFFFFDC93 - 0xFFFFDCAA (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF08 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_226:
  ; XREF IN: 0xFFFFFF08(Code_Near_Jump)
  FFFFDC93  6E15              pushm   r1-r5
  FFFFDC95  6EEF              pushm   r14-r15
  FFFFDC97  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDC9D  EC45              mov.l   [r4], r5
  FFFFDC9F  ED54E2            mov.l   388h[r5], r4
  FFFFDCA2  7F14              jsr     r4
  FFFFDCA4  6FEF              popm    r14-r15
  FFFFDCA6  6F15              popm    r1-r5
  FFFFDCA8  7F95              rte
