; ============================================================================
; Function: sub_FFF6E71A
; Address:  0xFFF6E71A - 0xFFF6E90C (size=498 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6E546 (sub_FFF6E4E3) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF6BF81 (sub_FFF6BF81) [Code_Near_Call]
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
;   -> 0xFFF6C61F (sub_FFF6C61F) [Code_Near_Call]
;   -> 0xFFF6522B (sub_FFF6522B) [Code_Near_Call]
;   -> 0xFFF6EAC2 (sub_FFF6EAC2) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F608: 'C:\\IC-7100\\QsoLog'
;   0xFFF9F61A: '.csv'
; ============================================================================

sub_FFF6E71A:
  ; XREF IN: 0xFFF6E546(Code_Near_Call)
  FFF6E71A  6E6D              pushm   r6-r13
  FFF6E71C  7100F0            add     #-10h, sp, sp
  FFF6E71F  FB5282270100      mov.l   #byte_12782, r5  ; XREF OUT: 0x00012782:byte_12782
  FFF6E725  5853              movu.b  [r5], r3
  FFF6E727  FB5281270100      mov.l   #byte_12781, r5  ; XREF OUT: 0x00012781:byte_12781
  FFF6E72D  6609              mov.l   #0, r9
  FFF6E72F  FBC27C270100      mov.l   #byte_1277C, r12  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E735  5852              movu.b  [r5], r2
  FFF6E737  E70901            mov.l   r9, 10h+var_C[sp]
  FFF6E73A  C3C9              mov.b   r9, [r12]
  FFF6E73C  FB12D0880000      mov.l   #byte_88D0, r1  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E742  053FD8FF          bsr.a   sub_FFF6BF81  ; XREF OUT: 0xFFF6BF81:sub_FFF6BF81
  FFF6E746  FB42DE880000      mov.l   #byte_88DE, r4  ; XREF OUT: 0x000088DE:byte_88DE
  FFF6E74C  FBD2D0880000      mov.l   #byte_88D0, r13  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E752  D44D02            mov.w   [r4], 4[r13]
  FFF6E755  FB5207CEF9FF      mov.l   #(aNenwsesw+8), r5; ""  ; XREF OUT: 0xFFF9CE07
  FFF6E75B  B252              movu.b  8[r5], r2
  FFF6E75D  EF01              mov.l   sp, r1
  FFF6E75F  EF93              mov.l   r9, r3
  FFF6E761  05C1FDFE          bsr.a   sub_FFF5E522  ; XREF OUT: 0xFFF5E522:sub_FFF5E522
  FFF6E765  711700            add     #0, r1, r7
  FFF6E768  3B9101            bne.w   loc_FFF6E8F9  ; XREF OUT: 0xFFF6E8F9:loc_FFF6E8F9
  FFF6E76B  F8C401            mov.b   #1, [r12]
  FFF6E76E  710104            add     #10h+var_C, sp, r1
  FFF6E771  0579F6FF          bsr.a   sub_FFF6DDEA  ; XREF OUT: 0xFFF6DDEA:sub_FFF6DDEA
  FFF6E775  A80D              mov.l   10h+var_C[sp], r5
  FFF6E777  EF17              mov.l   r1, r7
  FFF6E779  6115              cmp     #1, r5
  FFF6E77B  2208              bgeu.b  loc_FFF6E783  ; XREF OUT: 0xFFF6E783:loc_FFF6E783
  FFF6E77D  FB76F9            mov.l   #-7, r7
  FFF6E780  387D01            bra.w   loc_FFF6E8FD  ; XREF OUT: 0xFFF6E8FD:loc_FFF6E8FD
loc_FFF6E783:
  ; XREF IN: 0xFFF6E77B(Code_Near_Jump)
  FFF6E783  6107              cmp     #0, r7
  FFF6E785  3B7401            bne.w   loc_FFF6E8F9  ; XREF OUT: 0xFFF6E8F9:loc_FFF6E8F9
  FFF6E788  FBA2A1260000      mov.l   #byte_26A1, r10  ; XREF OUT: 0x000026A1:byte_26A1
  FFF6E78E  EFA1              mov.l   r10, r1
  FFF6E790  FB2208F6F9FF      mov.l   #aCIc7100Qsolog_2, r2; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9F608:aCIc7100Qsolog_2
  FFF6E796  754311            mov.l   #11h, r3
  FFF6E799  7F8F              smovf
  FFF6E79B  FBB2D6880000      mov.l   #byte_88D6, r11  ; XREF OUT: 0x000088D6:byte_88D6
  FFF6E7A1  EFB2              mov.l   r11, r2
  FFF6E7A3  71A111            add     #11h, r10, r1
  FFF6E7A6  053167FF          bsr.a   sub_FFF64ED7  ; XREF OUT: 0xFFF64ED7:sub_FFF64ED7
  FFF6E7AA  EFA1              mov.l   r10, r1
  FFF6E7AC  6602              mov.l   #0, r2
  FFF6E7AE  FB36FF            mov.l   #-1, r3
  FFF6E7B1  7F80              suntil.b
  FFF6E7B3  FB221AF6F9FF      mov.l   #aCsv_0, r2; ".csv"  ; XREF OUT: 0xFFF9F61A:aCsv_0
  FFF6E7B9  6011              sub     #1, r1
  FFF6E7BB  7F87              smovu
  FFF6E7BD  3C0800            mov.b   #0, 10h+var_8[sp]
  FFF6E7C0  EFB1              mov.l   r11, r1
  FFF6E7C2  05D4C200          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6E7C6  EF14              mov.l   r1, r4
  FFF6E7C8  6040              sub     #4, sp
  FFF6E7CA  FB62D8260000      mov.l   #byte_26D8, r6  ; XREF OUT: 0x000026D8:byte_26D8
  FFF6E7D0  F80408            mov.b   #8, 14h+var_14[sp]
  FFF6E7D3  EF63              mov.l   r6, r3
  FFF6E7D5  FB22D0260000      mov.l   #byte_26D0, r2  ; XREF OUT: 0x000026D0:byte_26D0
  FFF6E7DB  71010C            add     #14h+var_8, sp, r1
  FFF6E7DE  0569F5FF          bsr.a   sub_FFF6DD47  ; XREF OUT: 0xFFF6DD47:sub_FFF6DD47
  FFF6E7E2  6240              add     #4, sp
  FFF6E7E4  EF18              mov.l   r1, r8
  FFF6E7E6  6111              cmp     #1, r1
  FFF6E7E8  2112              bne.b   loc_FFF6E7FA  ; XREF OUT: 0xFFF6E7FA:loc_FFF6E7FA
  FFF6E7EA  B204              movu.b  10h+var_8[sp], r4
  FFF6E7EC  FBF290270000      mov.l   #byte_2790, r15  ; XREF OUT: 0x00002790:byte_2790
  FFF6E7F2  6C34              shll    #3, r4
  FFF6E7F4  4B46              add     r4, r6
  FFF6E7F6  E06F              mov.l   [r6], [r15]
  FFF6E7F8  2E5E              bra.b   loc_FFF6E856  ; XREF OUT: 0xFFF6E856:loc_FFF6E856
loc_FFF6E7FA:
  ; XREF IN: 0xFFF6E7E8(Code_Near_Jump)
  FFF6E7FA  FB3254270000      mov.l   #byte_2754, r3  ; XREF OUT: 0x00002754:byte_2754
  FFF6E800  EC35              mov.l   [r3], r5
  FFF6E802  6105              cmp     #0, r5
  FFF6E804  2805              bge.b   loc_FFF6E809  ; XREF OUT: 0xFFF6E809:loc_FFF6E809
  FFF6E806  38F100            bra.w   loc_FFF6E8F7  ; XREF OUT: 0xFFF6E8F7:loc_FFF6E8F7
loc_FFF6E809:
  ; XREF IN: 0xFFF6E804(Code_Near_Jump)
  FFF6E809  77053F420F        cmp     #0F423Fh, r5
  FFF6E80E  2505              bleu.b  loc_FFF6E813  ; XREF OUT: 0xFFF6E813:loc_FFF6E813
  FFF6E810  38E700            bra.w   loc_FFF6E8F7  ; XREF OUT: 0xFFF6E8F7:loc_FFF6E8F7
loc_FFF6E813:
  ; XREF IN: 0xFFF6E80E(Code_Near_Jump)
  FFF6E813  FB6258270000      mov.l   #byte_2758, r6  ; XREF OUT: 0x00002758:byte_2758
  FFF6E819  EF61              mov.l   r6, r1
  FFF6E81B  05DFE5FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6E81F  FB3254270000      mov.l   #byte_2754, r3  ; XREF OUT: 0x00002754:byte_2754
  FFF6E825  E43601            mov.l   [r3], 4[r6]
  FFF6E828  FB1218270000      mov.l   #byte_2718, r1  ; XREF OUT: 0x00002718:byte_2718
  FFF6E82E  6602              mov.l   #0, r2
  FFF6E830  05AE69FF          bsr.a   sub_FFF651DE  ; XREF OUT: 0xFFF651DE:sub_FFF651DE
  FFF6E834  A0E1              mov.l   r1, 8[r6]
  FFF6E836  EF62              mov.l   r6, r2
  FFF6E838  EFA1              mov.l   r10, r1
  FFF6E83A  0505F6FF          bsr.a   sub_FFF6DE3F  ; XREF OUT: 0xFFF6DE3F:sub_FFF6DE3F
  FFF6E83E  FBF290270000      mov.l   #byte_2790, r15  ; XREF OUT: 0x00002790:byte_2790
  FFF6E844  EF17              mov.l   r1, r7
  FFF6E846  F8F600            mov.l   #0, [r15]
  FFF6E849  7501FA            cmp     #-6, r1
  FFF6E84C  1D                bne.s   loc_FFF6E851  ; XREF OUT: 0xFFF6E851:loc_FFF6E851
  FFF6E84D  E16F04            mov.l   10h[r6], [r15]
  FFF6E850  0A                bra.s   loc_FFF6E85A  ; XREF OUT: 0xFFF6E85A:loc_FFF6E85A
loc_FFF6E851:
  ; XREF IN: 0xFFF6E84C(Code_Near_Jump)
  FFF6E851  6107              cmp     #0, r7
  FFF6E853  3BA600            bne.w   loc_FFF6E8F9  ; XREF OUT: 0xFFF6E8F9:loc_FFF6E8F9
loc_FFF6E856:
  ; XREF IN: 0xFFF6E7F8(Code_Near_Jump)
  FFF6E856  6118              cmp     #1, r8
  FFF6E858  2144              bne.b   loc_FFF6E89C  ; XREF OUT: 0xFFF6E89C:loc_FFF6E89C
loc_FFF6E85A:
  ; XREF IN: 0xFFF6E850(Code_Near_Jump)
  FFF6E85A  FB22CC260000      mov.l   #byte_26CC, r2  ; XREF OUT: 0x000026CC:byte_26CC
  FFF6E860  EFA1              mov.l   r10, r1
  FFF6E862  0501F6FF          bsr.a   sub_FFF6DE63  ; XREF OUT: 0xFFF6DE63:sub_FFF6DE63
  FFF6E866  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E86C  F05E              bclr    #6, [r5].b
  FFF6E86E  AADC              mov.l   2Ch[r5], r4
  FFF6E870  EF17              mov.l   r1, r7
  FFF6E872  F05D              bclr    #5, [r5].b
  FFF6E874  76040002          cmp     #200h, r4
  FFF6E878  227B              bgeu.b  loc_FFF6E8F3  ; XREF OUT: 0xFFF6E8F3:loc_FFF6E8F3
  FFF6E87A  0523F5FF          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6E87E  58D2              movu.b  [r13], r2
  FFF6E880  059FDDFF          bsr.a   sub_FFF6C61F  ; XREF OUT: 0xFFF6C61F:sub_FFF6C61F
  FFF6E884  FB32A0260000      mov.l   #byte_26A0, r3  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E88A  0685310B          cmp     2Ch[r3].l, r1
  FFF6E88E  2565              bleu.b  loc_FFF6E8F3  ; XREF OUT: 0xFFF6E8F3:loc_FFF6E8F3
  FFF6E890  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E896  F056              bset    #6, [r5].b
  FFF6E898  F055              bset    #5, [r5].b
  FFF6E89A  2E59              bra.b   loc_FFF6E8F3  ; XREF OUT: 0xFFF6E8F3:loc_FFF6E8F3
loc_FFF6E89C:
  ; XREF IN: 0xFFF6E858(Code_Near_Jump)
  FFF6E89C  EFB1              mov.l   r11, r1
  FFF6E89E  05F8C100          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6E8A2  FB6258270000      mov.l   #byte_2758, r6  ; XREF OUT: 0x00002758:byte_2758
  FFF6E8A8  FB42D0260000      mov.l   #byte_26D0, r4  ; XREF OUT: 0x000026D0:byte_26D0
  FFF6E8AE  E16404            mov.l   10h[r6], [r4]
  FFF6E8B1  A089              mov.l   r1, 10h+var_4[sp]
  FFF6E8B3  A049              mov.l   r1, 4[r4]
  FFF6E8B5  FB1218270000      mov.l   #byte_2718, r1  ; XREF OUT: 0x00002718:byte_2718
  FFF6E8BB  6602              mov.l   #0, r2
  FFF6E8BD  056E69FF          bsr.a   sub_FFF6522B  ; XREF OUT: 0xFFF6522B:sub_FFF6522B
  FFF6E8C1  FB4244140000      mov.l   #byte_1444, r4  ; XREF OUT: 0x00001444:byte_1444
  FFF6E8C7  EC45              mov.l   [r4], r5
  FFF6E8C9  FB4218270000      mov.l   #byte_2718, r4  ; XREF OUT: 0x00002718:byte_2718
  FFF6E8CF  FB3254270000      mov.l   #byte_2754, r3  ; XREF OUT: 0x00002754:byte_2754
  FFF6E8D5  A34D              mov.l   r5, 34h[r4]
  FFF6E8D7  EC35              mov.l   [r3], r5
  FFF6E8D9  FBF290270000      mov.l   #byte_2790, r15  ; XREF OUT: 0x00002790:byte_2790
  FFF6E8DF  6215              add     #1, r5
  FFF6E8E1  E335              mov.l   r5, [r3]
  FFF6E8E3  FB32A0260000      mov.l   #byte_26A0, r3  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E8E9  F036              bset    #6, [r3].b
  FFF6E8EB  E16F04            mov.l   10h[r6], [r15]
  FFF6E8EE  3E3B00            mov.l   #0, 2Ch[r3]
  FFF6E8F1  F03D              bclr    #5, [r3].b
loc_FFF6E8F3:
  ; XREF IN: 0xFFF6E878(Code_Near_Jump), 0xFFF6E88E(Code_Near_Jump), 0xFFF6E89A(Code_Near_Jump)
  FFF6E8F3  F8C402            mov.b   #2, [r12]
  FFF6E8F6  0B                bra.s   loc_FFF6E8F9  ; XREF OUT: 0xFFF6E8F9:loc_FFF6E8F9
loc_FFF6E8F7:
  ; XREF IN: 0xFFF6E806(Code_Near_Jump), 0xFFF6E810(Code_Near_Jump)
  FFF6E8F7  6639              mov.l   #3, r9
loc_FFF6E8F9:
  ; XREF IN: 0xFFF6E768(Code_Near_Jump), 0xFFF6E785(Code_Near_Jump), 0xFFF6E853(Code_Near_Jump), 0xFFF6E8F6(Code_Near_Jump)
  FFF6E8F9  6107              cmp     #0, r7
  FFF6E8FB  200C              beq.b   loc_FFF6E907  ; XREF OUT: 0xFFF6E907:loc_FFF6E907
loc_FFF6E8FD:
  ; XREF IN: 0xFFF6E780(Code_Near_Jump)
  FFF6E8FD  6109              cmp     #0, r9
  FFF6E8FF  18                bne.s   loc_FFF6E907  ; XREF OUT: 0xFFF6E907:loc_FFF6E907
  FFF6E900  EF71              mov.l   r7, r1
  FFF6E902  39C001            bsr.w   sub_FFF6EAC2  ; XREF OUT: 0xFFF6EAC2:sub_FFF6EAC2
  FFF6E905  EF19              mov.l   r1, r9
loc_FFF6E907:
  ; XREF IN: 0xFFF6E8FB(Code_Near_Jump), 0xFFF6E8FF(Code_Near_Jump)
  FFF6E907  EF91              mov.l   r9, r1
  FFF6E909  3F6D0C            rtsd    #30h, r6-r13
