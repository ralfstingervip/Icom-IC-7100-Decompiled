; ============================================================================
; Function: boot_isr_tramp_090
; Address:  0xFFFFD05B - 0xFFFFD072 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCE8 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_090:
  ; XREF IN: 0xFFFFFCE8(Code_Near_Jump)
  FFFFD05B  6E15              pushm   r1-r5
  FFFFD05D  6EEF              pushm   r14-r15
  FFFFD05F  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD065  EC45              mov.l   [r4], r5
  FFFFD067  ED545A            mov.l   168h[r5], r4
  FFFFD06A  7F14              jsr     r4
  FFFFD06C  6FEF              popm    r14-r15
  FFFFD06E  6F15              popm    r1-r5
  FFFFD070  7F95              rte
