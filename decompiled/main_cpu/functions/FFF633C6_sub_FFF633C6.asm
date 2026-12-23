; ============================================================================
; Function: sub_FFF633C6
; Address:  0xFFF633C6 - 0xFFF63429 (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6390A (sub_FFF6386A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF64E63 (sub_FFF64E63) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F0D8: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF633C6:
  ; XREF IN: 0xFFF6390A(Code_Near_Call)
  FFF633C6  6E69              pushm   r6-r9
  FFF633C8  6040              sub     #4, sp
  FFF633CA  5B15              movu.b  r1, r5
  FFF633CC  FB621C78F8FF      mov.l   #unk_FFF8781C, r6  ; XREF OUT: 0xFFF8781C:unk_FFF8781C
  FFF633D2  751544            mul     #44h, r5 ; 'D'
  FFF633D5  4B56              add     r5, r6
  FFF633D7  EF49              mov.l   r4, r9
  FFF633D9  EC25              mov.l   [r2], r5
  FFF633DB  A86C              mov.l   4[r6], r4
  FFF633DD  EF38              mov.l   r3, r8
  FFF633DF  4845              add     [r4], r5
  FFF633E1  E325              mov.l   r5, [r2]
  FFF633E3  6985              shlr    #18h, r5
  FFF633E5  C305              mov.b   r5, 4+var_4[sp]
  FFF633E7  EC25              mov.l   [r2], r5
  FFF633E9  EF27              mov.l   r2, r7
  FFF633EB  6905              shlr    #10h, r5
  FFF633ED  800D              mov.b   r5, 4+var_3[sp]
  FFF633EF  EC25              mov.l   [r2], r5
  FFF633F1  EF02              mov.l   sp, r2
  FFF633F3  6885              shlr    #8, r5
  FFF633F5  8085              mov.b   r5, 4+var_2[sp]
  FFF633F7  A86D              mov.l   4[r6], r5
  FFF633F9  EF91              mov.l   r9, r1
  FFF633FB  5853              movu.b  [r5], r3
  FFF633FD  05661A00          bsr.a   sub_FFF64E63  ; XREF OUT: 0xFFF64E63:sub_FFF64E63
  FFF63401  FB22D8F0F9FF      mov.l   #aCIc7100Voice_2, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F0D8:aCIc7100Voice_2
  FFF63407  EF81              mov.l   r8, r1
  FFF63409  754311            mov.l   #11h, r3
  FFF6340C  7F87              smovu
  FFF6340E  EF81              mov.l   r8, r1
  FFF63410  6602              mov.l   #0, r2
  FFF63412  FB36FF            mov.l   #-1, r3
  FFF63415  7F80              suntil.b
  FFF63417  EF92              mov.l   r9, r2
  FFF63419  6011              sub     #1, r1
  FFF6341B  7F87              smovu
  FFF6341D  A8E5              mov.l   8[r6], r5
  FFF6341F  E075              mov.l   [r7], [r5]
  FFF63421  A9E5              mov.l   18h[r6], r5
  FFF63423  F85600            mov.l   #0, [r5]
  FFF63426  3F6905            rtsd    #14h, r6-r9
