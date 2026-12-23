; ============================================================================
; Function: boot_isr_tramp_207
; Address:  0xFFFFDADE - 0xFFFFDAF5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEBC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_207:
  ; XREF IN: 0xFFFFFEBC(Code_Near_Jump)
  FFFFDADE  6E15              pushm   r1-r5
  FFFFDAE0  6EEF              pushm   r14-r15
  FFFFDAE2  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDAE8  EC45              mov.l   [r4], r5
  FFFFDAEA  ED54CF            mov.l   33Ch[r5], r4
  FFFFDAED  7F14              jsr     r4
  FFFFDAEF  6FEF              popm    r14-r15
  FFFFDAF1  6F15              popm    r1-r5
  FFFFDAF3  7F95              rte
