; ============================================================================
; Function: sub_FFF659E9
; Address:  0xFFF659E9 - 0xFFF65B4A (size=353 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DB5 (sub_FFF64D38) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF667A8 (sub_FFF667A8) [Code_Near_Call]
; ============================================================================

sub_FFF659E9:
  ; XREF IN: 0xFFF64DB5(Code_Near_Call)
  FFF659E9  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF659EF  F14D18            bclr    #5, 18h[r4].b
  FFF659F2  F14C18            bclr    #4, 18h[r4].b
  FFF659F5  F14918            bclr    #1, 18h[r4].b
  FFF659F8  6602              mov.l   #0, r2
  FFF659FA  D342              mov.w   r2, [r4]
  FFF659FC  A1CA              mov.l   r2, 1Ch[r4]
  FFF659FE  A14A              mov.l   r2, 14h[r4]
  FFF65A00  F14818            bclr    #0, 18h[r4].b
  FFF65A03  FB42201A0100      mov.l   #byte_11A20, r4  ; XREF OUT: 0x00011A20:byte_11A20
  FFF65A09  80C2              mov.b   r2, 2[r4]
  FFF65A0B  FB421E1C0100      mov.l   #byte_11C1E, r4  ; XREF OUT: 0x00011C1E:byte_11C1E
  FFF65A11  C342              mov.b   r2, [r4]
  FFF65A13  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF65A19  C342              mov.b   r2, [r4]
  FFF65A1B  FB42D51A0100      mov.l   #byte_11AD5, r4  ; XREF OUT: 0x00011AD5:byte_11AD5
  FFF65A21  C342              mov.b   r2, [r4]
  FFF65A23  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF65A29  C342              mov.b   r2, [r4]
  FFF65A2B  FB42F01A0100      mov.l   #byte_11AF0, r4  ; XREF OUT: 0x00011AF0:byte_11AF0
  FFF65A31  FB32D01A0100      mov.l   #byte_11AD0, r3  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF65A37  C342              mov.b   r2, [r4]
  FFF65A39  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF65A3F  F83AFF00          mov.l   #0FFh, [r3]
  FFF65A43  C342              mov.b   r2, [r4]
  FFF65A45  FB12F41A0100      mov.l   #byte_11AF4, r1  ; XREF OUT: 0x00011AF4:byte_11AF4
  FFF65A4B  7543BB            mov.l   #-45h, r3
  FFF65A4E  7F88              sstr.b
  FFF65A50  FB12801E0000      mov.l   #byte_1E80, r1  ; XREF OUT: 0x00001E80:byte_1E80
  FFF65A56  FB3A8802          mov.l   #288h, r3
  FFF65A5A  6602              mov.l   #0, r2
  FFF65A5C  7F88              sstr.b
  FFF65A5E  FB12D81A0000      mov.l   #byte_1AD8, r1  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF65A64  7543BC            mov.l   #-44h, r3
  FFF65A67  754220            mov.l   #20h, r2 ; ' '
  FFF65A6A  7F88              sstr.b
  FFF65A6C  FB12D91A0100      mov.l   #byte_11AD9, r1  ; XREF OUT: 0x00011AD9:byte_11AD9
  FFF65A72  754310            mov.l   #10h, r3
  FFF65A75  754220            mov.l   #20h, r2 ; ' '
  FFF65A78  7F88              sstr.b
  FFF65A7A  FB12E91A0100      mov.l   #byte_11AE9, r1  ; XREF OUT: 0x00011AE9:byte_11AE9
  FFF65A80  6673              mov.l   #7, r3
  FFF65A82  6602              mov.l   #0, r2
  FFF65A84  7F88              sstr.b
  FFF65A86  FB42381C0100      mov.l   #byte_11C38, r4  ; XREF OUT: 0x00011C38:byte_11C38
  FFF65A8C  F84400            mov.b   #0, [r4]
  FFF65A8F  39190D            bsr.w   sub_FFF667A8  ; XREF OUT: 0xFFF667A8:sub_FFF667A8
  FFF65A92  7544FF            mov.l   #-1, r4
  FFF65A95  FB32141C0100      mov.l   #byte_11C14, r3  ; XREF OUT: 0x00011C14:byte_11C14
  FFF65A9B  FB52151C0100      mov.l   #byte_11C15, r5  ; XREF OUT: 0x00011C15:byte_11C15
  FFF65AA1  C334              mov.b   r4, [r3]
  FFF65AA3  C354              mov.b   r4, [r5]
  FFF65AA5  6605              mov.l   #0, r5
  FFF65AA7  FB421B1C0100      mov.l   #byte_11C1B, r4  ; XREF OUT: 0x00011C1B:byte_11C1B
  FFF65AAD  C345              mov.b   r5, [r4]
  FFF65AAF  FB421C1C0100      mov.l   #byte_11C1C, r4  ; XREF OUT: 0x00011C1C:byte_11C1C
  FFF65AB5  C345              mov.b   r5, [r4]
  FFF65AB7  FB421D1C0100      mov.l   #byte_11C1D, r4  ; XREF OUT: 0x00011C1D:byte_11C1D
  FFF65ABD  C345              mov.b   r5, [r4]
  FFF65ABF  FB42161C0100      mov.l   #byte_11C16, r4  ; XREF OUT: 0x00011C16:byte_11C16
  FFF65AC5  C345              mov.b   r5, [r4]
  FFF65AC7  FB42171C0100      mov.l   #byte_11C17, r4  ; XREF OUT: 0x00011C17:byte_11C17
  FFF65ACD  C345              mov.b   r5, [r4]
  FFF65ACF  FB42181C0100      mov.l   #byte_11C18, r4  ; XREF OUT: 0x00011C18:byte_11C18
  FFF65AD5  C345              mov.b   r5, [r4]
  FFF65AD7  FB42191C0100      mov.l   #byte_11C19, r4  ; XREF OUT: 0x00011C19:byte_11C19
  FFF65ADD  C345              mov.b   r5, [r4]
  FFF65ADF  FB421A1C0100      mov.l   #byte_11C1A, r4  ; XREF OUT: 0x00011C1A:byte_11C1A
  FFF65AE5  C345              mov.b   r5, [r4]
  FFF65AE7  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF65AED  E345              mov.l   r5, [r4]
  FFF65AEF  90C5              mov.w   r5, 4[r4]
  FFF65AF1  924D              mov.w   r5, 12h[r4]
  FFF65AF3  A14D              mov.l   r5, 14h[r4]
  FFF65AF5  FB42E11B0100      mov.l   #byte_11BE1, r4  ; XREF OUT: 0x00011BE1:byte_11BE1
  FFF65AFB  C345              mov.b   r5, [r4]
  FFF65AFD  FB42321C0100      mov.l   #byte_11C32, r4  ; XREF OUT: 0x00011C32:byte_11C32
  FFF65B03  C345              mov.b   r5, [r4]
  FFF65B05  FB42401C0100      mov.l   #byte_11C40, r4  ; XREF OUT: 0x00011C40:byte_11C40
  FFF65B0B  C345              mov.b   r5, [r4]
  FFF65B0D  FB42411C0100      mov.l   #byte_11C41, r4  ; XREF OUT: 0x00011C41:byte_11C41
  FFF65B13  F8490001          mov.w   #100h, [r4]
  FFF65B17  80C5              mov.b   r5, 2[r4]
  FFF65B19  FB42F11A0100      mov.l   #byte_11AF1, r4  ; XREF OUT: 0x00011AF1:byte_11AF1
  FFF65B1F  C345              mov.b   r5, [r4]
  FFF65B21  FB42F21A0100      mov.l   #byte_11AF2, r4  ; XREF OUT: 0x00011AF2:byte_11AF2
  FFF65B27  C345              mov.b   r5, [r4]
  FFF65B29  FB42F31A0100      mov.l   #byte_11AF3, r4  ; XREF OUT: 0x00011AF3:byte_11AF3
  FFF65B2F  C345              mov.b   r5, [r4]
  FFF65B31  FB421F1C0100      mov.l   #byte_11C1F, r4  ; XREF OUT: 0x00011C1F:byte_11C1F
  FFF65B37  C345              mov.b   r5, [r4]
  FFF65B39  FB4208210000      mov.l   #byte_2108, r4  ; XREF OUT: 0x00002108:byte_2108
  FFF65B3F  E345              mov.l   r5, [r4]
  FFF65B41  FB42371C0100      mov.l   #byte_11C37, r4  ; XREF OUT: 0x00011C37:byte_11C37
  FFF65B47  C345              mov.b   r5, [r4]
  FFF65B49  02                rts
