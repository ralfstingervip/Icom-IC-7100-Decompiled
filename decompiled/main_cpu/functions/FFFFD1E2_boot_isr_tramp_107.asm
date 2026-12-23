; ============================================================================
; Function: boot_isr_tramp_107
; Address:  0xFFFFD1E2 - 0xFFFFD1F9 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFD2C (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_107:
  ; XREF IN: 0xFFFFFD2C(Code_Near_Jump)
  FFFFD1E2  6E15              pushm   r1-r5
  FFFFD1E4  6EEF              pushm   r14-r15
  FFFFD1E6  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD1EC  EC45              mov.l   [r4], r5
  FFFFD1EE  ED546B            mov.l   1ACh[r5], r4
  FFFFD1F1  7F14              jsr     r4
  FFFFD1F3  6FEF              popm    r14-r15
  FFFFD1F5  6F15              popm    r1-r5
  FFFFD1F7  7F95              rte
