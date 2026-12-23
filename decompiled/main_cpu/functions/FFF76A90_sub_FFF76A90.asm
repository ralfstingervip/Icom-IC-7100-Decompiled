; ============================================================================
; Function: sub_FFF76A90
; Address:  0xFFF76A90 - 0xFFF76D24 (size=660 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE7D (sub_FFF1B9B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF76A6C (sub_FFF76A6C) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
;   -> 0xFFF7A512 (sub_FFF7A512) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F850: 'FS_TK'
;   0xFFF9F856: 'FS_CTL'
; ============================================================================

sub_FFF76A90:
  ; XREF IN: 0xFFF1BE7D(Code_Near_Call)
  FFF76A90  6E6D              pushm   r6-r13
  FFF76A92  60C0              sub     #0Ch, sp
  FFF76A94  FB42D42B0000      mov.l   #byte_2BD4, r4  ; XREF OUT: 0x00002BD4:byte_2BD4
  FFF76A9A  F84600            mov.l   #0, [r4]
  FFF76A9D  FB42002C0000      mov.l   #byte_2C00, r4  ; XREF OUT: 0x00002C00:byte_2C00
  FFF76AA3  F84AB207          mov.l   #7B2h, [r4]
  FFF76AA7  FB42042C0000      mov.l   #byte_2C04, r4  ; XREF OUT: 0x00002C04:byte_2C04
  FFF76AAD  F846FF            mov.l   #-1, [r4]
  FFF76AB0  FB42082C0000      mov.l   #byte_2C08, r4  ; XREF OUT: 0x00002C08:byte_2C08
  FFF76AB6  F84A907E          mov.l   #7E90h, [r4]
  FFF76ABA  6605              mov.l   #0, r5
  FFF76ABC  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF76AC2  FB62EC2B0000      mov.l   #byte_2BEC, r6  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76AC8  FB32F02B0000      mov.l   #byte_2BF0, r3  ; XREF OUT: 0x00002BF0:byte_2BF0
  FFF76ACE  E345              mov.l   r5, [r4]
  FFF76AD0  E365              mov.l   r5, [r6]
  FFF76AD2  E335              mov.l   r5, [r3]
  FFF76AD4  715600            add     #0, r5, r6
  FFF76AD7  2022              beq.b   loc_FFF76AF9  ; XREF OUT: 0xFFF76AF9:loc_FFF76AF9
  FFF76AD9  A8E9              mov.l   0Ch[r6], r1
  FFF76ADB  6101              cmp     #0, r1
  FFF76ADD  14                beq.s   loc_FFF76AE1  ; XREF OUT: 0xFFF76AE1:loc_FFF76AE1
  FFF76ADE  398EFF            bsr.w   sub_FFF76A6C  ; XREF OUT: 0xFFF76A6C:sub_FFF76A6C
loc_FFF76AE1:
  ; XREF IN: 0xFFF76ADD(Code_Near_Jump)
  FFF76AE1  ACE1              mov.l   48h[r6], r1
  FFF76AE3  FB82EC2B0000      mov.l   #byte_2BEC, r8  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76AE9  05AE3D00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF76AED  3EE200            mov.l   #0, 48h[r6]
  FFF76AF0  EF61              mov.l   r6, r1
  FFF76AF2  05A53D00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF76AF6  F88600            mov.l   #0, [r8]
loc_FFF76AF9:
  ; XREF IN: 0xFFF76AD7(Code_Near_Jump)
  FFF76AF9  FBA2F87EF8FF      mov.l   #unk_FFF87EF8, r10  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF76AFF  EDA704            mov.l   10h[r10], r7
  FFF76B02  7174FF            add     #-1, r7, r4
  FFF76B05  FC3347            tst     r4, r7
  FFF76B08  3B1502            bne.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B0B  EDA406            mov.l   18h[r10], r4
  FFF76B0E  7143FF            add     #-1, r4, r3
  FFF76B11  FC3334            tst     r3, r4
  FFF76B14  3B0902            bne.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B17  DCA6              mov.w   [r10], r6
  FFF76B19  6106              cmp     #0, r6
  FFF76B1B  2A05              bgt.b   loc_FFF76B20  ; XREF OUT: 0xFFF76B20:loc_FFF76B20
  FFF76B1D  380002            bra.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
loc_FFF76B20:
  ; XREF IN: 0xFFF76B1B(Code_Near_Jump)
  FFF76B20  DDAF01            mov.w   2[r10], r15
  FFF76B23  610F              cmp     #0, r15
  FFF76B25  2A05              bgt.b   loc_FFF76B2A  ; XREF OUT: 0xFFF76B2A:loc_FFF76B2A
  FFF76B27  38F601            bra.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
loc_FFF76B2A:
  ; XREF IN: 0xFFF76B25(Code_Near_Jump)
  FFF76B2A  59A504            movu.b  4[r10], r5
  FFF76B2D  6105              cmp     #0, r5
  FFF76B2F  3AEE01            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B32  59A505            movu.b  5[r10], r5
  FFF76B35  6105              cmp     #0, r5
  FFF76B37  3AE601            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B3A  EDA302            mov.l   8[r10], r3
  FFF76B3D  6103              cmp     #0, r3
  FFF76B3F  3ADE01            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B42  EDA203            mov.l   0Ch[r10], r2
  FFF76B45  6102              cmp     #0, r2
  FFF76B47  3AD601            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B4A  EDA105            mov.l   14h[r10], r1
  FFF76B4D  6101              cmp     #0, r1
  FFF76B4F  3ACE01            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B52  EDA507            mov.l   1Ch[r10], r5
  FFF76B55  6105              cmp     #0, r5
  FFF76B57  3AC601            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B5A  6107              cmp     #0, r7
  FFF76B5C  3AC101            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B5F  6104              cmp     #0, r4
  FFF76B61  3ABC01            beq.w   loc_FFF76D1D  ; XREF OUT: 0xFFF76D1D:loc_FFF76D1D
  FFF76B64  EFFC              mov.l   r15, r12
  FFF76B66  6C76              shll    #7, r6
  FFF76B68  751C1C            mul     #1Ch, r12
  FFF76B6B  FF2832            add     r3, r2, r8
  FFF76B6E  751830            mul     #30h, r8 ; '0'
  FFF76B71  FDC45D            shll    #4, r5, r13
  FFF76B74  FF256C            add     r6, r12, r5
  FFF76B77  EF19              mov.l   r1, r9
  FFF76B79  4B85              add     r8, r5
  FFF76B7B  751950            mul     #50h, r9 ; 'P'
  FFF76B7E  4BD5              add     r13, r5
  FFF76B80  FDC27F            shll    #2, r7, r15
  FFF76B83  4B95              add     r9, r5
  FFF76B85  4BF5              add     r15, r5
  FFF76B87  6C24              shll    #2, r4
  FFF76B89  E308              mov.l   r8, 0Ch+var_C[sp]
  FFF76B8B  4B45              add     r4, r5
  FFF76B8D  FB72583E0007      mov.l   #7003E58h, r7
  FFF76B93  FB82EC2B0000      mov.l   #byte_2BEC, r8  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76B99  E70901            mov.l   r9, 0Ch+var_8[sp]
  FFF76B9C  E70F02            mov.l   r15, 0Ch+var_4[sp]
  FFF76B9F  71554C            add     #4Ch, r5, r5 ; 'L'
  FFF76BA2  FBB2DC480007      mov.l   #70048DCh, r11
  FFF76BA8  E387              mov.l   r7, [r8]
  FFF76BAA  6107              cmp     #0, r7
  FFF76BAC  3A4F01            beq.w   loc_FFF76CFB  ; XREF OUT: 0xFFF76CFB:loc_FFF76CFB
  FFF76BAF  610B              cmp     #0, r11
  FFF76BB1  3A5301            beq.w   loc_FFF76D04  ; XREF OUT: 0xFFF76D04:loc_FFF76D04
  FFF76BB4  EF71              mov.l   r7, r1
  FFF76BB6  EF53              mov.l   r5, r3
  FFF76BB8  6602              mov.l   #0, r2
  FFF76BBA  7F88              sstr.b
  FFF76BBC  71774C            add     #4Ch, r7, r7 ; 'L'
  FFF76BBF  EC89              mov.l   [r8], r9
  FFF76BC1  EF73              mov.l   r7, r3
  FFF76BC3  E79B12            mov.l   r11, 48h[r9]
  FFF76BC6  E79702            mov.l   r7, 8[r9]
  FFF76BC9  6605              mov.l   #0, r5
  FFF76BCB  2E0C              bra.b   loc_FFF76BD7  ; XREF OUT: 0xFFF76BD7:loc_FFF76BD7
loc_FFF76BCD:
  ; XREF IN: 0xFFF76BDA(Code_Near_Jump)
  FFF76BCD  72348000          add     #80h, r3, r4
  FFF76BD1  A1BC              mov.l   r4, 1Ch[r3]
  FFF76BD3  EF43              mov.l   r4, r3
  FFF76BD5  6215              add     #1, r5
loc_FFF76BD7:
  ; XREF IN: 0xFFF76BCB(Code_Near_Jump)
  FFF76BD7  0644A5            cmp     [r10].w, r5
  FFF76BDA  29F3              blt.b   loc_FFF76BCD  ; XREF OUT: 0xFFF76BCD:loc_FFF76BCD
  FFF76BDC  4B67              add     r6, r7
  FFF76BDE  71359C            add     #-64h, r3, r5
  FFF76BE1  F85600            mov.l   #0, [r5]
  FFF76BE4  E7970C            mov.l   r7, 30h[r9]
  FFF76BE7  EF74              mov.l   r7, r4
  FFF76BE9  6606              mov.l   #0, r6
  FFF76BEB  2E25              bra.b   loc_FFF76C10  ; XREF OUT: 0xFFF76C10:loc_FFF76C10
loc_FFF76BED:
  ; XREF IN: 0xFFF76C14(Code_Near_Jump)
  FFF76BED  71481C            add     #1Ch, r4, r8
  FFF76BF0  F846FF            mov.l   #-1, [r4]
  FFF76BF3  E74805            mov.l   r8, 14h[r4]
  FFF76BF6  FB2250F8F9FF      mov.l   #aFsTk_0, r2; "FS_TK"  ; XREF OUT: 0xFFF9F850:aFsTk_0
  FFF76BFC  714104            add     #4, r4, r1
  FFF76BFF  6604              mov.l   #0, r4
  FFF76C01  EF63              mov.l   r6, r3
  FFF76C03  050F3900          bsr.a   sub_FFF7A512  ; XREF OUT: 0xFFF7A512:sub_FFF7A512
  FFF76C07  6101              cmp     #0, r1
  FFF76C09  3BF200            bne.w   loc_FFF76CFB  ; XREF OUT: 0xFFF76CFB:loc_FFF76CFB
  FFF76C0C  6216              add     #1, r6
  FFF76C0E  EF84              mov.l   r8, r4
loc_FFF76C10:
  ; XREF IN: 0xFFF76BEB(Code_Near_Jump)
  FFF76C10  0645A601          cmp     2[r10].w, r6
  FFF76C14  29D9              blt.b   loc_FFF76BED  ; XREF OUT: 0xFFF76BED:loc_FFF76BED
  FFF76C16  6084              sub     #8, r4
  FFF76C18  4BC7              add     r12, r7
  FFF76C1A  F84600            mov.l   #0, [r4]
  FFF76C1D  EF74              mov.l   r7, r4
  FFF76C1F  EFB2              mov.l   r11, r2
  FFF76C21  6603              mov.l   #0, r3
  FFF76C23  2E28              bra.b   loc_FFF76C4B  ; XREF OUT: 0xFFF76C4B:loc_FFF76C4B
loc_FFF76C25:
  ; XREF IN: 0xFFF76C4F(Code_Near_Jump)
  FFF76C25  F846FF            mov.l   #-1, [r4]
  FFF76C28  3D4401            mov.w   #1, 8[r4]
  FFF76C2B  A1C2              mov.l   r2, 18h[r4]
  FFF76C2D  0689A208          add     20h[r10].l, r2
  FFF76C31  3E4700            mov.l   #0, 1Ch[r4]
  FFF76C34  E5940A08          mov.l   28h[r9], 20h[r4]
  FFF76C38  E7940A            mov.l   r4, 28h[r9]
  FFF76C3B  AA45              mov.l   20h[r4], r5
  FFF76C3D  6105              cmp     #0, r5
  FFF76C3F  14                beq.s   loc_FFF76C43  ; XREF OUT: 0xFFF76C43:loc_FFF76C43
  FFF76C40  A1DC              mov.l   r4, 1Ch[r5]
  FFF76C42  0C                bra.s   loc_FFF76C46  ; XREF OUT: 0xFFF76C46:loc_FFF76C46
loc_FFF76C43:
  ; XREF IN: 0xFFF76C3F(Code_Near_Jump)
  FFF76C43  E79409            mov.l   r4, 24h[r9]
loc_FFF76C46:
  ; XREF IN: 0xFFF76C42(Code_Near_Jump)
  FFF76C46  6213              add     #1, r3
  FFF76C48  714430            add     #30h, r4, r4 ; '0'
loc_FFF76C4B:
  ; XREF IN: 0xFFF76C23(Code_Near_Jump)
  FFF76C4B  0685A302          cmp     8[r10].l, r3
  FFF76C4F  23D6              bltu.b  loc_FFF76C25  ; XREF OUT: 0xFFF76C25:loc_FFF76C25
  FFF76C51  6603              mov.l   #0, r3
  FFF76C53  2E28              bra.b   loc_FFF76C7B  ; XREF OUT: 0xFFF76C7B:loc_FFF76C7B
loc_FFF76C55:
  ; XREF IN: 0xFFF76C7F(Code_Near_Jump)
  FFF76C55  F846FF            mov.l   #-1, [r4]
  FFF76C58  3D4402            mov.w   #2, 8[r4]
  FFF76C5B  A1C2              mov.l   r2, 18h[r4]
  FFF76C5D  0689A209          add     24h[r10].l, r2
  FFF76C61  3E4700            mov.l   #0, 1Ch[r4]
  FFF76C64  E5940808          mov.l   20h[r9], 20h[r4]
  FFF76C68  E79408            mov.l   r4, 20h[r9]
  FFF76C6B  AA45              mov.l   20h[r4], r5
  FFF76C6D  6105              cmp     #0, r5
  FFF76C6F  14                beq.s   loc_FFF76C73  ; XREF OUT: 0xFFF76C73:loc_FFF76C73
  FFF76C70  A1DC              mov.l   r4, 1Ch[r5]
  FFF76C72  0C                bra.s   loc_FFF76C76  ; XREF OUT: 0xFFF76C76:loc_FFF76C76
loc_FFF76C73:
  ; XREF IN: 0xFFF76C6F(Code_Near_Jump)
  FFF76C73  E79407            mov.l   r4, 1Ch[r9]
loc_FFF76C76:
  ; XREF IN: 0xFFF76C72(Code_Near_Jump)
  FFF76C76  6213              add     #1, r3
  FFF76C78  714430            add     #30h, r4, r4 ; '0'
loc_FFF76C7B:
  ; XREF IN: 0xFFF76C53(Code_Near_Jump)
  FFF76C7B  0685A303          cmp     0Ch[r10].l, r3
  FFF76C7F  23D6              bltu.b  loc_FFF76C55  ; XREF OUT: 0xFFF76C55:loc_FFF76C55
  FFF76C81  068807            add     [sp].l, r7
  FFF76C84  E7970D            mov.l   r7, 34h[r9]
  FFF76C87  E7970E            mov.l   r7, 38h[r9]
  FFF76C8A  EF73              mov.l   r7, r3
  FFF76C8C  6604              mov.l   #0, r4
  FFF76C8E  2E10              bra.b   loc_FFF76C9E  ; XREF OUT: 0xFFF76C9E:loc_FFF76C9E
loc_FFF76C90:
  ; XREF IN: 0xFFF76CA2(Code_Near_Jump)
  FFF76C90  713510            add     #10h, r3, r5
  FFF76C93  D334              mov.w   r4, [r3]
  FFF76C95  3E3300            mov.l   #0, 0Ch[r3]
  FFF76C98  A03D              mov.l   r5, 4[r3]
  FFF76C9A  EF53              mov.l   r5, r3
  FFF76C9C  6214              add     #1, r4
loc_FFF76C9E:
  ; XREF IN: 0xFFF76C8E(Code_Near_Jump)
  FFF76C9E  0685A407          cmp     1Ch[r10].l, r4
  FFF76CA2  23EE              bltu.b  loc_FFF76C90  ; XREF OUT: 0xFFF76C90:loc_FFF76C90
  FFF76CA4  60C3              sub     #0Ch, r3
  FFF76CA6  4BD7              add     r13, r7
  FFF76CA8  F83600            mov.l   #0, [r3]
  FFF76CAB  EF74              mov.l   r7, r4
  FFF76CAD  6606              mov.l   #0, r6
  FFF76CAF  2E20              bra.b   loc_FFF76CCF  ; XREF OUT: 0xFFF76CCF:loc_FFF76CCF
loc_FFF76CB1:
  ; XREF IN: 0xFFF76CD3(Code_Near_Jump)
  FFF76CB1  F94603FF          mov.l   #-1, 0Ch[r4]
  FFF76CB5  3E4F00            mov.l   #0, 3Ch[r4]
  FFF76CB8  E5940610          mov.l   18h[r9], 40h[r4]
  FFF76CBC  E79406            mov.l   r4, 18h[r9]
  FFF76CBF  AC45              mov.l   40h[r4], r5
  FFF76CC1  6105              cmp     #0, r5
  FFF76CC3  14                beq.s   loc_FFF76CC7  ; XREF OUT: 0xFFF76CC7:loc_FFF76CC7
  FFF76CC4  A3DC              mov.l   r4, 3Ch[r5]
  FFF76CC6  0C                bra.s   loc_FFF76CCA  ; XREF OUT: 0xFFF76CCA:loc_FFF76CCA
loc_FFF76CC7:
  ; XREF IN: 0xFFF76CC3(Code_Near_Jump)
  FFF76CC7  E79405            mov.l   r4, 14h[r9]
loc_FFF76CCA:
  ; XREF IN: 0xFFF76CC6(Code_Near_Jump)
  FFF76CCA  6216              add     #1, r6
  FFF76CCC  714450            add     #50h, r4, r4 ; 'P'
loc_FFF76CCF:
  ; XREF IN: 0xFFF76CAF(Code_Near_Jump)
  FFF76CCF  0685A605          cmp     14h[r10].l, r6
  FFF76CD3  23DE              bltu.b  loc_FFF76CB1  ; XREF OUT: 0xFFF76CB1:loc_FFF76CB1
  FFF76CD5  06890701          add     0Ch+var_8[sp].l, r7
  FFF76CD9  E7970F            mov.l   r7, 3Ch[r9]
  FFF76CDC  06890702          add     0Ch+var_4[sp].l, r7
  FFF76CE0  E79710            mov.l   r7, 40h[r9]
  FFF76CE3  FB2256F8F9FF      mov.l   #aFsCtl, r2; "FS_CTL"  ; XREF OUT: 0xFFF9F856:aFsCtl
  FFF76CE9  EF91              mov.l   r9, r1
  FFF76CEB  6614              mov.l   #1, r4
  FFF76CED  6603              mov.l   #0, r3
  FFF76CEF  05233800          bsr.a   sub_FFF7A512  ; XREF OUT: 0xFFF7A512:sub_FFF7A512
  FFF76CF3  6101              cmp     #0, r1
  FFF76CF5  1E                bne.s   loc_FFF76CFB  ; XREF OUT: 0xFFF76CFB:loc_FFF76CFB
  FFF76CF6  6601              mov.l   #0, r1
  FFF76CF8  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF76CFB:
  ; XREF IN: 0xFFF76BAC(Code_Near_Jump), 0xFFF76C09(Code_Near_Jump), 0xFFF76CF5(Code_Near_Jump)
  FFF76CFB  610B              cmp     #0, r11
  FFF76CFD  17                beq.s   loc_FFF76D04  ; XREF OUT: 0xFFF76D04:loc_FFF76D04
  FFF76CFE  EFB1              mov.l   r11, r1
  FFF76D00  05973B00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
loc_FFF76D04:
  ; XREF IN: 0xFFF76BB1(Code_Near_Jump), 0xFFF76CFD(Code_Near_Jump)
  FFF76D04  FB82EC2B0000      mov.l   #byte_2BEC, r8  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76D0A  EC81              mov.l   [r8], r1
  FFF76D0C  6101              cmp     #0, r1
  FFF76D0E  10                beq.s   loc_FFF76D16  ; XREF OUT: 0xFFF76D16:loc_FFF76D16
  FFF76D0F  05883B00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
  FFF76D13  F88600            mov.l   #0, [r8]
loc_FFF76D16:
  ; XREF IN: 0xFFF76D0E(Code_Near_Jump)
  FFF76D16  FB1AFCB9          mov.l   #-4604h, r1
  FFF76D1A  3F6D0B            rtsd    #2Ch, r6-r13 ; ','
loc_FFF76D1D:
  ; XREF IN: 0xFFF76B08(Code_Near_Jump), 0xFFF76B14(Code_Near_Jump), 0xFFF76B1D(Code_Near_Jump), 0xFFF76B27(Code_Near_Jump), 0xFFF76B2F(Code_Near_Jump), 0xFFF76B37(Code_Near_Jump), 0xFFF76B3F(Code_Near_Jump), 0xFFF76B47(Code_Near_Jump), ... (+4)
  FFF76D1D  FB1AEAB9          mov.l   #-4616h, r1
  FFF76D21  3F6D0B            rtsd    #2Ch, r6-r13
