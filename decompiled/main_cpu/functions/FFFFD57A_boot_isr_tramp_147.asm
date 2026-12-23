; ============================================================================
; Function: boot_isr_tramp_147
; Address:  0xFFFFD57A - 0xFFFFD591 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDCC (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_147:
  ; XREF IN: 0xFFFFFDCC(Code_Near_Jump)
  FFFFD57A  6E15              pushm   r1-r5
  FFFFD57C  6EEF              pushm   r14-r15
  FFFFD57E  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD584  EC45              mov.l   [r4], r5
  FFFFD586  ED5493            mov.l   24Ch[r5], r4
  FFFFD589  7F14              jsr     r4
  FFFFD58B  6FEF              popm    r14-r15
  FFFFD58D  6F15              popm    r1-r5
  FFFFD58F  7F95              rte
