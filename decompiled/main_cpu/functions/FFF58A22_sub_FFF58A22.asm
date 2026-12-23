; ============================================================================
; Function: sub_FFF58A22
; Address:  0xFFF58A22 - 0xFFF58ABA (size=152 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57E1D (sub_FFF57D52) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58946 (sub_FFF58946) [Code_Near_Call]
;   -> 0xFFF58922 (sub_FFF58922) [Code_Near_Call]
;   -> 0xFFF58904 (sub_FFF58904) [Code_Near_Call]
; ============================================================================

sub_FFF58A22:
  ; XREF IN: 0xFFF57E1D(Code_Near_Call)
  FFF58A22  6E68              pushm   r6-r8
  FFF58A24  EF48              mov.l   r4, r8
  FFF58A26  6605              mov.l   #0, r5
  FFF58A28  FB425A430000      mov.l   #byte_435A, r4  ; XREF OUT: 0x0000435A:byte_435A
  FFF58A2E  C345              mov.b   r5, [r4]
  FFF58A30  8145              mov.b   r5, 4[r4]
  FFF58A32  8245              mov.b   r5, 8[r4]
  FFF58A34  8345              mov.b   r5, 0Ch[r4]
  FFF58A36  B405              movu.b  arg_0[sp], r5
  FFF58A38  EF37              mov.l   r3, r7
  FFF58A3A  6475              and     #7, r5
  FFF58A3C  EF26              mov.l   r2, r6
  FFF58A3E  EF1F              mov.l   r1, r15
  FFF58A40  6115              cmp     #1, r5
  FFF58A42  2015              beq.b   loc_FFF58A57  ; XREF OUT: 0xFFF58A57:loc_FFF58A57
  FFF58A44  6125              cmp     #2, r5
  FFF58A46  2011              beq.b   loc_FFF58A57  ; XREF OUT: 0xFFF58A57:loc_FFF58A57
  FFF58A48  FB125A430000      mov.l   #byte_435A, r1  ; XREF OUT: 0x0000435A:byte_435A
  FFF58A4E  6603              mov.l   #0, r3
  FFF58A50  EFF2              mov.l   r15, r2
  FFF58A52  39F4FE            bsr.w   sub_FFF58946  ; XREF OUT: 0xFFF58946:sub_FFF58946
  FFF58A55  2E0D              bra.b   loc_FFF58A62  ; XREF OUT: 0xFFF58A62:loc_FFF58A62
loc_FFF58A57:
  ; XREF IN: 0xFFF58A42(Code_Near_Jump), 0xFFF58A46(Code_Near_Jump)
  FFF58A57  FB125A430000      mov.l   #byte_435A, r1  ; XREF OUT: 0x0000435A:byte_435A
  FFF58A5D  EFF2              mov.l   r15, r2
  FFF58A5F  39C3FE            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
loc_FFF58A62:
  ; XREF IN: 0xFFF58A55(Code_Near_Jump)
  FFF58A62  5865              movu.b  [r6], r5
  FFF58A64  FB125E430000      mov.l   #byte_435E, r1  ; XREF OUT: 0x0000435E:byte_435E
  FFF58A6A  75552F            cmp     #2Fh, r5 ; '/'
  FFF58A6D  1F                bne.s   loc_FFF58A74  ; XREF OUT: 0xFFF58A74:loc_FFF58A74
  FFF58A6E  EF62              mov.l   r6, r2
  FFF58A70  3994FE            bsr.w   sub_FFF58904  ; XREF OUT: 0xFFF58904:sub_FFF58904
  FFF58A73  08                bra.s   loc_FFF58A7B  ; XREF OUT: 0xFFF58A7B:loc_FFF58A7B
loc_FFF58A74:
  ; XREF IN: 0xFFF58A6D(Code_Near_Jump)
  FFF58A74  6603              mov.l   #0, r3
  FFF58A76  EF62              mov.l   r6, r2
  FFF58A78  39CEFE            bsr.w   sub_FFF58946  ; XREF OUT: 0xFFF58946:sub_FFF58946
loc_FFF58A7B:
  ; XREF IN: 0xFFF58A73(Code_Near_Jump)
  FFF58A7B  FB1262430000      mov.l   #byte_4362, r1  ; XREF OUT: 0x00004362:byte_4362
  FFF58A81  EF72              mov.l   r7, r2
  FFF58A83  399FFE            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
  FFF58A86  FB1266430000      mov.l   #byte_4366, r1  ; XREF OUT: 0x00004366:byte_4366
  FFF58A8C  EF82              mov.l   r8, r2
  FFF58A8E  3994FE            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
  FFF58A91  FB425A430000      mov.l   #byte_435A, r4  ; XREF OUT: 0x0000435A:byte_435A
  FFF58A97  5845              movu.b  [r4], r5
  FFF58A99  6105              cmp     #0, r5
  FFF58A9B  1C                bne.s   loc_FFF58A9F  ; XREF OUT: 0xFFF58A9F:loc_FFF58A9F
  FFF58A9C  F84403            mov.b   #3, [r4]
loc_FFF58A9F:
  ; XREF IN: 0xFFF58A9B(Code_Near_Jump)
  FFF58A9F  B145              movu.b  4[r4], r5
  FFF58AA1  6105              cmp     #0, r5
  FFF58AA3  1C                bne.s   loc_FFF58AA7  ; XREF OUT: 0xFFF58AA7:loc_FFF58AA7
  FFF58AA4  3C4403            mov.b   #3, 4[r4]
loc_FFF58AA7:
  ; XREF IN: 0xFFF58AA3(Code_Near_Jump)
  FFF58AA7  B245              movu.b  8[r4], r5
  FFF58AA9  6105              cmp     #0, r5
  FFF58AAB  1C                bne.s   loc_FFF58AAF  ; XREF OUT: 0xFFF58AAF:loc_FFF58AAF
  FFF58AAC  3C4803            mov.b   #3, 8[r4]
loc_FFF58AAF:
  ; XREF IN: 0xFFF58AAB(Code_Near_Jump)
  FFF58AAF  B345              movu.b  0Ch[r4], r5
  FFF58AB1  6105              cmp     #0, r5
  FFF58AB3  1C                bne.s   loc_FFF58AB7  ; XREF OUT: 0xFFF58AB7:loc_FFF58AB7
  FFF58AB4  3C4C03            mov.b   #3, 0Ch[r4]
loc_FFF58AB7:
  ; XREF IN: 0xFFF58AB3(Code_Near_Jump)
  FFF58AB7  3F6803            rtsd    #0Ch, r6-r8
