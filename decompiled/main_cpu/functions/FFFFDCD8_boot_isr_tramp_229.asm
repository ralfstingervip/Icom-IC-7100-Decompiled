; ============================================================================
; Function: boot_isr_tramp_229
; Address:  0xFFFFDCD8 - 0xFFFFDCEF (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF14 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_229:
  ; XREF IN: 0xFFFFFF14(Code_Near_Jump)
  FFFFDCD8  6E15              pushm   r1-r5
  FFFFDCDA  6EEF              pushm   r14-r15
  FFFFDCDC  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDCE2  EC45              mov.l   [r4], r5
  FFFFDCE4  ED54E5            mov.l   394h[r5], r4
  FFFFDCE7  7F14              jsr     r4
  FFFFDCE9  6FEF              popm    r14-r15
  FFFFDCEB  6F15              popm    r1-r5
  FFFFDCED  7F95              rte
