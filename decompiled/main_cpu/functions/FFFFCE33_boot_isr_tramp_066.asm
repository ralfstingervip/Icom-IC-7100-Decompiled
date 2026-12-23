; ============================================================================
; Function: boot_isr_tramp_066
; Address:  0xFFFFCE33 - 0xFFFFCE4A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC88 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_066:
  ; XREF IN: 0xFFFFFC88(Code_Near_Jump)
  FFFFCE33  6E15              pushm   r1-r5
  FFFFCE35  6EEF              pushm   r14-r15
  FFFFCE37  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE3D  EC45              mov.l   [r4], r5
  FFFFCE3F  ED5442            mov.l   108h[r5], r4
  FFFFCE42  7F14              jsr     r4
  FFFFCE44  6FEF              popm    r14-r15
  FFFFCE46  6F15              popm    r1-r5
  FFFFCE48  7F95              rte
