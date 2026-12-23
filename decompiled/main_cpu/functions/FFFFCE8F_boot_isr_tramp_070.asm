; ============================================================================
; Function: boot_isr_tramp_070
; Address:  0xFFFFCE8F - 0xFFFFCEA6 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC98 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_070:
  ; XREF IN: 0xFFFFFC98(Code_Near_Jump)
  FFFFCE8F  6E15              pushm   r1-r5
  FFFFCE91  6EEF              pushm   r14-r15
  FFFFCE93  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE99  EC45              mov.l   [r4], r5
  FFFFCE9B  ED5446            mov.l   118h[r5], r4
  FFFFCE9E  7F14              jsr     r4
  FFFFCEA0  6FEF              popm    r14-r15
  FFFFCEA2  6F15              popm    r1-r5
  FFFFCEA4  7F95              rte
