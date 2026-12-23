; ============================================================================
; Function: boot_isr_tramp_051
; Address:  0xFFFFCCDA - 0xFFFFCCF1 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC4C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_051:
  ; XREF IN: 0xFFFFFC4C(Code_Near_Jump)
  FFFFCCDA  6E15              pushm   r1-r5
  FFFFCCDC  6EEF              pushm   r14-r15
  FFFFCCDE  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCCE4  EC45              mov.l   [r4], r5
  FFFFCCE6  ED5433            mov.l   0CCh[r5], r4
  FFFFCCE9  7F14              jsr     r4
  FFFFCCEB  6FEF              popm    r14-r15
  FFFFCCED  6F15              popm    r1-r5
  FFFFCCEF  7F95              rte
