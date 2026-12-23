; ============================================================================
; Function: sub_FFF04D5B
; Address:  0xFFF04D5B - 0xFFF04E30 (size=213 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF04CCE (sub_FFF04CA6) [Code_Near_Jump]
;   <- 0xFFF36D8B (sub_FFF36D5D) [Code_Near_Jump]
;   <- 0xFFF3A19E (sub_FFF3A18B) [Code_Near_Call]
;   <- 0xFFF3F3C4 (sub_FFF3F28A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF04C76 (sub_FFF04C76) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
; ============================================================================

sub_FFF04D5B:
  ; XREF IN: 0xFFF04CCE(Code_Near_Jump), 0xFFF36D8B(Code_Near_Jump), 0xFFF3A19E(Code_Near_Call), 0xFFF3F3C4(Code_Near_Call)
  FFF04D5B  7EA6              push.l  r6
  FFF04D5D  6080              sub     #8, sp
  FFF04D5F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF04D65  B5CD              movu.b  17h[r4], r5
  FFF04D67  6115              cmp     #1, r5
  FFF04D69  212F              bne.b   loc_FFF04D98  ; XREF OUT: 0xFFF04D98:loc_FFF04D98
  FFF04D6B  0564D803          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF04D6F  6101              cmp     #0, r1
  FFF04D71  2127              bne.b   loc_FFF04D98  ; XREF OUT: 0xFFF04D98:loc_FFF04D98
  FFF04D73  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF04D79  5851              movu.b  [r5], r1
  FFF04D7B  39FBFE            bsr.w   sub_FFF04C76  ; XREF OUT: 0xFFF04C76:sub_FFF04C76
  FFF04D7E  FB4201D60000      mov.l   #byte_D601, r4  ; XREF OUT: 0x0000D601:byte_D601
  FFF04D84  C010              mov.b   [r1], 8+var_8[sp]
  FFF04D86  C44004            mov.b   [r4], 8+var_4[sp]
  FFF04D89  F407              btst    #7, [sp].b
  FFF04D8B  FCFD0204          bmgeu   #7, 8+var_4[sp].b
  FFF04D8F  F406              btst    #6, [sp].b
  FFF04D91  FCF90204          bmgeu   #6, 8+var_4[sp].b
  FFF04D95  C10404            mov.b   8+var_4[sp], [r4]
loc_FFF04D98:
  ; XREF IN: 0xFFF04D69(Code_Near_Jump), 0xFFF04D71(Code_Near_Jump)
  FFF04D98  0537D803          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF04D9C  6626              mov.l   #2, r6
  FFF04D9E  6101              cmp     #0, r1
  FFF04DA0  2171              bne.b   loc_FFF04E11  ; XREF OUT: 0xFFF04E11:loc_FFF04E11
  FFF04DA2  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF04DA8  F55732            btst    #7, 32h[r5].b
  FFF04DAB  214D              bne.b   loc_FFF04DF8  ; XREF OUT: 0xFFF04DF8:loc_FFF04DF8
  FFF04DAD  05292003          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF04DB1  6101              cmp     #0, r1
  FFF04DB3  2145              bne.b   loc_FFF04DF8  ; XREF OUT: 0xFFF04DF8:loc_FFF04DF8
  FFF04DB5  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF04DBB  F441              btst    #1, [r4].b
  FFF04DBD  FCDB42            scgeu.l r4
  FFF04DC0  210D              bne.b   loc_FFF04DCD  ; XREF OUT: 0xFFF04DCD:loc_FFF04DCD
  FFF04DC2  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF04DC8  F55301            btst    #3, 1[r5].b
  FFF04DCB  212D              bne.b   loc_FFF04DF8  ; XREF OUT: 0xFFF04DF8:loc_FFF04DF8
loc_FFF04DCD:
  ; XREF IN: 0xFFF04DC0(Code_Near_Jump)
  FFF04DCD  396300            bsr.w   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF04DD0  6101              cmp     #0, r1
  FFF04DD2  200F              beq.b   loc_FFF04DE1  ; XREF OUT: 0xFFF04DE1:loc_FFF04DE1
  FFF04DD4  FB5201D60000      mov.l   #byte_D601, r5  ; XREF OUT: 0x0000D601:byte_D601
  FFF04DDA  F456              btst    #6, [r5].b
  FFF04DDC  FCDB52            scgeu.l r5
  FFF04DDF  2E17              bra.b   loc_FFF04DF6  ; XREF OUT: 0xFFF04DF6:loc_FFF04DF6
loc_FFF04DE1:
  ; XREF IN: 0xFFF04DD2(Code_Near_Jump)
  FFF04DE1  FB5293DA0000      mov.l   #byte_DA93, r5  ; XREF OUT: 0x0000DA93:byte_DA93
  FFF04DE7  F457              btst    #7, [r5].b
  FFF04DE9  210F              bne.b   loc_FFF04DF8  ; XREF OUT: 0xFFF04DF8:loc_FFF04DF8
  FFF04DEB  FB5201D60000      mov.l   #byte_D601, r5  ; XREF OUT: 0x0000D601:byte_D601
  FFF04DF1  F457              btst    #7, [r5].b
  FFF04DF3  FCDB52            scgeu.l r5
loc_FFF04DF6:
  ; XREF IN: 0xFFF04DDF(Code_Near_Jump)
  FFF04DF6  EF56              mov.l   r5, r6
loc_FFF04DF8:
  ; XREF IN: 0xFFF04DAB(Code_Near_Jump), 0xFFF04DB3(Code_Near_Jump), 0xFFF04DCB(Code_Near_Jump), 0xFFF04DE9(Code_Near_Jump)
  FFF04DF8  5B66              movu.b  r6, r6
  FFF04DFA  6116              cmp     #1, r6
  FFF04DFC  2A15              bgt.b   loc_FFF04E11  ; XREF OUT: 0xFFF04E11:loc_FFF04E11
  FFF04DFE  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF04E04  C346              mov.b   r6, [r4]
  FFF04E06  FB4214890000      mov.l   #byte_8914, r4  ; XREF OUT: 0x00008914:byte_8914
  FFF04E0C  F84401            mov.b   #1, [r4]
  FFF04E0F  2E14              bra.b   loc_FFF04E23  ; XREF OUT: 0xFFF04E23:loc_FFF04E23
loc_FFF04E11:
  ; XREF IN: 0xFFF04DA0(Code_Near_Jump), 0xFFF04DFC(Code_Near_Jump)
  FFF04E11  6605              mov.l   #0, r5
  FFF04E13  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF04E19  C345              mov.b   r5, [r4]
  FFF04E1B  FB4214890000      mov.l   #byte_8914, r4  ; XREF OUT: 0x00008914:byte_8914
  FFF04E21  C345              mov.b   r5, [r4]
loc_FFF04E23:
  ; XREF IN: 0xFFF04E0F(Code_Near_Jump)
  FFF04E23  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04E29  F055              bset    #5, [r5].b
  FFF04E2B  F054              bset    #4, [r5].b
  FFF04E2D  3F6603            rtsd    #0Ch, r6-r6
