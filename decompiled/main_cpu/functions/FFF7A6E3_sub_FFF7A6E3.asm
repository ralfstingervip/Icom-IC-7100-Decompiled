; ============================================================================
; Function: sub_FFF7A6E3
; Address:  0xFFF7A6E3 - 0xFFF7A73C (size=89 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF78A9E (sub_FFF78A9E) [Code_Near_Call]
;   -> 0xFFF7A894 (sub_FFF7A894) [Code_Near_Call]
;   -> 0xFFF792EB (sub_FFF792EB) [Code_Near_Call]
; ============================================================================

sub_FFF7A6E3:
  FFF7A6E3  7EA6              push.l  r6
  FFF7A6E5  710094            add     #-6Ch, sp, sp
  FFF7A6E8  EF02              mov.l   sp, r2
  FFF7A6EA  EF16              mov.l   r1, r6
  FFF7A6EC  05B4E9FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF7A6F0  6101              cmp     #0, r1
  FFF7A6F2  2145              bne.b   loc_FFF7A737  ; XREF OUT: 0xFFF7A737:loc_FFF7A737
  FFF7A6F4  B385              movu.b  6Ch+var_5E[sp], r5
  FFF7A6F6  6125              cmp     #2, r5
  FFF7A6F8  213F              bne.b   loc_FFF7A737  ; XREF OUT: 0xFFF7A737:loc_FFF7A737
  FFF7A6FA  710134            add     #6Ch+var_38, sp, r1
  FFF7A6FD  754338            mov.l   #38h, r3 ; '8'
  FFF7A700  6602              mov.l   #0, r2
  FFF7A702  7F88              sstr.b
  FFF7A704  6603              mov.l   #0, r3
  FFF7A706  710434            add     #6Ch+var_38, sp, r4
  FFF7A709  EF32              mov.l   r3, r2
  FFF7A70B  EF61              mov.l   r6, r1
  FFF7A70D  0591E3FF          bsr.a   sub_FFF78A9E  ; XREF OUT: 0xFFF78A9E:sub_FFF78A9E
  FFF7A711  711600            add     #0, r1, r6
  FFF7A714  2923              blt.b   loc_FFF7A737  ; XREF OUT: 0xFFF7A737:loc_FFF7A737
  FFF7A716  754184            mov.l   #-7Ch, r1
  FFF7A719  057B0100          bsr.a   sub_FFF7A894  ; XREF OUT: 0xFFF7A894:sub_FFF7A894
  FFF7A71D  6101              cmp     #0, r1
  FFF7A71F  210C              bne.b   loc_FFF7A72B  ; XREF OUT: 0xFFF7A72B:loc_FFF7A72B
  FFF7A721  6602              mov.l   #0, r2
  FFF7A723  EF61              mov.l   r6, r1
  FFF7A725  05C6EBFF          bsr.a   sub_FFF792EB  ; XREF OUT: 0xFFF792EB:sub_FFF792EB
  FFF7A729  2E0E              bra.b   loc_FFF7A737  ; XREF OUT: 0xFFF7A737:loc_FFF7A737
loc_FFF7A72B:
  ; XREF IN: 0xFFF7A71F(Code_Near_Jump)
  FFF7A72B  F9162000          mov.l   #0, 80h[r1]
  FFF7A72F  3E9F00            mov.l   #0, 7Ch[r1]
  FFF7A732  E316              mov.l   r6, [r1]
  FFF7A734  3F661C            rtsd    #70h, r6-r6 ; 'p'
loc_FFF7A737:
  ; XREF IN: 0xFFF7A6F2(Code_Near_Jump), 0xFFF7A6F8(Code_Near_Jump), 0xFFF7A714(Code_Near_Jump), 0xFFF7A729(Code_Near_Jump)
  FFF7A737  6601              mov.l   #0, r1
  FFF7A739  3F661C            rtsd    #70h, r6-r6
