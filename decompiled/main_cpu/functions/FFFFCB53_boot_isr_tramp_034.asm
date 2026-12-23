; ============================================================================
; Function: boot_isr_tramp_034
; Address:  0xFFFFCB53 - 0xFFFFCB6A (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC08 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_034:
  ; XREF IN: 0xFFFFFC08(Code_Near_Jump)
  FFFFCB53  6E15              pushm   r1-r5
  FFFFCB55  6EEF              pushm   r14-r15
  FFFFCB57  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCB5D  EC45              mov.l   [r4], r5
  FFFFCB5F  ED5422            mov.l   88h[r5], r4
  FFFFCB62  7F14              jsr     r4
  FFFFCB64  6FEF              popm    r14-r15
  FFFFCB66  6F15              popm    r1-r5
  FFFFCB68  7F95              rte
