; ============================================================================
; Function: boot_isr_tramp_089
; Address:  0xFFFFD044 - 0xFFFFD05B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCE4 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_089:
  ; XREF IN: 0xFFFFFCE4(Code_Near_Jump)
  FFFFD044  6E15              pushm   r1-r5
  FFFFD046  6EEF              pushm   r14-r15
  FFFFD048  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD04E  EC45              mov.l   [r4], r5
  FFFFD050  ED5459            mov.l   164h[r5], r4
  FFFFD053  7F14              jsr     r4
  FFFFD055  6FEF              popm    r14-r15
  FFFFD057  6F15              popm    r1-r5
  FFFFD059  7F95              rte
