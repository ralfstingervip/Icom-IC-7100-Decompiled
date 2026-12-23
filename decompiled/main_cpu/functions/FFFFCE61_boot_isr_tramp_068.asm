; ============================================================================
; Function: boot_isr_tramp_068
; Address:  0xFFFFCE61 - 0xFFFFCE78 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC90 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_068:
  ; XREF IN: 0xFFFFFC90(Code_Near_Jump)
  FFFFCE61  6E15              pushm   r1-r5
  FFFFCE63  6EEF              pushm   r14-r15
  FFFFCE65  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCE6B  EC45              mov.l   [r4], r5
  FFFFCE6D  ED5444            mov.l   110h[r5], r4
  FFFFCE70  7F14              jsr     r4
  FFFFCE72  6FEF              popm    r14-r15
  FFFFCE74  6F15              popm    r1-r5
  FFFFCE76  7F95              rte
