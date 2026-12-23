; ============================================================================
; Function: sub_FFF33A74
; Address:  0xFFF33A74 - 0xFFF33C9F (size=555 bytes, chunks=1)
; Callees (13):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF6BDFF (sub_FFF6BDFF) [Code_Near_Call]
;   -> 0xFFF61D24 (sub_FFF61D24) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
;   -> 0xFFF61D8C (sub_FFF61D8C) [Code_Near_Call]
;   -> 0xFFF26150 (sub_FFF26150) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF6BC31 (sub_FFF6BC31) [Code_Near_Call]
;   -> 0xFFF67817 (sub_FFF67817) [Code_Near_Call]
;   -> 0xFFF6BF31 (sub_FFF6BF31) [Code_Near_Call]
;   -> 0xFFF32E6D (sub_FFF32E6D) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EBAD: 'RPT:'
; ============================================================================

sub_FFF33A74:
  ; XREF IN: 0xFFF8183C(Data_Offset)
  FFF33A74  6E6A              pushm   r6-r10
  FFF33A76  60C0              sub     #0Ch, sp
  FFF33A78  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF33A7E  B94D              movu.w  0Ah[r4], r5
  FFF33A80  FB8217B20000      mov.l   #byte_B217, r8  ; XREF OUT: 0x0000B217:byte_B217
  FFF33A86  7152DB            add     #-25h, r5, r2
  FFF33A89  EF81              mov.l   r8, r1
  FFF33A8B  5F22              movu.w  r2, r2
  FFF33A8D  392AAC            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF33A90  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF33A96  BACE              movu.w  16h[r4], r6
  FFF33A98  716401            add     #1, r6, r4
  FFF33A9B  9104              mov.w   r4, 0Ch+var_4[sp]
  FFF33A9D  05628303          bsr.a   sub_FFF6BDFF  ; XREF OUT: 0xFFF6BDFF:sub_FFF6BDFF
  FFF33AA1  6216              add     #1, r6
  FFF33AA3  4716              cmp     r1, r6
  FFF33AA5  2B08              ble.b   loc_FFF33AAD  ; XREF OUT: 0xFFF33AAD:loc_FFF33AAD
  FFF33AA7  05588303          bsr.a   sub_FFF6BDFF  ; XREF OUT: 0xFFF6BDFF:sub_FFF6BDFF
  FFF33AAB  9101              mov.w   r1, 0Ch+var_4[sp]
loc_FFF33AAD:
  ; XREF IN: 0xFFF33AA5(Code_Near_Jump)
  FFF33AAD  C5080803          mov.b   0Ch+var_4[sp], 3[r8]
  FFF33AB1  C5080902          mov.b   0Ch+var_3[sp], 2[r8]
  FFF33AB5  054A8303          bsr.a   sub_FFF6BDFF  ; XREF OUT: 0xFFF6BDFF:sub_FFF6BDFF
  FFF33AB9  9101              mov.w   r1, 0Ch+var_4[sp]
  FFF33ABB  FBA2D81A0100      mov.l   #byte_11AD8, r10  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF33AC1  C5080805          mov.b   0Ch+var_4[sp], 5[r8]
  FFF33AC5  C5080904          mov.b   0Ch+var_3[sp], 4[r8]
  FFF33AC9  F4A7              btst    #7, [r10].b
  FFF33ACB  3A1801            beq.w   loc_FFF33BE3  ; XREF OUT: 0xFFF33BE3:loc_FFF33BE3
  FFF33ACE  FB120C1B0000      mov.l   #byte_1B0C, r1  ; XREF OUT: 0x00001B0C:byte_1B0C
  FFF33AD4  0550E202          bsr.a   sub_FFF61D24  ; XREF OUT: 0xFFF61D24:sub_FFF61D24
  FFF33AD8  6101              cmp     #0, r1
  FFF33ADA  3AFB00            beq.w   loc_FFF33BD5  ; XREF OUT: 0xFFF33BD5:loc_FFF33BD5
  FFF33ADD  F9840600          mov.b   #0, 6[r8]
  FFF33AE1  FB22211B0000      mov.l   #byte_1B21, r2  ; XREF OUT: 0x00001B21:byte_1B21
  FFF33AE7  718107            add     #7, r8, r1
  FFF33AEA  66A3              mov.l   #0Ah, r3
  FFF33AEC  398CF6            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33AEF  F9840B2F          mov.b   #2Fh, 0Bh[r8] ; '/'
  FFF33AF3  F9840E2F          mov.b   #2Fh, 0Eh[r8] ; '/'
  FFF33AF7  FB222C1B0000      mov.l   #byte_1B2C, r2  ; XREF OUT: 0x00001B2C:byte_1B2C
  FFF33AFD  718111            add     #11h, r8, r1
  FFF33B00  6683              mov.l   #8, r3
  FFF33B02  3976F6            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33B05  598511            movu.b  11h[r8], r5
  FFF33B08  61F5              cmp     #0Fh, r5
  FFF33B0A  1D                bne.s   loc_FFF33B0F  ; XREF OUT: 0xFFF33B0F:loc_FFF33B0F
  FFF33B0B  F9841104          mov.b   #4, 11h[r8]
loc_FFF33B0F:
  ; XREF IN: 0xFFF33B0A(Code_Near_Jump)
  FFF33B0F  718619            add     #19h, r8, r6
  FFF33B12  EF61              mov.l   r6, r1
  FFF33B14  66B3              mov.l   #0Bh, r3
  FFF33B16  754220            mov.l   #20h, r2 ; ' '
  FFF33B19  7F88              sstr.b
  FFF33B1B  FB220C1B0000      mov.l   #byte_1B0C, r2  ; XREF OUT: 0x00001B0C:byte_1B0C
  FFF33B21  EF61              mov.l   r6, r1
  FFF33B23  66A3              mov.l   #0Ah, r3
  FFF33B25  718724            add     #24h, r8, r7 ; '$'
  FFF33B28  3950F6            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF33B2B  EF71              mov.l   r7, r1
  FFF33B2D  6663              mov.l   #6, r3
  FFF33B2F  754220            mov.l   #20h, r2 ; ' '
  FFF33B32  7F88              sstr.b
  FFF33B34  71862A            add     #2Ah, r8, r6 ; '*'
  FFF33B37  EF61              mov.l   r6, r1
  FFF33B39  6623              mov.l   #2, r3
  FFF33B3B  754220            mov.l   #20h, r2 ; ' '
  FFF33B3E  7F88              sstr.b
  FFF33B40  EF71              mov.l   r7, r1
  FFF33B42  FB22171B0000      mov.l   #byte_1B17, r2  ; XREF OUT: 0x00001B17:byte_1B17
  FFF33B48  6663              mov.l   #6, r3
  FFF33B4A  7F8F              smovf
  FFF33B4C  FB421E1B0000      mov.l   #byte_1B1E, r4  ; XREF OUT: 0x00001B1E:byte_1B1E
  FFF33B52  D046              mov.w   [r4], [r6]
  FFF33B54  71873F            add     #3Fh, r8, r7 ; '?'
  FFF33B57  F9844300          mov.b   #0, 43h[r8]
  FFF33B5B  EF71              mov.l   r7, r1
  FFF33B5D  6643              mov.l   #4, r3
  FFF33B5F  754220            mov.l   #20h, r2 ; ' '
  FFF33B62  7F88              sstr.b
  FFF33B64  718656            add     #56h, r8, r6 ; 'V'
  FFF33B67  EF61              mov.l   r6, r1
  FFF33B69  66D3              mov.l   #0Dh, r3
  FFF33B6B  754220            mov.l   #20h, r2 ; ' '
  FFF33B6E  7F88              sstr.b
  FFF33B70  718944            add     #44h, r8, r9 ; 'D'
  FFF33B73  EF91              mov.l   r9, r1
  FFF33B75  754312            mov.l   #12h, r3
  FFF33B78  754220            mov.l   #20h, r2 ; ' '
  FFF33B7B  7F88              sstr.b
  FFF33B7D  FB12581B0000      mov.l   #byte_1B58, r1  ; XREF OUT: 0x00001B58:byte_1B58
  FFF33B83  0509E202          bsr.a   sub_FFF61D8C  ; XREF OUT: 0xFFF61D8C:sub_FFF61D8C
  FFF33B87  6101              cmp     #0, r1
  FFF33B89  205A              beq.b   loc_FFF33BE3  ; XREF OUT: 0xFFF33BE3:loc_FFF33BE3
  FFF33B8B  FB42ADEBF9FF      mov.l   #aRpt_0, r4; "RPT:"  ; XREF OUT: 0xFFF9EBAD:aRpt_0
  FFF33B91  E047              mov.l   [r4], [r7]
  FFF33B93  EF61              mov.l   r6, r1
  FFF33B95  FB22581B0000      mov.l   #byte_1B58, r2  ; XREF OUT: 0x00001B58:byte_1B58
  FFF33B9B  6683              mov.l   #8, r3
  FFF33B9D  7F8F              smovf
  FFF33B9F  FB62D91A0100      mov.l   #byte_11AD9, r6  ; XREF OUT: 0x00011AD9:byte_11AD9
  FFF33BA5  5865              movu.b  [r6], r5
  FFF33BA7  7555FF            cmp     #-1, r5
  FFF33BAA  2039              beq.b   loc_FFF33BE3  ; XREF OUT: 0xFFF33BE3:loc_FFF33BE3
  FFF33BAC  EF61              mov.l   r6, r1
  FFF33BAE  754210            mov.l   #10h, r2
  FFF33BB1  059F25FF          bsr.a   sub_FFF26150  ; XREF OUT: 0xFFF26150:sub_FFF26150
  FFF33BB5  6101              cmp     #0, r1
  FFF33BB7  212C              bne.b   loc_FFF33BE3  ; XREF OUT: 0xFFF33BE3:loc_FFF33BE3
  FFF33BB9  396882            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF33BBC  EF13              mov.l   r1, r3
  FFF33BBE  EF61              mov.l   r6, r1
  FFF33BC0  754210            mov.l   #10h, r2
  FFF33BC3  05C477FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF33BC7  EF62              mov.l   r6, r2
  FFF33BC9  EF13              mov.l   r1, r3
  FFF33BCB  EF91              mov.l   r9, r1
  FFF33BCD  7F8F              smovf
  FFF33BCF  F9844301          mov.b   #1, 43h[r8]
  FFF33BD3  2E10              bra.b   loc_FFF33BE3  ; XREF OUT: 0xFFF33BE3:loc_FFF33BE3
loc_FFF33BD5:
  ; XREF IN: 0xFFF33ADA(Code_Near_Jump)
  FFF33BD5  F9840601          mov.b   #1, 6[r8]
  FFF33BD9  718107            add     #7, r8, r1
  FFF33BDC  754213            mov.l   #13h, r2
  FFF33BDF  05528003          bsr.a   sub_FFF6BC31  ; XREF OUT: 0xFFF6BC31:sub_FFF6BC31
loc_FFF33BE3:
  ; XREF IN: 0xFFF33ACB(Code_Near_Jump), 0xFFF33B89(Code_Near_Jump), 0xFFF33BAA(Code_Near_Jump), 0xFFF33BB7(Code_Near_Jump), 0xFFF33BD3(Code_Near_Jump)
  FFF33BE3  F4A7              btst    #7, [r10].b
  FFF33BE5  1F                bne.s   loc_FFF33BEC  ; XREF OUT: 0xFFF33BEC:loc_FFF33BEC
  FFF33BE6  F9851600          mov.w   #0, 2Ch[r8]
  FFF33BEA  2E37              bra.b   loc_FFF33C21  ; XREF OUT: 0xFFF33C21:loc_FFF33C21
loc_FFF33BEC:
  ; XREF IN: 0xFFF33BE5(Code_Near_Jump)
  FFF33BEC  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF33BF2  B04D              movu.b  1[r4], r5
  FFF33BF4  6115              cmp     #1, r5
  FFF33BF6  2021              beq.b   loc_FFF33C17  ; XREF OUT: 0xFFF33C17:loc_FFF33C17
  FFF33BF8  6135              cmp     #3, r5
  FFF33BFA  2013              beq.b   loc_FFF33C0D  ; XREF OUT: 0xFFF33C0D:loc_FFF33C0D
  FFF33BFC  6145              cmp     #4, r5
  FFF33BFE  211F              bne.b   loc_FFF33C1D  ; XREF OUT: 0xFFF33C1D:loc_FFF33C1D
  FFF33C00  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF33C06  F55318            btst    #3, 18h[r5].b
  FFF33C09  210E              bne.b   loc_FFF33C17  ; XREF OUT: 0xFFF33C17:loc_FFF33C17
  FFF33C0B  2E12              bra.b   loc_FFF33C1D  ; XREF OUT: 0xFFF33C1D:loc_FFF33C1D
loc_FFF33C0D:
  ; XREF IN: 0xFFF33BFA(Code_Near_Jump)
  FFF33C0D  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF33C13  F55318            btst    #3, 18h[r5].b
  FFF33C16  17                beq.s   loc_FFF33C1D  ; XREF OUT: 0xFFF33C1D:loc_FFF33C1D
loc_FFF33C17:
  ; XREF IN: 0xFFF33BF6(Code_Near_Jump), 0xFFF33C09(Code_Near_Jump)
  FFF33C17  F989160201        mov.w   #102h, 2Ch[r8]
  FFF33C1C  0D                bra.s   loc_FFF33C21  ; XREF OUT: 0xFFF33C21:loc_FFF33C21
loc_FFF33C1D:
  ; XREF IN: 0xFFF33BFE(Code_Near_Jump), 0xFFF33C0B(Code_Near_Jump), 0xFFF33C16(Code_Near_Jump)
  FFF33C1D  F9851601          mov.w   #1, 2Ch[r8]
loc_FFF33C21:
  ; XREF IN: 0xFFF33BEA(Code_Near_Jump), 0xFFF33C1C(Code_Near_Jump)
  FFF33C21  71872F            add     #2Fh, r8, r7 ; '/'
  FFF33C24  EF71              mov.l   r7, r1
  FFF33C26  6683              mov.l   #8, r3
  FFF33C28  754220            mov.l   #20h, r2 ; ' '
  FFF33C2B  7F88              sstr.b
  FFF33C2D  718637            add     #37h, r8, r6 ; '7'
  FFF33C30  EF61              mov.l   r6, r1
  FFF33C32  6683              mov.l   #8, r3
  FFF33C34  754220            mov.l   #20h, r2 ; ' '
  FFF33C37  7F88              sstr.b
  FFF33C39  F4A7              btst    #7, [r10].b
  FFF33C3B  2061              beq.b   loc_FFF33C9C  ; XREF OUT: 0xFFF33C9C:loc_FFF33C9C
  FFF33C3D  EF02              mov.l   sp, r2
  FFF33C3F  710104            add     #0Ch+var_8, sp, r1
  FFF33C42  05D53B03          bsr.a   sub_FFF67817  ; XREF OUT: 0xFFF67817:sub_FFF67817
  FFF33C46  A80C              mov.l   0Ch+var_8[sp], r4
  FFF33C48  EF02              mov.l   sp, r2
  FFF33C4A  FD749464          divu    #64h, r4 ; 'd'
  FFF33C4E  FD8145            shlr    #1, r4, r5
  FFF33C51  068805            add     [sp].l, r5
  FFF33C54  FC2745            divu    r4, r5
  FFF33C57  C7852E            mov.b   r5, 2Eh[r8]
  FFF33C5A  710104            add     #0Ch+var_8, sp, r1
  FFF33C5D  05D48203          bsr.a   sub_FFF6BF31  ; XREF OUT: 0xFFF6BF31:sub_FFF6BF31
  FFF33C61  A80C              mov.l   0Ch+var_8[sp], r4
  FFF33C63  FD7894401F        divu    #1F40h, r4
  FFF33C68  FD8145            shlr    #1, r4, r5
  FFF33C6B  EC04              mov.l   0Ch+var_C[sp], r4
  FFF33C6D  A00D              mov.l   r5, 0Ch+var_8[sp]
  FFF33C6F  FD7894401F        divu    #1F40h, r4
  FFF33C74  FD8142            shlr    #1, r4, r2
  FFF33C77  E302              mov.l   r2, 0Ch+var_C[sp]
  FFF33C79  6115              cmp     #1, r5
  FFF33C7B  2205              bgeu.b  loc_FFF33C80  ; XREF OUT: 0xFFF33C80:loc_FFF33C80
  FFF33C7D  3E0101            mov.l   #1, 0Ch+var_8[sp]
loc_FFF33C80:
  ; XREF IN: 0xFFF33C7B(Code_Near_Jump)
  FFF33C80  EF71              mov.l   r7, r1
  FFF33C82  6683              mov.l   #8, r3
  FFF33C84  39E9F1            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF33C87  A80A              mov.l   0Ch+var_8[sp], r2
  FFF33C89  EF61              mov.l   r6, r1
  FFF33C8B  6683              mov.l   #8, r3
  FFF33C8D  39E0F1            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF33C90  718263            add     #63h, r8, r2 ; 'c'
  FFF33C93  6601              mov.l   #0, r1
  FFF33C95  058A13FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF33C99  3F6A08            rtsd    #20h, r6-r10 ; ' '
loc_FFF33C9C:
  ; XREF IN: 0xFFF33C3B(Code_Near_Jump)
  FFF33C9C  3F6A08            rtsd    #20h, r6-r10
