; ============================================================================
; Function: boot_isr_tramp_127
; Address:  0xFFFFD3AE - 0xFFFFD3C5 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD7C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_127:
  ; XREF IN: 0xFFFFFD7C(Code_Near_Jump)
  FFFFD3AE  6E15              pushm   r1-r5
  FFFFD3B0  6EEF              pushm   r14-r15
  FFFFD3B2  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD3B8  EC45              mov.l   [r4], r5
  FFFFD3BA  ED547F            mov.l   1FCh[r5], r4
  FFFFD3BD  7F14              jsr     r4
  FFFFD3BF  6FEF              popm    r14-r15
  FFFFD3C1  6F15              popm    r1-r5
  FFFFD3C3  7F95              rte
