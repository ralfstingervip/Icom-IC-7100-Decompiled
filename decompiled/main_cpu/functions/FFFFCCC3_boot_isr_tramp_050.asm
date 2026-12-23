; ============================================================================
; Function: boot_isr_tramp_050
; Address:  0xFFFFCCC3 - 0xFFFFCCDA (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFC48 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_050:
  ; XREF IN: 0xFFFFFC48(Code_Near_Jump)
  FFFFCCC3  6E15              pushm   r1-r5
  FFFFCCC5  6EEF              pushm   r14-r15
  FFFFCCC7  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFCCCD  EC45              mov.l   [r4], r5
  FFFFCCCF  ED5432            mov.l   0C8h[r5], r4
  FFFFCCD2  7F14              jsr     r4
  FFFFCCD4  6FEF              popm    r14-r15
  FFFFCCD6  6F15              popm    r1-r5
  FFFFCCD8  7F95              rte
