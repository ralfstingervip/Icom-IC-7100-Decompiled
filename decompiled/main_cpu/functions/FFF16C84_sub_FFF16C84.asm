; ============================================================================
; Function: sub_FFF16C84
; Address:  0xFFF16C84 - 0xFFF16CF0 (size=108 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1AD3A (sub_FFF1AD3A) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF16C84:
  FFF16C84  7EA6              push.l  r6
  FFF16C86  FBF2E4050000      mov.l   #byte_5E4, r15  ; XREF OUT: 0x000005E4:byte_5E4
  FFF16C8C  59F46A            movu.b  6Ah[r15], r4
  FFF16C8F  5B15              movu.b  r1, r5
  FFF16C91  6104              cmp     #0, r4
  FFF16C93  1D                bne.s   loc_FFF16C98  ; XREF OUT: 0xFFF16C98:loc_FFF16C98
  FFF16C94  F9F46A01          mov.b   #1, 6Ah[r15]
loc_FFF16C98:
  ; XREF IN: 0xFFF16C93(Code_Near_Jump)
  FFF16C98  59F46D            movu.b  6Dh[r15], r4
  FFF16C9B  6184              cmp     #8, r4
  FFF16C9D  2127              bne.b   loc_FFF16CC4  ; XREF OUT: 0xFFF16CC4:loc_FFF16CC4
  FFF16C9F  59F46B            movu.b  6Bh[r15], r4
  FFF16CA2  6104              cmp     #0, r4
  FFF16CA4  2120              bne.b   loc_FFF16CC4  ; XREF OUT: 0xFFF16CC4:loc_FFF16CC4
  FFF16CA6  6603              mov.l   #0, r3
  FFF16CA8  EF31              mov.l   r3, r1
  FFF16CAA  58F2              movu.b  [r15], r2
  FFF16CAC  FB4254050000      mov.l   #byte_554, r4  ; XREF OUT: 0x00000554:byte_554
  FFF16CB2  0E                bra.s   loc_FFF16CB8  ; XREF OUT: 0xFFF16CB8:loc_FFF16CB8
loc_FFF16CB3:
  ; XREF IN: 0xFFF16CBA(Code_Near_Jump)
  FFF16CB3  FD2041            mov.b   r1, [r4+]
  FFF16CB6  6213              add     #1, r3
loc_FFF16CB8:
  ; XREF IN: 0xFFF16CB2(Code_Near_Jump)
  FFF16CB8  4723              cmp     r2, r3
  FFF16CBA  29F9              blt.b   loc_FFF16CB3  ; XREF OUT: 0xFFF16CB3:loc_FFF16CB3
  FFF16CBC  F9F46B01          mov.b   #1, 6Bh[r15]
  FFF16CC0  F9F46900          mov.b   #0, 69h[r15]
loc_FFF16CC4:
  ; XREF IN: 0xFFF16C9D(Code_Near_Jump), 0xFFF16CA4(Code_Near_Jump)
  FFF16CC4  EDF619            mov.l   64h[r15], r6
  FFF16CC7  49F669            add     69h[r15], r6
  FFF16CCA  5861              movu.b  [r6], r1
  FFF16CCC  755120            cmp     #20h, r1 ; ' '
  FFF16CCF  210F              bne.b   loc_FFF16CDE  ; XREF OUT: 0xFFF16CDE:loc_FFF16CDE
  FFF16CD1  6115              cmp     #1, r5
  FFF16CD3  1E                bne.s   loc_FFF16CD9  ; XREF OUT: 0xFFF16CD9:loc_FFF16CD9
  FFF16CD4  F86401            mov.b   #1, [r6]
  FFF16CD7  2E13              bra.b   loc_FFF16CEA  ; XREF OUT: 0xFFF16CEA:loc_FFF16CEA
loc_FFF16CD9:
  ; XREF IN: 0xFFF16CD3(Code_Near_Jump)
  FFF16CD9  F86400            mov.b   #0, [r6]
  FFF16CDC  2E0E              bra.b   loc_FFF16CEA  ; XREF OUT: 0xFFF16CEA:loc_FFF16CEA
loc_FFF16CDE:
  ; XREF IN: 0xFFF16CCF(Code_Near_Jump)
  FFF16CDE  EF54              mov.l   r5, r4
  FFF16CE0  6693              mov.l   #9, r3
  FFF16CE2  6602              mov.l   #0, r2
  FFF16CE4  05564000          bsr.a   sub_FFF1AD3A  ; XREF OUT: 0xFFF1AD3A:sub_FFF1AD3A
  FFF16CE8  C361              mov.b   r1, [r6]
loc_FFF16CEA:
  ; XREF IN: 0xFFF16CD7(Code_Near_Jump), 0xFFF16CDC(Code_Near_Jump)
  FFF16CEA  7EB6              pop     r6
  FFF16CEC  041C7103          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
