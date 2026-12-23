; ============================================================================
; Function: sub_FFFFD54C
; Address:  0xFFFFD54C - 0xFFFFD563 (size=23 bytes, chunks=1)
; ============================================================================

sub_FFFFD54C:
  FFFFD54C  6E15              pushm   r1-r5
  FFFFD54E  6EEF              pushm   r14-r15
  FFFFD550  FB42ECBFFFFF      mov.l   #ptr_app_rvect_table, r4; BE32 -> 0xFFF00000 (app_rvect_table)  ; XREF OUT: 0xFFFFBFEC:ptr_app_rvect_table
  FFFFD556  EC45              mov.l   [r4], r5
  FFFFD558  ED5491            mov.l   244h[r5], r4
  FFFFD55B  7F14              jsr     r4
  FFFFD55D  6FEF              popm    r14-r15
  FFFFD55F  6F15              popm    r1-r5
  FFFFD561  7F95              rte
