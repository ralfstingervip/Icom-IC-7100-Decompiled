; ============================================================================
; Function: sub_FFF64D38
; Address:  0xFFF64D38 - 0xFFF64DFE (size=198 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE9C (sub_FFF1B9B1) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF659E9 (sub_FFF659E9) [Code_Near_Call]
;   -> 0xFFF686F4 (sub_FFF686F4) [Code_Near_Call]
;   -> 0xFFF6EC8C (sub_FFF6EC8C) [Code_Near_Call]
;   -> 0xFFF6E47C (sub_FFF6E47C) [Code_Near_Call]
;   -> 0xFFF6D91D (sub_FFF6D91D) [Code_Near_Call]
;   -> 0xFFF6D10D (sub_FFF6D10D) [Code_Near_Call]
;   -> 0xFFF6C9D8 (sub_FFF6C9D8) [Code_Near_Call]
;   -> 0xFFF6FF11 (sub_FFF6FF11) [Code_Near_Call]
;   -> 0xFFF6F51B (sub_FFF6F51B) [Code_Near_Call]
; ============================================================================

sub_FFF64D38:
  ; XREF IN: 0xFFF1BE9C(Code_Near_Call)
  FFF64D38  6605              mov.l   #0, r5
  FFF64D3A  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF64D40  FB32201A0100      mov.l   #byte_11A20, r3  ; XREF OUT: 0x00011A20:byte_11A20
  FFF64D46  C345              mov.b   r5, [r4]
  FFF64D48  FB42281A0100      mov.l   #byte_11A28, r4  ; XREF OUT: 0x00011A28:byte_11A28
  FFF64D4E  D335              mov.w   r5, [r3]
  FFF64D50  C345              mov.b   r5, [r4]
  FFF64D52  B0BD              movu.b  3[r3], r5
  FFF64D54  FB42BC1A0100      mov.l   #byte_11ABC, r4  ; XREF OUT: 0x00011ABC:byte_11ABC
  FFF64D5A  75253F            and     #3Fh, r5 ; '?'
  FFF64D5D  80BD              mov.b   r5, 3[r3]
  FFF64D5F  F13D03            bclr    #5, 3[r3].b
  FFF64D62  6605              mov.l   #0, r5
  FFF64D64  C345              mov.b   r5, [r4]
  FFF64D66  FB42BD1A0100      mov.l   #byte_11ABD, r4  ; XREF OUT: 0x00011ABD:byte_11ABD
  FFF64D6C  F13C03            bclr    #4, 3[r3].b
  FFF64D6F  C345              mov.b   r5, [r4]
  FFF64D71  FB42CE1A0100      mov.l   #byte_11ACE, r4  ; XREF OUT: 0x00011ACE:byte_11ACE
  FFF64D77  C345              mov.b   r5, [r4]
  FFF64D79  FB42CF1A0100      mov.l   #byte_11ACF, r4  ; XREF OUT: 0x00011ACF:byte_11ACF
  FFF64D7F  80B5              mov.b   r5, 2[r3]
  FFF64D81  C345              mov.b   r5, [r4]
  FFF64D83  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF64D89  5B11              movu.b  r1, r1
  FFF64D8B  F13B03            bclr    #3, 3[r3].b
  FFF64D8E  3D5300            mov.w   #0, 6[r5]
  FFF64D91  6101              cmp     #0, r1
  FFF64D93  2110              bne.b   loc_FFF64DA3  ; XREF OUT: 0xFFF64DA3:loc_FFF64DA3
  FFF64D95  6605              mov.l   #0, r5
  FFF64D97  FB42BE1A0100      mov.l   #byte_11ABE, r4  ; XREF OUT: 0x00011ABE:byte_11ABE
  FFF64D9D  E345              mov.l   r5, [r4]
  FFF64D9F  8145              mov.b   r5, 4[r4]
  FFF64DA1  834D              mov.b   r5, 0Dh[r4]
loc_FFF64DA3:
  ; XREF IN: 0xFFF64D93(Code_Near_Jump)
  FFF64DA3  6605              mov.l   #0, r5
  FFF64DA5  FB42BE1A0100      mov.l   #byte_11ABE, r4  ; XREF OUT: 0x00011ABE:byte_11ABE
  FFF64DAB  814D              mov.b   r5, 5[r4]
  FFF64DAD  90CD              mov.w   r5, 6[r4]
  FFF64DAF  A0C5              mov.l   r5, 8[r4]
  FFF64DB1  8345              mov.b   r5, 0Ch[r4]
  FFF64DB3  91CD              mov.w   r5, 0Eh[r4]
  FFF64DB5  05340C00          bsr.a   sub_FFF659E9  ; XREF OUT: 0xFFF659E9:sub_FFF659E9
  FFF64DB9  053B3900          bsr.a   sub_FFF686F4  ; XREF OUT: 0xFFF686F4:sub_FFF686F4
  FFF64DBD  05CF9E00          bsr.a   sub_FFF6EC8C  ; XREF OUT: 0xFFF6EC8C:sub_FFF6EC8C
  FFF64DC1  05BB9600          bsr.a   sub_FFF6E47C  ; XREF OUT: 0xFFF6E47C:sub_FFF6E47C
  FFF64DC5  05588B00          bsr.a   sub_FFF6D91D  ; XREF OUT: 0xFFF6D91D:sub_FFF6D91D
  FFF64DC9  05448300          bsr.a   sub_FFF6D10D  ; XREF OUT: 0xFFF6D10D:sub_FFF6D10D
  FFF64DCD  050B7C00          bsr.a   sub_FFF6C9D8  ; XREF OUT: 0xFFF6C9D8:sub_FFF6C9D8
  FFF64DD1  0540B100          bsr.a   sub_FFF6FF11  ; XREF OUT: 0xFFF6FF11:sub_FFF6FF11
  FFF64DD5  0546A700          bsr.a   sub_FFF6F51B  ; XREF OUT: 0xFFF6F51B:sub_FFF6F51B
  FFF64DD9  6605              mov.l   #0, r5
  FFF64DDB  FB42251A0100      mov.l   #byte_11A25, r4  ; XREF OUT: 0x00011A25:byte_11A25
  FFF64DE1  C345              mov.b   r5, [r4]
  FFF64DE3  FB42271A0100      mov.l   #byte_11A27, r4  ; XREF OUT: 0x00011A27:byte_11A27
  FFF64DE9  C345              mov.b   r5, [r4]
  FFF64DEB  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF64DF1  F84401            mov.b   #1, [r4]
  FFF64DF4  FB42291A0100      mov.l   #byte_11A29, r4  ; XREF OUT: 0x00011A29:byte_11A29
  FFF64DFA  F84400            mov.b   #0, [r4]
  FFF64DFD  02                rts
