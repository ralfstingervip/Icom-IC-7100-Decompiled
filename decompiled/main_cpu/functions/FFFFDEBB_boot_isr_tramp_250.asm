; ============================================================================
; Function: boot_isr_tramp_250
; Address:  0xFFFFDEBB - 0xFFFFDED2 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFF68 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_250:
  ; XREF IN: 0xFFFFFF68(Code_Near_Jump)
  FFFFDEBB  6E15              pushm   r1-r5
  FFFFDEBD  6EEF              pushm   r14-r15
  FFFFDEBF  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDEC5  EC45              mov.l   [r4], r5
  FFFFDEC7  ED54FA            mov.l   3E8h[r5], r4
  FFFFDECA  7F14              jsr     r4
  FFFFDECC  6FEF              popm    r14-r15
  FFFFDECE  6F15              popm    r1-r5
  FFFFDED0  7F95              rte
