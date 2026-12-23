; ============================================================================
; Function: boot_isr_tramp_202
; Address:  0xFFFFDA6B - 0xFFFFDA82 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFEA8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_202:
  ; XREF IN: 0xFFFFFEA8(Code_Near_Jump)
  FFFFDA6B  6E15              pushm   r1-r5
  FFFFDA6D  6EEF              pushm   r14-r15
  FFFFDA6F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFDA75  EC45              mov.l   [r4], r5
  FFFFDA77  ED54CA            mov.l   328h[r5], r4
  FFFFDA7A  7F14              jsr     r4
  FFFFDA7C  6FEF              popm    r14-r15
  FFFFDA7E  6F15              popm    r1-r5
  FFFFDA80  7F95              rte
