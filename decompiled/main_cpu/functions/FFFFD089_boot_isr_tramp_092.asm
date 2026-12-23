; ============================================================================
; Function: boot_isr_tramp_092
; Address:  0xFFFFD089 - 0xFFFFD0A0 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFFCF0 (non-func) [Code_Near_Jump]
; ============================================================================

boot_isr_tramp_092:
  ; XREF IN: 0xFFFFFCF0(Code_Near_Jump)
  FFFFD089  6E15              pushm   r1-r5
  FFFFD08B  6EEF              pushm   r14-r15
  FFFFD08D  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD093  EC45              mov.l   [r4], r5
  FFFFD095  ED545C            mov.l   170h[r5], r4
  FFFFD098  7F14              jsr     r4
  FFFFD09A  6FEF              popm    r14-r15
  FFFFD09C  6F15              popm    r1-r5
  FFFFD09E  7F95              rte
