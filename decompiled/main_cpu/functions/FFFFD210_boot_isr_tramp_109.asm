; ============================================================================
; Function: boot_isr_tramp_109
; Address:  0xFFFFD210 - 0xFFFFD227 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD34 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_109:
  ; XREF IN: 0xFFFFFD34(Code_Near_Jump)
  FFFFD210  6E15              pushm   r1-r5
  FFFFD212  6EEF              pushm   r14-r15
  FFFFD214  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD21A  EC45              mov.l   [r4], r5
  FFFFD21C  ED546D            mov.l   1B4h[r5], r4
  FFFFD21F  7F14              jsr     r4
  FFFFD221  6FEF              popm    r14-r15
  FFFFD223  6F15              popm    r1-r5
  FFFFD225  7F95              rte
