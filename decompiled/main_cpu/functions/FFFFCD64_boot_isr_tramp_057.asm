; ============================================================================
; Function: boot_isr_tramp_057
; Address:  0xFFFFCD64 - 0xFFFFCD7B (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC64 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_057:
  ; XREF IN: 0xFFFFFC64(Code_Near_Jump)
  FFFFCD64  6E15              pushm   r1-r5
  FFFFCD66  6EEF              pushm   r14-r15
  FFFFCD68  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCD6E  EC45              mov.l   [r4], r5
  FFFFCD70  ED5439            mov.l   0E4h[r5], r4
  FFFFCD73  7F14              jsr     r4
  FFFFCD75  6FEF              popm    r14-r15
  FFFFCD77  6F15              popm    r1-r5
  FFFFCD79  7F95              rte
