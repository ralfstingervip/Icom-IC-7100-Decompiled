; ============================================================================
; Function: boot_isr_tramp_182
; Address:  0xFFFFD89F - 0xFFFFD8B6 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFE58 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_182:
  ; XREF IN: 0xFFFFFE58(Code_Near_Jump)
  FFFFD89F  6E15              pushm   r1-r5
  FFFFD8A1  6EEF              pushm   r14-r15
  FFFFD8A3  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD8A9  EC45              mov.l   [r4], r5
  FFFFD8AB  ED54B6            mov.l   2D8h[r5], r4
  FFFFD8AE  7F14              jsr     r4
  FFFFD8B0  6FEF              popm    r14-r15
  FFFFD8B2  6F15              popm    r1-r5
  FFFFD8B4  7F95              rte
