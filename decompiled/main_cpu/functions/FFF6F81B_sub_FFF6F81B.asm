; ============================================================================
; Function: sub_FFF6F81B
; Address:  0xFFF6F81B - 0xFFF6F9FF (size=484 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F5F6 (sub_FFF6F593) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF5E522 (sub_FFF5E522) [Code_Near_Call]
;   -> 0xFFF6DDEA (sub_FFF6DDEA) [Code_Near_Call]
;   -> 0xFFF64ED7 (sub_FFF64ED7) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF6DD47 (sub_FFF6DD47) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF651DE (sub_FFF651DE) [Code_Near_Call]
;   -> 0xFFF6DE3F (sub_FFF6DE3F) [Code_Near_Call]
;   -> 0xFFF6DE63 (sub_FFF6DE63) [Code_Near_Call]
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6C9E2 (sub_FFF6C9E2) [Code_Near_Call]
;   -> 0xFFF6CA56 (sub_FFF6CA56) [Code_Near_Call]
;   -> 0xFFF6522B (sub_FFF6522B) [Code_Near_Call]
;   -> 0xFFF6FD12 (sub_FFF6FD12) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F620: 'C:\\IC-7100\\Decode\\Rtty'
;   0xFFF9D184: '.txt'
; ============================================================================

sub_FFF6F81B:
  ; XREF IN: 0xFFF6F5F6(Code_Near_Call)
  FFF6F81B  6E6D              pushm   r6-r13
  FFF6F81D  7100EC            add     #-14h, sp, sp
  FFF6F820  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6F826  5A455701          movu.b  157h[r4], r5
  FFF6F82A  FB72907DF8FF      mov.l   #unk_FFF87D90, r7  ; XREF OUT: 0xFFF87D90:unk_FFF87D90
  FFF6F830  75151C            mul     #1Ch, r5
  FFF6F833  4B57              add     r5, r7
  FFF6F835  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF6F83B  6609              mov.l   #0, r9
  FFF6F83D  FBD298270100      mov.l   #byte_12798, r13  ; XREF OUT: 0x00012798:byte_12798
  FFF6F843  B15A              movu.b  5[r5], r2
  FFF6F845  E70901            mov.l   r9, 14h+var_10[sp]
  FFF6F848  C3D9              mov.b   r9, [r13]
  FFF6F84A  EF01              mov.l   sp, r1
  FFF6F84C  EF93              mov.l   r9, r3
  FFF6F84E  05D4ECFE          bsr.a   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF6F852  711600            add     #0, r1, r6
  FFF6F855  3B9701            bne.w   loc_FFF6F9EC  ; XREF OUT: 0xFFF6F9EC:loc_FFF6F9EC
  FFF6F858  F8D401            mov.b   #1, [r13]
  FFF6F85B  710104            add     #14h+var_10, sp, r1
  FFF6F85E  058CE5FF          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6F862  A80D              mov.l   14h+var_10[sp], r5
  FFF6F864  EF16              mov.l   r1, r6
  FFF6F866  6115              cmp     #1, r5
  FFF6F868  2208              bgeu.b  loc_FFF6F870  ; XREF OUT: 0xFFF6F870:loc_FFF6F870
  FFF6F86A  FB66F9            mov.l   #-7, r6
  FFF6F86D  388301            bra.w   loc_FFF6F9F0  ; XREF OUT: 0xFFF6F9F0:loc_FFF6F9F0
loc_FFF6F870:
  ; XREF IN: 0xFFF6F868(Code_Near_Jump)
  FFF6F870  6106              cmp     #0, r6
  FFF6F872  3B7A01            bne.w   loc_FFF6F9EC  ; XREF OUT: 0xFFF6F9EC:loc_FFF6F9EC
  FFF6F875  FBA2692A0000      mov.l   #byte_2A69, r10  ; XREF OUT: 0x00002A69:byte_2A69
  FFF6F87B  EFA1              mov.l   r10, r1
  FFF6F87D  FB2220F6F9FF      mov.l   #aCIc7100DecodeR_2, r2; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F620:aCIc7100DecodeR_2
  FFF6F883  754316            mov.l   #16h, r3
  FFF6F886  7F8F              smovf
  FFF6F888  FBB2E0880000      mov.l   #byte_88E0, r11  ; XREF OUT: 0x000088E0:byte_88E0
  FFF6F88E  EFB2              mov.l   r11, r2
  FFF6F890  71A116            add     #16h, r10, r1
  FFF6F893  054456FF          bsr.a   sub_FFF64ED7  ; XREF OUT: 0xFFF64ED7:sub_FFF64ED7
  FFF6F897  EFA1              mov.l   r10, r1
  FFF6F899  6602              mov.l   #0, r2
  FFF6F89B  FB36FF            mov.l   #-1, r3
  FFF6F89E  7F80              suntil.b
  FFF6F8A0  FB520AC40000      mov.l   #byte_C40A, r5  ; XREF OUT: 0x0000C40A:byte_C40A
  FFF6F8A6  5855              movu.b  [r5], r5
  FFF6F8A8  FB2284D1F9FF      mov.l   #aTxt, r2; ".txt"  ; XREF OUT: 0xFFF9D184:aTxt
  FFF6F8AE  6355              mul     #5, r5
  FFF6F8B0  4B52              add     r5, r2
  FFF6F8B2  6011              sub     #1, r1
  FFF6F8B4  7F87              smovu
  FFF6F8B6  3C0800            mov.b   #0, 14h+var_C[sp]
  FFF6F8B9  EFB1              mov.l   r11, r1
  FFF6F8BB  05DBB100          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6F8BF  EF14              mov.l   r1, r4
  FFF6F8C1  6040              sub     #4, sp
  FFF6F8C3  A87B              mov.l   4[r7], r3
  FFF6F8C5  EC72              mov.l   [r7], r2
  FFF6F8C7  F80408            mov.b   #8, 18h+var_18[sp]
  FFF6F8CA  71010C            add     #18h+var_C, sp, r1
  FFF6F8CD  057AE4FF          bsr.a   sub_FFF6DD47  ; XREF OUT: 0xFFF6DD47:sub_FFF6DD47
  FFF6F8D1  6240              add     #4, sp
  FFF6F8D3  EF18              mov.l   r1, r8
  FFF6F8D5  6111              cmp     #1, r1
  FFF6F8D7  2114              bne.b   loc_FFF6F8EB  ; XREF OUT: 0xFFF6F8EB:loc_FFF6F8EB
  FFF6F8D9  B203              movu.b  14h+var_C[sp], r3
  FFF6F8DB  A87C              mov.l   4[r7], r4
  FFF6F8DD  6C33              shll    #3, r3
  FFF6F8DF  4B34              add     r3, r4
  FFF6F8E1  FBF2AC2B0000      mov.l   #byte_2BAC, r15  ; XREF OUT: 0x00002BAC:byte_2BAC
  FFF6F8E7  E04F              mov.l   [r4], [r15]
  FFF6F8E9  2E57              bra.b   loc_FFF6F940  ; XREF OUT: 0xFFF6F940:loc_FFF6F940
loc_FFF6F8EB:
  ; XREF IN: 0xFFF6F8D7(Code_Near_Jump)
  FFF6F8EB  A9F5              mov.l   18h[r7], r5
  FFF6F8ED  EC54              mov.l   [r5], r4
  FFF6F8EF  6104              cmp     #0, r4
  FFF6F8F1  2805              bge.b   loc_FFF6F8F6  ; XREF OUT: 0xFFF6F8F6:loc_FFF6F8F6
  FFF6F8F3  38F700            bra.w   loc_FFF6F9EA  ; XREF OUT: 0xFFF6F9EA:loc_FFF6F9EA
loc_FFF6F8F6:
  ; XREF IN: 0xFFF6F8F1(Code_Near_Jump)
  FFF6F8F6  77043F420F        cmp     #0F423Fh, r4
  FFF6F8FB  2505              bleu.b  loc_FFF6F900  ; XREF OUT: 0xFFF6F900:loc_FFF6F900
  FFF6F8FD  38ED00            bra.w   loc_FFF6F9EA  ; XREF OUT: 0xFFF6F9EA:loc_FFF6F9EA
loc_FFF6F900:
  ; XREF IN: 0xFFF6F8FB(Code_Near_Jump)
  FFF6F900  FBC2742B0000      mov.l   #byte_2B74, r12  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6F906  EFC1              mov.l   r12, r1
  FFF6F908  05F2D4FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6F90C  A9F5              mov.l   18h[r7], r5
  FFF6F90E  FB12302B0000      mov.l   #byte_2B30, r1  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6F914  E45C01            mov.l   [r5], 4[r12]
  FFF6F917  6602              mov.l   #0, r2
  FFF6F919  05C558FF          bsr.a   sub_FFF651DE  ; XREF OUT: 0xFFF651DE:sub_FFF651DE
  FFF6F91D  E7C102            mov.l   r1, 8[r12]
  FFF6F920  EFC2              mov.l   r12, r2
  FFF6F922  EFA1              mov.l   r10, r1
  FFF6F924  051BE5FF          bsr.a   sub_FFF6DE3F  ; XREF OUT: 0xFFF6DE3F:sub_FFF6DE3F
  FFF6F928  FBF2AC2B0000      mov.l   #byte_2BAC, r15  ; XREF OUT: 0x00002BAC:byte_2BAC
  FFF6F92E  EF16              mov.l   r1, r6
  FFF6F930  F8F600            mov.l   #0, [r15]
  FFF6F933  7501FA            cmp     #-6, r1
  FFF6F936  1D                bne.s   loc_FFF6F93B  ; XREF OUT: 0xFFF6F93B:loc_FFF6F93B
  FFF6F937  E1CF04            mov.l   10h[r12], [r15]
  FFF6F93A  0A                bra.s   loc_FFF6F944  ; XREF OUT: 0xFFF6F944:loc_FFF6F944
loc_FFF6F93B:
  ; XREF IN: 0xFFF6F936(Code_Near_Jump)
  FFF6F93B  6106              cmp     #0, r6
  FFF6F93D  3BAF00            bne.w   loc_FFF6F9EC  ; XREF OUT: 0xFFF6F9EC:loc_FFF6F9EC
loc_FFF6F940:
  ; XREF IN: 0xFFF6F8E9(Code_Near_Jump)
  FFF6F940  6118              cmp     #1, r8
  FFF6F942  214F              bne.b   loc_FFF6F991  ; XREF OUT: 0xFFF6F991:loc_FFF6F991
loc_FFF6F944:
  ; XREF IN: 0xFFF6F93A(Code_Near_Jump)
  FFF6F944  FB229C2A0000      mov.l   #byte_2A9C, r2  ; XREF OUT: 0x00002A9C:byte_2A9C
  FFF6F94A  EFA1              mov.l   r10, r1
  FFF6F94C  0517E5FF          bsr.a   sub_FFF6DE63  ; XREF OUT: 0xFFF6DE63:sub_FFF6DE63
  FFF6F950  FB42682A0000      mov.l   #byte_2A68, r4  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F956  F04E              bclr    #6, [r4].b
  FFF6F958  AB4D              mov.l   34h[r4], r5
  FFF6F95A  EF16              mov.l   r1, r6
  FFF6F95C  F04D              bclr    #5, [r4].b
  FFF6F95E  76050002          cmp     #200h, r5
  FFF6F962  2305              bltu.b  loc_FFF6F967  ; XREF OUT: 0xFFF6F967:loc_FFF6F967
  FFF6F964  388200            bra.w   loc_FFF6F9E6  ; XREF OUT: 0xFFF6F9E6:loc_FFF6F9E6
loc_FFF6F967:
  ; XREF IN: 0xFFF6F962(Code_Near_Jump)
  FFF6F967  0536E4FF          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6F96B  FB320AC40000      mov.l   #byte_C40A, r3  ; XREF OUT: 0x0000C40A:byte_C40A
  FFF6F971  5835              movu.b  [r3], r5
  FFF6F973  6105              cmp     #0, r5
  FFF6F975  16                beq.s   loc_FFF6F97B  ; XREF OUT: 0xFFF6F97B:loc_FFF6F97B
  FFF6F976  056CD0FF          bsr.a   sub_FFF6C9E2  ; XREF OUT: 0xFFF6C9E2:sub_FFF6C9E2
  FFF6F97A  0D                bra.s   loc_FFF6F97F  ; XREF OUT: 0xFFF6F97F:loc_FFF6F97F
loc_FFF6F97B:
  ; XREF IN: 0xFFF6F975(Code_Near_Jump)
  FFF6F97B  05DBD0FF          bsr.a   sub_FFF6CA56  ; XREF OUT: 0xFFF6CA56:sub_FFF6CA56
loc_FFF6F97F:
  ; XREF IN: 0xFFF6F97A(Code_Near_Jump)
  FFF6F97F  FB42682A0000      mov.l   #byte_2A68, r4  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F985  0685410D          cmp     34h[r4].l, r1
  FFF6F989  255D              bleu.b  loc_FFF6F9E6  ; XREF OUT: 0xFFF6F9E6:loc_FFF6F9E6
  FFF6F98B  F046              bset    #6, [r4].b
  FFF6F98D  F045              bset    #5, [r4].b
  FFF6F98F  2E57              bra.b   loc_FFF6F9E6  ; XREF OUT: 0xFFF6F9E6:loc_FFF6F9E6
loc_FFF6F991:
  ; XREF IN: 0xFFF6F942(Code_Near_Jump)
  FFF6F991  EFB1              mov.l   r11, r1
  FFF6F993  0503B100          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6F997  FBC2742B0000      mov.l   #byte_2B74, r12  ; XREF OUT: 0x00002B74:byte_2B74
  FFF6F99D  E5C00403          mov.l   10h[r12], 14h+var_8[sp]
  FFF6F9A1  A101              mov.l   r1, 14h+var_4[sp]
  FFF6F9A3  EC71              mov.l   [r7], r1
  FFF6F9A5  71020C            add     #14h+var_8, sp, r2
  FFF6F9A8  6683              mov.l   #8, r3
  FFF6F9AA  7F8F              smovf
  FFF6F9AC  FB12302B0000      mov.l   #byte_2B30, r1  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6F9B2  6602              mov.l   #0, r2
  FFF6F9B4  057758FF          bsr.a   sub_FFF6522B  ; XREF OUT: 0xFFF6522B:sub_FFF6522B
  FFF6F9B8  FB424C140000      mov.l   #byte_144C, r4  ; XREF OUT: 0x0000144C:byte_144C
  FFF6F9BE  EC45              mov.l   [r4], r5
  FFF6F9C0  FB42302B0000      mov.l   #byte_2B30, r4  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6F9C6  A34D              mov.l   r5, 34h[r4]
  FFF6F9C8  A9F4              mov.l   18h[r7], r4
  FFF6F9CA  FBF2AC2B0000      mov.l   #byte_2BAC, r15  ; XREF OUT: 0x00002BAC:byte_2BAC
  FFF6F9D0  EC45              mov.l   [r4], r5
  FFF6F9D2  6215              add     #1, r5
  FFF6F9D4  E345              mov.l   r5, [r4]
  FFF6F9D6  FB42682A0000      mov.l   #byte_2A68, r4  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F9DC  E1CF04            mov.l   10h[r12], [r15]
  FFF6F9DF  F046              bset    #6, [r4].b
  FFF6F9E1  3E4D00            mov.l   #0, 34h[r4]
  FFF6F9E4  F04D              bclr    #5, [r4].b
loc_FFF6F9E6:
  ; XREF IN: 0xFFF6F964(Code_Near_Jump), 0xFFF6F989(Code_Near_Jump), 0xFFF6F98F(Code_Near_Jump)
  FFF6F9E6  F8D402            mov.b   #2, [r13]
  FFF6F9E9  0B                bra.s   loc_FFF6F9EC  ; XREF OUT: 0xFFF6F9EC:loc_FFF6F9EC
loc_FFF6F9EA:
  ; XREF IN: 0xFFF6F8F3(Code_Near_Jump), 0xFFF6F8FD(Code_Near_Jump)
  FFF6F9EA  6639              mov.l   #3, r9
loc_FFF6F9EC:
  ; XREF IN: 0xFFF6F855(Code_Near_Jump), 0xFFF6F872(Code_Near_Jump), 0xFFF6F93D(Code_Near_Jump), 0xFFF6F9E9(Code_Near_Jump)
  FFF6F9EC  6106              cmp     #0, r6
  FFF6F9EE  200C              beq.b   loc_FFF6F9FA  ; XREF OUT: 0xFFF6F9FA:loc_FFF6F9FA
loc_FFF6F9F0:
  ; XREF IN: 0xFFF6F86D(Code_Near_Jump)
  FFF6F9F0  6109              cmp     #0, r9
  FFF6F9F2  18                bne.s   loc_FFF6F9FA  ; XREF OUT: 0xFFF6F9FA:loc_FFF6F9FA
  FFF6F9F3  EF61              mov.l   r6, r1
  FFF6F9F5  391D03            bsr.w   sub_FFF6FD12  ; XREF OUT: 0xFFF6FD12:sub_FFF6FD12
  FFF6F9F8  EF19              mov.l   r1, r9
loc_FFF6F9FA:
  ; XREF IN: 0xFFF6F9EE(Code_Near_Jump), 0xFFF6F9F2(Code_Near_Jump)
  FFF6F9FA  EF91              mov.l   r9, r1
  FFF6F9FC  3F6D0D            rtsd    #34h, r6-r13
