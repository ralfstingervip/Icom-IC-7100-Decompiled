; ============================================================================
; Function: boot_isr_tramp_143
; Address:  0xFFFFD51E - 0xFFFFD535 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDBC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_143:
  ; XREF IN: 0xFFFFFDBC(Code_Near_Jump)
  FFFFD51E  6E15              pushm   r1-r5
  FFFFD520  6EEF              pushm   r14-r15
  FFFFD522  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD528  EC45              mov.l   [r4], r5
  FFFFD52A  ED548F            mov.l   23Ch[r5], r4
  FFFFD52D  7F14              jsr     r4
  FFFFD52F  6FEF              popm    r14-r15
  FFFFD531  6F15              popm    r1-r5
  FFFFD533  7F95              rte
