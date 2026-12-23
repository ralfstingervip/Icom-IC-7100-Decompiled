; ============================================================================
; Function: sub_FFF33C9F
; Address:  0xFFF33C9F - 0xFFF33E95 (size=502 bytes, chunks=1)
; Callees (13):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF6BE93 (sub_FFF6BE93) [Code_Near_Call]
;   -> 0xFFF6BF11 (sub_FFF6BF11) [Code_Near_Call]
;   -> 0xFFF65FC9 (sub_FFF65FC9) [Code_Near_Call]
;   -> 0xFFF65FE5 (sub_FFF65FE5) [Code_Near_Call]
;   -> 0xFFF6BEAA (sub_FFF6BEAA) [Code_Near_Call]
;   -> 0xFFF67817 (sub_FFF67817) [Code_Near_Call]
;   -> 0xFFF6BF31 (sub_FFF6BF31) [Code_Near_Call]
;   -> 0xFFF32E6D (sub_FFF32E6D) [Code_Near_Call]
;   -> 0xFFF26BB9 (sub_FFF26BB9) [Code_Near_Call]
;   -> 0xFFF26BD2 (sub_FFF26BD2) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9EBB2: '(T )'
;   0xFFF9EBCB: 'DV Auto Reply Voice'
;   0xFFF9EA02: '-:-- '
; ============================================================================

sub_FFF33C9F:
  ; XREF IN: 0xFFF8184C(Data_Offset), 0xFFF8186C(Data_Offset)
  FFF33C9F  6E6D              pushm   r6-r13
  FFF33CA1  6080              sub     #8, sp
  FFF33CA3  FBD2D9C00000      mov.l   #byte_C0D9, r13  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF33CA9  5CD5              movu.w  [r13], r5
  FFF33CAB  FBA217B20000      mov.l   #byte_B217, r10  ; XREF OUT: 0x0000B217:byte_B217
  FFF33CB1  7152DB            add     #-25h, r5, r2
  FFF33CB4  EFA1              mov.l   r10, r1
  FFF33CB6  5F22              movu.w  r2, r2
  FFF33CB8  39FFA9            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF33CBB  5CD5              movu.w  [r13], r5
  FFF33CBD  755538            cmp     #38h, r5 ; '8'
  FFF33CC0  211D              bne.b   loc_FFF33CDD  ; XREF OUT: 0xFFF33CDD:loc_FFF33CDD
  FFF33CC2  FB32FBB10000      mov.l   #byte_B1FB, r3  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF33CC8  FB42B2EBF9FF      mov.l   #aT_1, r4; "(T )"  ; XREF OUT: 0xFFF9EBB2:aT_1
  FFF33CCE  E043              mov.l   [r4], [r3]
  FFF33CD0  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF33CD6  5854              movu.b  [r5], r4
  FFF33CD8  714531            add     #31h, r4, r5 ; '1'
  FFF33CDB  80B5              mov.b   r5, 2[r3]
loc_FFF33CDD:
  ; XREF IN: 0xFFF33CC0(Code_Near_Jump)
  FFF33CDD  71A602            add     #2, r10, r6
  FFF33CE0  EF61              mov.l   r6, r1
  FFF33CE2  754313            mov.l   #13h, r3
  FFF33CE5  754220            mov.l   #20h, r2 ; ' '
  FFF33CE8  7F88              sstr.b
  FFF33CEA  71AC18            add     #18h, r10, r12
  FFF33CED  EFC1              mov.l   r12, r1
  FFF33CEF  6653              mov.l   #5, r3
  FFF33CF1  754220            mov.l   #20h, r2 ; ' '
  FFF33CF4  7F88              sstr.b
  FFF33CF6  71AB1D            add     #1Dh, r10, r11
  FFF33CF9  EFB1              mov.l   r11, r1
  FFF33CFB  6653              mov.l   #5, r3
  FFF33CFD  754220            mov.l   #20h, r2 ; ' '
  FFF33D00  7F88              sstr.b
  FFF33D02  5CD5              movu.w  [r13], r5
  FFF33D04  755538            cmp     #38h, r5 ; '8'
  FFF33D07  2127              bne.b   loc_FFF33D2E  ; XREF OUT: 0xFFF33D2E:loc_FFF33D2E
  FFF33D09  FB52461C0100      mov.l   #byte_11C46, r5  ; XREF OUT: 0x00011C46:byte_11C46
  FFF33D0F  5855              movu.b  [r5], r5
  FFF33D11  FB42A8170000      mov.l   #byte_17A8, r4  ; XREF OUT: 0x000017A8:byte_17A8
  FFF33D17  751518            mul     #18h, r5
  FFF33D1A  4B54              add     r5, r4
  FFF33D1C  5845              movu.b  [r4], r5
  FFF33D1E  6115              cmp     #1, r5
  FFF33D20  2132              bne.b   loc_FFF33D52  ; XREF OUT: 0xFFF33D52:loc_FFF33D52
  FFF33D22  EF61              mov.l   r6, r1
  FFF33D24  714201            add     #1, r4, r2
  FFF33D27  754310            mov.l   #10h, r3
  FFF33D2A  7F8F              smovf
  FFF33D2C  2E26              bra.b   loc_FFF33D52  ; XREF OUT: 0xFFF33D52:loc_FFF33D52
loc_FFF33D2E:
  ; XREF IN: 0xFFF33D07(Code_Near_Jump)
  FFF33D2E  054D81FF          bsr.a   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF33D32  6111              cmp     #1, r1
  FFF33D34  2111              bne.b   loc_FFF33D45  ; XREF OUT: 0xFFF33D45:loc_FFF33D45
  FFF33D36  EF61              mov.l   r6, r1
  FFF33D38  FB22B7EBF9FF      mov.l   #unk_FFF9EBB7, r2  ; XREF OUT: 0xFFF9EBB7:unk_FFF9EBB7
  FFF33D3E  754313            mov.l   #13h, r3
  FFF33D41  7F8F              smovf
  FFF33D43  2E0F              bra.b   loc_FFF33D52  ; XREF OUT: 0xFFF33D52:loc_FFF33D52
loc_FFF33D45:
  ; XREF IN: 0xFFF33D34(Code_Near_Jump)
  FFF33D45  EF61              mov.l   r6, r1
  FFF33D47  FB22CBEBF9FF      mov.l   #aDvAutoReplyVoi, r2; "DV Auto Reply Voice"  ; XREF OUT: 0xFFF9EBCB:aDvAutoReplyVoi
  FFF33D4D  754313            mov.l   #13h, r3
  FFF33D50  7F8F              smovf
loc_FFF33D52:
  ; XREF IN: 0xFFF33D20(Code_Near_Jump), 0xFFF33D2C(Code_Near_Jump), 0xFFF33D43(Code_Near_Jump)
  FFF33D52  05418103          bsr.a   sub_FFF6BE93  ; XREF OUT: 0xFFF6BE93:sub_FFF6BE93
  FFF33D56  6101              cmp     #0, r1
  FFF33D58  15                beq.s   loc_FFF33D5D  ; XREF OUT: 0xFFF33D5D:loc_FFF33D5D
  FFF33D59  6111              cmp     #1, r1
  FFF33D5B  17                beq.s   loc_FFF33D62  ; XREF OUT: 0xFFF33D62:loc_FFF33D62
  FFF33D5C  09                bra.s   loc_FFF33D65  ; XREF OUT: 0xFFF33D65:loc_FFF33D65
loc_FFF33D5D:
  ; XREF IN: 0xFFF33D58(Code_Near_Jump)
  FFF33D5D  6606              mov.l   #0, r6
  FFF33D5F  EF69              mov.l   r6, r9
  FFF33D61  08                bra.s   loc_FFF33D69  ; XREF OUT: 0xFFF33D69:loc_FFF33D69
loc_FFF33D62:
  ; XREF IN: 0xFFF33D5B(Code_Near_Jump)
  FFF33D62  6616              mov.l   #1, r6
  FFF33D64  0B                bra.s   loc_FFF33D67  ; XREF OUT: 0xFFF33D67:loc_FFF33D67
loc_FFF33D65:
  ; XREF IN: 0xFFF33D5C(Code_Near_Jump)
  FFF33D65  6606              mov.l   #0, r6
loc_FFF33D67:
  ; XREF IN: 0xFFF33D64(Code_Near_Jump)
  FFF33D67  6619              mov.l   #1, r9
loc_FFF33D69:
  ; XREF IN: 0xFFF33D61(Code_Near_Jump)
  FFF33D69  5CD5              movu.w  [r13], r5
  FFF33D6B  6607              mov.l   #0, r7
  FFF33D6D  75553C            cmp     #3Ch, r5 ; '<'
  FFF33D70  1E                bne.s   loc_FFF33D76  ; XREF OUT: 0xFFF33D76:loc_FFF33D76
  FFF33D71  FB5A1027          mov.l   #2710h, r5
  FFF33D75  0E                bra.s   loc_FFF33D7B  ; XREF OUT: 0xFFF33D7B:loc_FFF33D7B
loc_FFF33D76:
  ; XREF IN: 0xFFF33D70(Code_Near_Jump)
  FFF33D76  FB5E905F01        mov.l   #byte_15F90, r5  ; XREF OUT: 0x00015F90:byte_15F90
loc_FFF33D7B:
  ; XREF IN: 0xFFF33D75(Code_Near_Jump)
  FFF33D7B  EF02              mov.l   sp, r2
  FFF33D7D  710104            add     #8+var_4, sp, r1
  FFF33D80  EF53              mov.l   r5, r3
  FFF33D82  EF58              mov.l   r5, r8
  FFF33D84  058D8103          bsr.a   sub_FFF6BF11  ; XREF OUT: 0xFFF6BF11:sub_FFF6BF11
  FFF33D88  05412203          bsr.a   sub_FFF65FC9  ; XREF OUT: 0xFFF65FC9:sub_FFF65FC9
  FFF33D8C  6111              cmp     #1, r1
  FFF33D8E  2113              bne.b   loc_FFF33DA1  ; XREF OUT: 0xFFF33DA1:loc_FFF33DA1
  FFF33D90  EF02              mov.l   sp, r2
  FFF33D92  710104            add     #8+var_4, sp, r1
  FFF33D95  EF83              mov.l   r8, r3
  FFF33D97  054E2203          bsr.a   sub_FFF65FE5  ; XREF OUT: 0xFFF65FE5:sub_FFF65FE5
  FFF33D9B  6637              mov.l   #3, r7
  FFF33D9D  6616              mov.l   #1, r6
  FFF33D9F  2E1F              bra.b   loc_FFF33DBE  ; XREF OUT: 0xFFF33DBE:loc_FFF33DBE
loc_FFF33DA1:
  ; XREF IN: 0xFFF33D8E(Code_Near_Jump)
  FFF33DA1  05098103          bsr.a   sub_FFF6BEAA  ; XREF OUT: 0xFFF6BEAA:sub_FFF6BEAA
  FFF33DA5  6111              cmp     #1, r1
  FFF33DA7  2117              bne.b   loc_FFF33DBE  ; XREF OUT: 0xFFF33DBE:loc_FFF33DBE
  FFF33DA9  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF33DAF  F457              btst    #7, [r5].b
  FFF33DB1  200D              beq.b   loc_FFF33DBE  ; XREF OUT: 0xFFF33DBE:loc_FFF33DBE
  FFF33DB3  EF02              mov.l   sp, r2
  FFF33DB5  710104            add     #8+var_4, sp, r1
  FFF33DB8  055F3A03          bsr.a   sub_FFF67817  ; XREF OUT: 0xFFF67817:sub_FFF67817
  FFF33DBC  6617              mov.l   #1, r7
loc_FFF33DBE:
  ; XREF IN: 0xFFF33D9F(Code_Near_Jump), 0xFFF33DA7(Code_Near_Jump), 0xFFF33DB1(Code_Near_Jump)
  FFF33DBE  C7A715            mov.b   r7, 15h[r10]
  FFF33DC1  6109              cmp     #0, r9
  FFF33DC3  2066              beq.b   loc_FFF33E29  ; XREF OUT: 0xFFF33E29:loc_FFF33E29
  FFF33DC5  6106              cmp     #0, r6
  FFF33DC7  2062              beq.b   loc_FFF33E29  ; XREF OUT: 0xFFF33E29:loc_FFF33E29
  FFF33DC9  EF02              mov.l   sp, r2
  FFF33DCB  710104            add     #8+var_4, sp, r1
  FFF33DCE  05638103          bsr.a   sub_FFF6BF31  ; XREF OUT: 0xFFF6BF31:sub_FFF6BF31
  FFF33DD2  A80B              mov.l   8+var_4[sp], r3
  FFF33DD4  EF02              mov.l   sp, r2
  FFF33DD6  FD749364          divu    #64h, r3 ; 'd'
  FFF33DDA  FD8135            shlr    #1, r3, r5
  FFF33DDD  068805            add     [sp].l, r5
  FFF33DE0  FC2735            divu    r3, r5
  FFF33DE3  C7A516            mov.b   r5, 16h[r10]
  FFF33DE6  710104            add     #8+var_4, sp, r1
  FFF33DE9  05488103          bsr.a   sub_FFF6BF31  ; XREF OUT: 0xFFF6BF31:sub_FFF6BF31
  FFF33DED  A80D              mov.l   8+var_4[sp], r5
  FFF33DEF  FD7895401F        divu    #1F40h, r5
  FFF33DF4  FD8152            shlr    #1, r5, r2
  FFF33DF7  EC05              mov.l   8+var_8[sp], r5
  FFF33DF9  A00A              mov.l   r2, 8+var_4[sp]
  FFF33DFB  FD7895401F        divu    #1F40h, r5
  FFF33E00  6815              shlr    #1, r5
  FFF33E02  E305              mov.l   r5, 8+var_8[sp]
  FFF33E04  6112              cmp     #1, r2
  FFF33E06  2206              bgeu.b  loc_FFF33E0C  ; XREF OUT: 0xFFF33E0C:loc_FFF33E0C
  FFF33E08  6612              mov.l   #1, r2
  FFF33E0A  A00A              mov.l   r2, 8+var_4[sp]
loc_FFF33E0C:
  ; XREF IN: 0xFFF33E06(Code_Near_Jump)
  FFF33E0C  EFB1              mov.l   r11, r1
  FFF33E0E  6653              mov.l   #5, r3
  FFF33E10  395DF0            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF33E13  6117              cmp     #1, r7
  FFF33E15  15                beq.s   loc_FFF33E1A  ; XREF OUT: 0xFFF33E1A:loc_FFF33E1A
  FFF33E16  6137              cmp     #3, r7
  FFF33E18  2121              bne.b   loc_FFF33E39  ; XREF OUT: 0xFFF33E39:loc_FFF33E39
loc_FFF33E1A:
  ; XREF IN: 0xFFF33E15(Code_Near_Jump)
  FFF33E1A  EC02              mov.l   8+var_8[sp], r2
  FFF33E1C  EFC1              mov.l   r12, r1
  FFF33E1E  6653              mov.l   #5, r3
  FFF33E20  394DF0            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF33E23  F9A41701          mov.b   #1, 17h[r10]
  FFF33E27  2E16              bra.b   loc_FFF33E3D  ; XREF OUT: 0xFFF33E3D:loc_FFF33E3D
loc_FFF33E29:
  ; XREF IN: 0xFFF33DC3(Code_Near_Jump), 0xFFF33DC7(Code_Near_Jump)
  FFF33E29  6109              cmp     #0, r9
  FFF33E2B  200E              beq.b   loc_FFF33E39  ; XREF OUT: 0xFFF33E39:loc_FFF33E39
  FFF33E2D  EFB1              mov.l   r11, r1
  FFF33E2F  FB2202EAF9FF      mov.l   #asc_FFF9EA02, r2; "-:-- "  ; XREF OUT: 0xFFF9EA02:asc_FFF9EA02
  FFF33E35  6653              mov.l   #5, r3
  FFF33E37  7F8F              smovf
loc_FFF33E39:
  ; XREF IN: 0xFFF33E18(Code_Near_Jump), 0xFFF33E2B(Code_Near_Jump)
  FFF33E39  F9A41700          mov.b   #0, 17h[r10]
loc_FFF33E3D:
  ; XREF IN: 0xFFF33E27(Code_Near_Jump)
  FFF33E3D  6117              cmp     #1, r7
  FFF33E3F  1F                bne.s   loc_FFF33E46  ; XREF OUT: 0xFFF33E46:loc_FFF33E46
  FFF33E40  F9A51100          mov.w   #0, 22h[r10]
  FFF33E44  2E10              bra.b   loc_FFF33E54  ; XREF OUT: 0xFFF33E54:loc_FFF33E54
loc_FFF33E46:
  ; XREF IN: 0xFFF33E3F(Code_Near_Jump)
  FFF33E46  FB428FB10000      mov.l   #byte_B18F, r4  ; XREF OUT: 0x0000B18F:byte_B18F
  FFF33E4C  C54A0122          mov.b   1[r4], 22h[r10]
  FFF33E50  C54A0223          mov.b   2[r4], 23h[r10]
loc_FFF33E54:
  ; XREF IN: 0xFFF33E44(Code_Near_Jump)
  FFF33E54  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF33E5A  5845              movu.b  [r4], r5
  FFF33E5C  6105              cmp     #0, r5
  FFF33E5E  2027              beq.b   loc_FFF33E85  ; XREF OUT: 0xFFF33E85:loc_FFF33E85
  FFF33E60  F9A42401          mov.b   #1, 24h[r10]
  FFF33E64  6040              sub     #4, sp
  FFF33E66  59D338            movu.b  38h[r13], r3
  FFF33E69  F804FF            mov.b   #-1, 0Ch+var_C[sp]
  FFF33E6C  71A125            add     #25h, r10, r1 ; '%'
  FFF33E6F  6604              mov.l   #0, r4
  FFF33E71  754240            mov.l   #40h, r2 ; '@'
  FFF33E74  05452DFF          bsr.a   sub_FFF26BB9  ; XREF OUT: 0xFFF26BB9:sub_FFF26BB9
  FFF33E78  6240              add     #4, sp
  FFF33E7A  59D238            movu.b  38h[r13], r2
  FFF33E7D  71A126            add     #26h, r10, r1 ; '&'
  FFF33E80  05522DFF          bsr.a   sub_FFF26BD2  ; XREF OUT: 0xFFF26BD2:sub_FFF26BD2
  FFF33E84  0D                bra.s   loc_FFF33E89  ; XREF OUT: 0xFFF33E89:loc_FFF33E89
loc_FFF33E85:
  ; XREF IN: 0xFFF33E5E(Code_Near_Jump)
  FFF33E85  F9A42400          mov.b   #0, 24h[r10]
loc_FFF33E89:
  ; XREF IN: 0xFFF33E84(Code_Near_Jump)
  FFF33E89  71A22A            add     #2Ah, r10, r2 ; '*'
  FFF33E8C  6601              mov.l   #0, r1
  FFF33E8E  059111FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF33E92  3F6D0A            rtsd    #28h, r6-r13
