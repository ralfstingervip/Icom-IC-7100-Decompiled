; ============================================================================
; Function: boot_isr_tramp_136
; Address:  0xFFFFD47D - 0xFFFFD494 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFDA0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_136:
  ; XREF IN: 0xFFFFFDA0(Code_Near_Jump)
  FFFFD47D  6E15              pushm   r1-r5
  FFFFD47F  6EEF              pushm   r14-r15
  FFFFD481  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD487  EC45              mov.l   [r4], r5
  FFFFD489  ED5488            mov.l   220h[r5], r4
  FFFFD48C  7F14              jsr     r4
  FFFFD48E  6FEF              popm    r14-r15
  FFFFD490  6F15              popm    r1-r5
  FFFFD492  7F95              rte
