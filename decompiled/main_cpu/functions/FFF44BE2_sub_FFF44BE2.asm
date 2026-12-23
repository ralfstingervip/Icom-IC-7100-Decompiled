; ============================================================================
; Function: sub_FFF44BE2
; Address:  0xFFF44BE2 - 0xFFF44D6E (size=396 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7C4 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF44B1E (sub_FFF44B1E) [Code_Near_Call]
; ============================================================================

sub_FFF44BE2:
  ; XREF IN: 0xFFF1B7C4(Code_Near_Call)
  FFF44BE2  FB1261DC0000      mov.l   #byte_DC61, r1  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44BE8  6633              mov.l   #3, r3
  FFF44BEA  6602              mov.l   #0, r2
  FFF44BEC  7F88              sstr.b
  FFF44BEE  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44BF4  F15101            bset    #1, 1[r5].b
  FFF44BF7  FB4264DC0000      mov.l   #byte_DC64, r4  ; XREF OUT: 0x0000DC64:byte_DC64
  FFF44BFD  F84401            mov.b   #1, [r4]
  FFF44C00  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44C06  F15001            bset    #0, 1[r5].b
  FFF44C09  5845              movu.b  [r4], r5
  FFF44C0B  6602              mov.l   #0, r2
  FFF44C0D  752534            and     #34h, r5 ; '4'
  FFF44C10  753534            or      #34h, r5 ; '4'
  FFF44C13  C345              mov.b   r5, [r4]
  FFF44C15  B04D              movu.b  1[r4], r5
  FFF44C17  FB126ADC0000      mov.l   #byte_DC6A, r1  ; XREF OUT: 0x0000DC6A:byte_DC6A
  FFF44C1D  752531            and     #31h, r5 ; '1'
  FFF44C20  753531            or      #31h, r5 ; '1'
  FFF44C23  804D              mov.b   r5, 1[r4]
  FFF44C25  FB4267DC0000      mov.l   #byte_DC67, r4  ; XREF OUT: 0x0000DC67:byte_DC67
  FFF44C2B  D342              mov.w   r2, [r4]
  FFF44C2D  80C2              mov.b   r2, 2[r4]
  FFF44C2F  6683              mov.l   #8, r3
  FFF44C31  7F88              sstr.b
  FFF44C33  FB1272DC0000      mov.l   #byte_DC72, r1  ; XREF OUT: 0x0000DC72:byte_DC72
  FFF44C39  6683              mov.l   #8, r3
  FFF44C3B  6602              mov.l   #0, r2
  FFF44C3D  7F88              sstr.b
  FFF44C3F  FB127ADC0000      mov.l   #byte_DC7A, r1  ; XREF OUT: 0x0000DC7A:byte_DC7A
  FFF44C45  6683              mov.l   #8, r3
  FFF44C47  6602              mov.l   #0, r2
  FFF44C49  7F88              sstr.b
  FFF44C4B  FB1282DC0000      mov.l   #byte_DC82, r1  ; XREF OUT: 0x0000DC82:byte_DC82
  FFF44C51  66C3              mov.l   #0Ch, r3
  FFF44C53  6602              mov.l   #0, r2
  FFF44C55  7F88              sstr.b
  FFF44C57  FB428EDC0000      mov.l   #byte_DC8E, r4  ; XREF OUT: 0x0000DC8E:byte_DC8E
  FFF44C5D  F844FE            mov.b   #-2, [r4]
  FFF44C60  6602              mov.l   #0, r2
  FFF44C62  FB428FDC0000      mov.l   #byte_DC8F, r4  ; XREF OUT: 0x0000DC8F:byte_DC8F
  FFF44C68  C342              mov.b   r2, [r4]
  FFF44C6A  FB1290DC0000      mov.l   #byte_DC90, r1  ; XREF OUT: 0x0000DC90:byte_DC90
  FFF44C70  6653              mov.l   #5, r3
  FFF44C72  7F88              sstr.b
  FFF44C74  6602              mov.l   #0, r2
  FFF44C76  FB42DE370000      mov.l   #byte_37DE, r4  ; XREF OUT: 0x000037DE:byte_37DE
  FFF44C7C  D342              mov.w   r2, [r4]
  FFF44C7E  FB1295DC0000      mov.l   #byte_DC95, r1  ; XREF OUT: 0x0000DC95:byte_DC95
  FFF44C84  6663              mov.l   #6, r3
  FFF44C86  7F88              sstr.b
  FFF44C88  FB42ADCCF9FF      mov.l   #unk_FFF9CCAD, r4  ; XREF OUT: 0xFFF9CCAD:unk_FFF9CCAD
  FFF44C8E  B1CD              movu.b  7[r4], r5
  FFF44C90  FB429BDC0000      mov.l   #byte_DC9B, r4  ; XREF OUT: 0x0000DC9B:byte_DC9B
  FFF44C96  C345              mov.b   r5, [r4]
  FFF44C98  804D              mov.b   r5, 1[r4]
  FFF44C9A  FB42B7CCF9FF      mov.l   #unk_FFF9CCB7, r4  ; XREF OUT: 0xFFF9CCB7:unk_FFF9CCB7
  FFF44CA0  B1CD              movu.b  7[r4], r5
  FFF44CA2  FB429DDC0000      mov.l   #byte_DC9D, r4  ; XREF OUT: 0x0000DC9D:byte_DC9D
  FFF44CA8  C345              mov.b   r5, [r4]
  FFF44CAA  804D              mov.b   r5, 1[r4]
  FFF44CAC  FB429FDC0000      mov.l   #byte_DC9F, r4  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF44CB2  5845              movu.b  [r4], r5
  FFF44CB4  FB12A3DC0000      mov.l   #byte_DCA3, r1  ; XREF OUT: 0x0000DCA3:byte_DCA3
  FFF44CBA  64F5              and     #0Fh, r5
  FFF44CBC  7625F300          and     #0F3h, r5
  FFF44CC0  7625FC00          and     #0FCh, r5
  FFF44CC4  C345              mov.b   r5, [r4]
  FFF44CC6  B04D              movu.b  1[r4], r5
  FFF44CC8  6653              mov.l   #5, r3
  FFF44CCA  64F5              and     #0Fh, r5
  FFF44CCC  7625F300          and     #0F3h, r5
  FFF44CD0  7625FC00          and     #0FCh, r5
  FFF44CD4  804D              mov.b   r5, 1[r4]
  FFF44CD6  FB52A1DC0000      mov.l   #byte_DCA1, r5  ; XREF OUT: 0x0000DCA1:byte_DCA1
  FFF44CDC  F85500            mov.w   #0, [r5]
  FFF44CDF  6602              mov.l   #0, r2
  FFF44CE1  7F88              sstr.b
  FFF44CE3  FB12A8DC0000      mov.l   #byte_DCA8, r1  ; XREF OUT: 0x0000DCA8:byte_DCA8
  FFF44CE9  66C3              mov.l   #0Ch, r3
  FFF44CEB  6602              mov.l   #0, r2
  FFF44CED  7F88              sstr.b
  FFF44CEF  FB42E0370000      mov.l   #byte_37E0, r4  ; XREF OUT: 0x000037E0:byte_37E0
  FFF44CF5  F84200000060      mov.l   #60000000h, [r4]
  FFF44CFB  F942010A00F82A    mov.l   #2AF8000Ah, 4[r4]
  FFF44D02  F94E02500050      mov.l   #500050h, 8[r4]
  FFF44D08  F94E03010001      mov.l   #byte_10001, 0Ch[r4]  ; XREF OUT: 0x00010001:byte_10001
  FFF44D0E  FB42F0370000      mov.l   #byte_37F0, r4  ; XREF OUT: 0x000037F0:byte_37F0
  FFF44D14  F84201007802      mov.l   #2780001h, [r4]
  FFF44D1A  F94E01050003      mov.l   #30005h, 4[r4]
  FFF44D20  3D4402            mov.w   #2, 8[r4]
  FFF44D23  6602              mov.l   #0, r2
  FFF44D25  FB42B4DC0000      mov.l   #byte_DCB4, r4  ; XREF OUT: 0x0000DCB4:byte_DCB4
  FFF44D2B  D342              mov.w   r2, [r4]
  FFF44D2D  FB42B6DC0000      mov.l   #byte_DCB6, r4  ; XREF OUT: 0x0000DCB6:byte_DCB6
  FFF44D33  C342              mov.b   r2, [r4]
  FFF44D35  FB12D4DB0000      mov.l   #byte_DBD4, r1  ; XREF OUT: 0x0000DBD4:byte_DBD4
  FFF44D3B  66C3              mov.l   #0Ch, r3
  FFF44D3D  7F88              sstr.b
  FFF44D3F  39DFFD            bsr.w   sub_FFF44B1E  ; XREF OUT: 0xFFF44B1E:sub_FFF44B1E
  FFF44D42  6605              mov.l   #0, r5
  FFF44D44  FB4272370000      mov.l   #byte_3772, r4  ; XREF OUT: 0x00003772:byte_3772
  FFF44D4A  E345              mov.l   r5, [r4]
  FFF44D4C  90C5              mov.w   r5, 4[r4]
  FFF44D4E  A645              mov.l   r5, 60h[r4]
  FFF44D50  F94932FF00        mov.w   #0FFh, 64h[r4]
  FFF44D55  FB425FDC0000      mov.l   #byte_DC5F, r4  ; XREF OUT: 0x0000DC5F:byte_DC5F
  FFF44D5B  F84400            mov.b   #0, [r4]
  FFF44D5E  FB4260DC0000      mov.l   #byte_DC60, r4  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF44D64  5845              movu.b  [r4], r5
  FFF44D66  752510            and     #10h, r5
  FFF44D69  C345              mov.b   r5, [r4]
  FFF44D6B  F044              bset    #4, [r4].b
  FFF44D6D  02                rts
