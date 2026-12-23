; ============================================================================
; Function: sub_FFF2E6C3
; Address:  0xFFF2E6C3 - 0xFFF2F397 (size=3284 bytes, chunks=1)
; Callers (23):
;   <- 0xFFF2F76A (sub_FFF2F639) [Code_Near_Call]
;   <- 0xFFF2F774 (sub_FFF2F770) [Code_Near_Jump]
;   <- 0xFFF306CF (sub_FFF306CB) [Code_Near_Jump]
;   <- 0xFFF306D6 (sub_FFF306D2) [Code_Near_Call]
;   <- 0xFFF317C6 (sub_FFF317C2) [Code_Near_Call]
;   <- 0xFFF317DB (sub_FFF317D7) [Code_Near_Jump]
;   <- 0xFFF317E2 (sub_FFF317DE) [Code_Near_Jump]
;   <- 0xFFF317FE (sub_FFF317E5) [Code_Near_Call]
;   <- 0xFFF31816 (sub_FFF31812) [Code_Near_Jump]
;   <- 0xFFF3181D (sub_FFF31819) [Code_Near_Jump]
;   <- 0xFFF31820 (sub_FFF31820) [Code_Near_Call]
;   <- 0xFFF31894 (sub_FFF31894) [Code_Near_Call]
;   <- 0xFFF318CA (sub_FFF318CA) [Code_Near_Jump]
;   <- 0xFFF318CD (sub_FFF318CD) [Code_Near_Jump]
;   <- 0xFFF318D2 (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF3196A (sub_FFF31967) [Code_Near_Call]
;   <- 0xFFF3197E (sub_FFF3197B) [Code_Near_Jump]
;   <- 0xFFF31A53 (sub_FFF31A43) [Code_Near_Call]
;   <- 0xFFF31A76 (sub_FFF31A76) [Code_Near_Jump]
;   <- 0xFFF31B18 (sub_FFF31B15) [Code_Near_Jump]
;   <- 0xFFF32E08 (sub_FFF32E08) [Code_Near_Call]
;   <- 0xFFF32E56 (sub_FFF32E1E) [Code_Near_Call]
;   <- 0xFFF34119 (sub_FFF34119) [Code_Near_Call]
; Callees (24):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2E667 (sub_FFF2E667) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2F397 (sub_FFF2F397) [Code_Near_Call]
;   -> 0xFFF2F3DC (sub_FFF2F3DC) [Code_Near_Call]
;   -> 0xFFF26F21 (sub_FFF26F21) [Code_Near_Call]
;   -> 0xFFF14194 (sub_FFF14194) [Code_Near_Call]
;   -> 0xFFF329EA (sub_FFF329EA) [Code_Near_Call]
;   -> 0xFFF4E488 (sub_FFF4E488) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4DF0E (sub_FFF4DF0E) [Code_Near_Call]
;   -> 0xFFF251DA (sub_FFF251DA) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF27237 (sub_FFF27237) [Code_Near_Call]
;   -> 0xFFF6B59B (sub_FFF6B59B) [Code_Near_Call]
;   -> 0xFFF33178 (sub_FFF33178) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF6B750 (sub_FFF6B750) [Code_Near_Call]
;   -> 0xFFF6B7AA (sub_FFF6B7AA) [Code_Near_Call]
;   -> 0xFFF6B7CF (sub_FFF6B7CF) [Code_Near_Call]
;   -> 0xFFF32F4A (sub_FFF32F4A) [Code_Near_Call]
;   -> 0xFFF32E6D (sub_FFF32E6D) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9E9E8: '    '
;   0xFFF9E9ED: 'OFF                 '
;   0xFFF9EA02: '-:-- '
; ============================================================================

sub_FFF2E6C3:
  ; XREF IN: 0xFFF2F76A(Code_Near_Call), 0xFFF2F774(Code_Near_Jump), 0xFFF306CF(Code_Near_Jump), 0xFFF306D6(Code_Near_Call), 0xFFF317C6(Code_Near_Call), 0xFFF317DB(Code_Near_Jump), 0xFFF317E2(Code_Near_Jump), 0xFFF317FE(Code_Near_Call), ... (+93)
  FFF2E6C3  6E6D              pushm   r6-r13
  FFF2E6C5  7100F0            add     #-10h, sp, sp
  FFF2E6C8  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF2E6CE  5C52              movu.w  [r5], r2
  FFF2E6D0  FB5226340000      mov.l   #byte_3426, r5  ; XREF OUT: 0x00003426:byte_3426
  FFF2E6D6  5C53              movu.w  [r5], r3
  FFF2E6D8  4732              cmp     r3, r2
  FFF2E6DA  290D              blt.b   loc_FFF2E6E7  ; XREF OUT: 0xFFF2E6E7:loc_FFF2E6E7
  FFF2E6DC  EF25              mov.l   r2, r5
  FFF2E6DE  FC2735            divu    r3, r5
  FFF2E6E1  EF34              mov.l   r3, r4
  FFF2E6E3  4F45              mul     r4, r5
  FFF2E6E5  4352              sub     r5, r2
loc_FFF2E6E7:
  ; XREF IN: 0xFFF2E6DA(Code_Near_Jump)
  FFF2E6E7  6615              mov.l   #1, r5
  FFF2E6E9  FB3219B20000      mov.l   #byte_B219, r3  ; XREF OUT: 0x0000B219:byte_B219
  FFF2E6EF  C335              mov.b   r5, [r3]
  FFF2E6F1  813D              mov.b   r5, 5[r3]
  FFF2E6F3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E6F9  B95C              movu.w  0Ah[r5], r4
  FFF2E6FB  9082              mov.w   r2, 10h+var_C[sp]
  FFF2E6FD  6605              mov.l   #0, r5
  FFF2E6FF  755429            cmp     #29h, r4 ; ')'
  FFF2E702  1B                bne.s   loc_FFF2E705  ; XREF OUT: 0xFFF2E705:loc_FFF2E705
  FFF2E703  6615              mov.l   #1, r5
loc_FFF2E705:
  ; XREF IN: 0xFFF2E702(Code_Near_Jump)
  FFF2E705  7142DB            add     #-25h, r4, r2
  FFF2E708  81B5              mov.b   r5, 6[r3]
  FFF2E70A  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF2E710  5F22              movu.w  r2, r2
  FFF2E712  39A5FF            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2E715  FB3284B20000      mov.l   #byte_B284, r3  ; XREF OUT: 0x0000B284:byte_B284
  FFF2E71B  FB221CB20000      mov.l   #byte_B21C, r2  ; XREF OUT: 0x0000B21C:byte_B21C
  FFF2E721  FB121AB20000      mov.l   #byte_B21A, r1  ; XREF OUT: 0x0000B21A:byte_B21A
  FFF2E727  3940FF            bsr.w   sub_FFF2E667  ; XREF OUT: 0xFFF2E667:sub_FFF2E667
  FFF2E72A  B885              movu.w  10h+var_C[sp], r5
  FFF2E72C  660A              mov.l   #0, r10
  FFF2E72E  EF54              mov.l   r5, r4
  FFF2E730  6334              mul     #3, r4
  FFF2E732  A084              mov.l   r4, 10h+var_8[sp]
  FFF2E734  EF54              mov.l   r5, r4
  FFF2E736  751446            mul     #46h, r4 ; 'F'
  FFF2E739  A08C              mov.l   r4, 10h+var_4[sp]
  FFF2E73B  FB72E8E9F9FF      mov.l   #asc_FFF9E9E8, r7; "    "  ; XREF OUT: 0xFFF9E9E8:asc_FFF9E9E8
loc_FFF2E741:
  ; XREF IN: 0xFFF2F30A(Code_Near_Jump)
  FFF2E741  EFAC              mov.l   r10, r12
  FFF2E743  A885              mov.l   10h+var_8[sp], r5
  FFF2E745  633C              mul     #3, r12
  FFF2E747  FB928AAF0000      mov.l   #byte_AF8A, r9  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2E74D  4BC5              add     r12, r5
  FFF2E74F  4B59              add     r5, r9
  FFF2E751  5894              movu.b  [r9], r4
  FFF2E753  719B01            add     #1, r9, r11
  FFF2E756  5CB2              movu.w  [r11], r2
  FFF2E758  71AD01            add     #1, r10, r13
  FFF2E75B  6114              cmp     #1, r4
  FFF2E75D  1C                bne.s   loc_FFF2E761  ; XREF OUT: 0xFFF2E761:loc_FFF2E761
  FFF2E75E  7122DB            add     #-25h, r2, r2
loc_FFF2E761:
  ; XREF IN: 0xFFF2E75D(Code_Near_Jump)
  FFF2E761  EFA5              mov.l   r10, r5
  FFF2E763  FB8220B20000      mov.l   #byte_B220, r8  ; XREF OUT: 0x0000B220:byte_B220
  FFF2E769  751519            mul     #19h, r5
  FFF2E76C  4B58              add     r5, r8
  FFF2E76E  C384              mov.b   r4, [r8]
  FFF2E770  718101            add     #1, r8, r1
  FFF2E773  5F22              movu.w  r2, r2
  FFF2E775  3942FF            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2E778  5894              movu.b  [r9], r4
  FFF2E77A  6124              cmp     #2, r4
  FFF2E77C  3BEA00            bne.w   loc_FFF2E866  ; XREF OUT: 0xFFF2E866:loc_FFF2E866
  FFF2E77F  5CB2              movu.w  [r11], r2
  FFF2E781  FB321C1DF8FF      mov.l   #unk_FFF81D1C, r3  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2E787  FDC525            shll    #5, r2, r5
  FFF2E78A  4B53              add     r5, r3
  FFF2E78C  B6BD              movu.b  1Bh[r3], r5
  FFF2E78E  6125              cmp     #2, r5
  FFF2E790  201A              beq.b   loc_FFF2E7AA  ; XREF OUT: 0xFFF2E7AA:loc_FFF2E7AA
  FFF2E792  755514            cmp     #14h, r5
  FFF2E795  2015              beq.b   loc_FFF2E7AA  ; XREF OUT: 0xFFF2E7AA:loc_FFF2E7AA
  FFF2E797  755516            cmp     #16h, r5
  FFF2E79A  2018              beq.b   loc_FFF2E7B2  ; XREF OUT: 0xFFF2E7B2:loc_FFF2E7B2
  FFF2E79C  755512            cmp     #12h, r5
  FFF2E79F  2059              beq.b   loc_FFF2E7F8  ; XREF OUT: 0xFFF2E7F8:loc_FFF2E7F8
  FFF2E7A1  755528            cmp     #28h, r5 ; '('
  FFF2E7A4  3AB400            beq.w   loc_FFF2E858  ; XREF OUT: 0xFFF2E858:loc_FFF2E858
  FFF2E7A7  38B800            bra.w   loc_FFF2E85F  ; XREF OUT: 0xFFF2E85F:loc_FFF2E85F
loc_FFF2E7AA:
  ; XREF IN: 0xFFF2E790(Code_Near_Jump), 0xFFF2E795(Code_Near_Jump)
  FFF2E7AA  EC35              mov.l   [r3], r5
  FFF2E7AC  C45803            mov.b   [r5], 3[r8]
  FFF2E7AF  38B700            bra.w   loc_FFF2E866  ; XREF OUT: 0xFFF2E866:loc_FFF2E866
loc_FFF2E7B2:
  ; XREF IN: 0xFFF2E79A(Code_Near_Jump)
  FFF2E7B2  EFA5              mov.l   r10, r5
  FFF2E7B4  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E7BA  751519            mul     #19h, r5
  FFF2E7BD  4B54              add     r5, r4
  FFF2E7BF  714133            add     #33h, r4, r1 ; '3'
  FFF2E7C2  FB22D9090000      mov.l   #byte_9D9, r2  ; XREF OUT: 0x000009D9:byte_9D9
  FFF2E7C8  6663              mov.l   #6, r3
  FFF2E7CA  EF16              mov.l   r1, r6
  FFF2E7CC  7F8F              smovf
  FFF2E7CE  66F4              mov.l   #0Fh, r4
  FFF2E7D0  754330            mov.l   #30h, r3 ; '0'
  FFF2E7D3  6662              mov.l   #6, r2
  FFF2E7D5  EF61              mov.l   r6, r1
  FFF2E7D7  057C98FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2E7DB  6644              mov.l   #4, r4
  FFF2E7DD  754320            mov.l   #20h, r3 ; ' '
  FFF2E7E0  6662              mov.l   #6, r2
  FFF2E7E2  EF61              mov.l   r6, r1
  FFF2E7E4  056F98FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2E7E8  754414            mov.l   #14h, r4
  FFF2E7EB  75432D            mov.l   #2Dh, r3 ; '-'
  FFF2E7EE  6662              mov.l   #6, r2
  FFF2E7F0  EF61              mov.l   r6, r1
  FFF2E7F2  056198FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2E7F6  2E6E              bra.b   loc_FFF2E864  ; XREF OUT: 0xFFF2E864:loc_FFF2E864
loc_FFF2E7F8:
  ; XREF IN: 0xFFF2E79F(Code_Near_Jump)
  FFF2E7F8  EFA5              mov.l   r10, r5
  FFF2E7FA  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E800  75154E            mul     #4Eh, r5 ; 'N'
  FFF2E803  4B54              add     r5, r4
  FFF2E805  72461201          add     #112h, r4, r6
  FFF2E809  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2E80F  594568            movu.b  68h[r4], r5
  FFF2E812  66A3              mov.l   #0Ah, r3
  FFF2E814  6215              add     #1, r5
  FFF2E816  5B55              movu.b  r5, r5
  FFF2E818  EF54              mov.l   r5, r4
  FFF2E81A  FC2334            div     r3, r4
  FFF2E81D  714430            add     #30h, r4, r4 ; '0'
  FFF2E820  C364              mov.b   r4, [r6]
  FFF2E822  EF54              mov.l   r5, r4
  FFF2E824  FC2334            div     r3, r4
  FFF2E827  4F34              mul     r3, r4
  FFF2E829  4345              sub     r4, r5
  FFF2E82B  715530            add     #30h, r5, r5 ; '0'
  FFF2E82E  806D              mov.b   r5, 1[r6]
  FFF2E830  3C6220            mov.b   #20h, 2[r6] ; ' '
  FFF2E833  5865              movu.b  [r6], r5
  FFF2E835  755530            cmp     #30h, r5 ; '0'
  FFF2E838  1C                bne.s   loc_FFF2E83C  ; XREF OUT: 0xFFF2E83C:loc_FFF2E83C
  FFF2E839  F8640F            mov.b   #0Fh, [r6]
loc_FFF2E83C:
  ; XREF IN: 0xFFF2E838(Code_Near_Jump)
  FFF2E83C  B06D              movu.b  1[r6], r5
  FFF2E83E  755530            cmp     #30h, r5 ; '0'
  FFF2E841  1C                bne.s   loc_FFF2E845  ; XREF OUT: 0xFFF2E845:loc_FFF2E845
  FFF2E842  3C610F            mov.b   #0Fh, 1[r6]
loc_FFF2E845:
  ; XREF IN: 0xFFF2E841(Code_Near_Jump)
  FFF2E845  716103            add     #3, r6, r1
  FFF2E848  FB2265090000      mov.l   #byte_965, r2  ; XREF OUT: 0x00000965:byte_965
  FFF2E84E  754310            mov.l   #10h, r3
  FFF2E851  7F8F              smovf
  FFF2E853  3CE300            mov.b   #0, 13h[r6]
  FFF2E856  2E0E              bra.b   loc_FFF2E864  ; XREF OUT: 0xFFF2E864:loc_FFF2E864
loc_FFF2E858:
  ; XREF IN: 0xFFF2E7A4(Code_Near_Jump)
  FFF2E858  718103            add     #3, r8, r1
  FFF2E85B  393C0B            bsr.w   sub_FFF2F397  ; XREF OUT: 0xFFF2F397:sub_FFF2F397
  FFF2E85E  0E                bra.s   loc_FFF2E864  ; XREF OUT: 0xFFF2E864:loc_FFF2E864
loc_FFF2E85F:
  ; XREF IN: 0xFFF2E7A7(Code_Near_Jump)
  FFF2E85F  EFA1              mov.l   r10, r1
  FFF2E861  397B0B            bsr.w   sub_FFF2F3DC  ; XREF OUT: 0xFFF2F3DC:sub_FFF2F3DC
loc_FFF2E864:
  ; XREF IN: 0xFFF2E7F6(Code_Near_Jump), 0xFFF2E856(Code_Near_Jump), 0xFFF2E85E(Code_Near_Jump)
  FFF2E864  5894              movu.b  [r9], r4
loc_FFF2E866:
  ; XREF IN: 0xFFF2E77C(Code_Near_Jump), 0xFFF2E7AF(Code_Near_Jump)
  FFF2E866  6114              cmp     #1, r4
  FFF2E868  3BF203            bne.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
  FFF2E86B  5CBF              movu.w  [r11], r15
  FFF2E86D  FB32B917F8FF      mov.l   #unk_FFF817B9, r3  ; XREF OUT: 0xFFF817B9:unk_FFF817B9
  FFF2E873  71F4DB            add     #-25h, r15, r4
  FFF2E876  6C34              shll    #3, r4
  FFF2E878  FEC435            movu.b  [r4, r3], r5
  FFF2E87B  6165              cmp     #6, r5
  FFF2E87D  205B              beq.b   loc_FFF2E8D8  ; XREF OUT: 0xFFF2E8D8:loc_FFF2E8D8
  FFF2E87F  75551B            cmp     #1Bh, r5
  FFF2E882  3AC800            beq.w   loc_FFF2E94A  ; XREF OUT: 0xFFF2E94A:loc_FFF2E94A
  FFF2E885  755522            cmp     #22h, r5 ; '"'
  FFF2E888  3A0E01            beq.w   loc_FFF2E996  ; XREF OUT: 0xFFF2E996:loc_FFF2E996
  FFF2E88B  755525            cmp     #25h, r5 ; '%'
  FFF2E88E  3A4501            beq.w   loc_FFF2E9D3  ; XREF OUT: 0xFFF2E9D3:loc_FFF2E9D3
  FFF2E891  755524            cmp     #24h, r5 ; '$'
  FFF2E894  3A9F01            beq.w   loc_FFF2EA33  ; XREF OUT: 0xFFF2EA33:loc_FFF2EA33
  FFF2E897  75551C            cmp     #1Ch, r5
  FFF2E89A  3AB601            beq.w   loc_FFF2EA50  ; XREF OUT: 0xFFF2EA50:loc_FFF2EA50
  FFF2E89D  61F5              cmp     #0Fh, r5
  FFF2E89F  3AD001            beq.w   loc_FFF2EA6F  ; XREF OUT: 0xFFF2EA6F:loc_FFF2EA6F
  FFF2E8A2  61E5              cmp     #0Eh, r5
  FFF2E8A4  3A2E02            beq.w   loc_FFF2EAD2  ; XREF OUT: 0xFFF2EAD2:loc_FFF2EAD2
  FFF2E8A7  61A5              cmp     #0Ah, r5
  FFF2E8A9  3A7302            beq.w   loc_FFF2EB1C  ; XREF OUT: 0xFFF2EB1C:loc_FFF2EB1C
  FFF2E8AC  61C5              cmp     #0Ch, r5
  FFF2E8AE  3AC302            beq.w   loc_FFF2EB71  ; XREF OUT: 0xFFF2EB71:loc_FFF2EB71
  FFF2E8B1  755510            cmp     #10h, r5
  FFF2E8B4  3AEE02            beq.w   loc_FFF2EBA2  ; XREF OUT: 0xFFF2EBA2:loc_FFF2EBA2
  FFF2E8B7  755511            cmp     #11h, r5
  FFF2E8BA  3A0B03            beq.w   loc_FFF2EBC5  ; XREF OUT: 0xFFF2EBC5:loc_FFF2EBC5
  FFF2E8BD  755513            cmp     #13h, r5
  FFF2E8C0  3A2603            beq.w   loc_FFF2EBE6  ; XREF OUT: 0xFFF2EBE6:loc_FFF2EBE6
  FFF2E8C3  755515            cmp     #15h, r5
  FFF2E8C6  3A5103            beq.w   loc_FFF2EC17  ; XREF OUT: 0xFFF2EC17:loc_FFF2EC17
  FFF2E8C9  755519            cmp     #19h, r5
  FFF2E8CC  3A6D03            beq.w   loc_FFF2EC39  ; XREF OUT: 0xFFF2EC39:loc_FFF2EC39
  FFF2E8CF  755528            cmp     #28h, r5 ; '('
  FFF2E8D2  3A8203            beq.w   loc_FFF2EC54  ; XREF OUT: 0xFFF2EC54:loc_FFF2EC54
  FFF2E8D5  388503            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2E8D8:
  ; XREF IN: 0xFFF2E87D(Code_Near_Jump)
  FFF2E8D8  EFA4              mov.l   r10, r4
  FFF2E8DA  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E8E0  75144E            mul     #4Eh, r4 ; 'N'
  FFF2E8E3  4B45              add     r4, r5
  FFF2E8E5  72561201          add     #112h, r5, r6
  FFF2E8E9  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2E8EF  FDC1A5            shll    #1, r10, r5
  FFF2E8F2  4B54              add     r5, r4
  FFF2E8F4  5C45              movu.w  [r4], r5
  FFF2E8F6  66A3              mov.l   #0Ah, r3
  FFF2E8F8  6215              add     #1, r5
  FFF2E8FA  5B54              movu.b  r5, r4
  FFF2E8FC  EF45              mov.l   r4, r5
  FFF2E8FE  FC2335            div     r3, r5
  FFF2E901  715530            add     #30h, r5, r5 ; '0'
  FFF2E904  C365              mov.b   r5, [r6]
  FFF2E906  EF45              mov.l   r4, r5
  FFF2E908  FC2335            div     r3, r5
  FFF2E90B  4F35              mul     r3, r5
  FFF2E90D  4354              sub     r5, r4
  FFF2E90F  714430            add     #30h, r4, r4 ; '0'
  FFF2E912  806C              mov.b   r4, 1[r6]
  FFF2E914  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF2E917  5865              movu.b  [r6], r5
  FFF2E919  755530            cmp     #30h, r5 ; '0'
  FFF2E91C  1C                bne.s   loc_FFF2E920  ; XREF OUT: 0xFFF2E920:loc_FFF2E920
  FFF2E91D  F8640F            mov.b   #0Fh, [r6]
loc_FFF2E920:
  ; XREF IN: 0xFFF2E91C(Code_Near_Jump)
  FFF2E920  B06D              movu.b  1[r6], r5
  FFF2E922  755530            cmp     #30h, r5 ; '0'
  FFF2E925  1C                bne.s   loc_FFF2E929  ; XREF OUT: 0xFFF2E929:loc_FFF2E929
  FFF2E926  3C610F            mov.b   #0Fh, 1[r6]
loc_FFF2E929:
  ; XREF IN: 0xFFF2E925(Code_Near_Jump)
  FFF2E929  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2E92F  FDC4A5            shll    #4, r10, r5
  FFF2E932  716103            add     #3, r6, r1
  FFF2E935  4B52              add     r5, r2
  FFF2E937  754310            mov.l   #10h, r3
  FFF2E93A  7F8F              smovf
  FFF2E93C  FB4264090000      mov.l   #byte_964, r4  ; XREF OUT: 0x00000964:byte_964
  FFF2E942  FECA45            movu.b  [r10, r4], r5
  FFF2E945  84ED              mov.b   r5, 13h[r6]
  FFF2E947  381303            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2E94A:
  ; XREF IN: 0xFFF2E882(Code_Near_Jump)
  FFF2E94A  EFA5              mov.l   r10, r5
  FFF2E94C  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E952  75154E            mul     #4Eh, r5 ; 'N'
  FFF2E955  4B54              add     r5, r4
  FFF2E957  72461201          add     #112h, r4, r6
  FFF2E95B  71A531            add     #31h, r10, r5 ; '1'
  FFF2E95E  F8644D            mov.b   #4Dh, [r6] ; 'M'
  FFF2E961  806D              mov.b   r5, 1[r6]
  FFF2E963  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF2E966  FBE2AAC30000      mov.l   #byte_C3AA, r14  ; XREF OUT: 0x0000C3AA:byte_C3AA
  FFF2E96C  45ED4F            cmp     4Fh[r14], r13
  FFF2E96F  1C                bne.s   loc_FFF2E973  ; XREF OUT: 0xFFF2E973:loc_FFF2E973
  FFF2E970  6615              mov.l   #1, r5
  FFF2E972  0B                bra.s   loc_FFF2E975  ; XREF OUT: 0xFFF2E975:loc_FFF2E975
loc_FFF2E973:
  ; XREF IN: 0xFFF2E96F(Code_Near_Jump)
  FFF2E973  6605              mov.l   #0, r5
loc_FFF2E975:
  ; XREF IN: 0xFFF2E972(Code_Near_Jump)
  FFF2E975  80ED              mov.b   r5, 3[r6]
  FFF2E977  EFA5              mov.l   r10, r5
  FFF2E979  FB221BBE0000      mov.l   #byte_BE1B, r2  ; XREF OUT: 0x0000BE1B:byte_BE1B
  FFF2E97F  751546            mul     #46h, r5 ; 'F'
  FFF2E982  716104            add     #4, r6, r1
  FFF2E985  4B52              add     r5, r2
  FFF2E987  754346            mov.l   #46h, r3 ; 'F'
  FFF2E98A  7F8F              smovf
  FFF2E98C  71614A            add     #4Ah, r6, r1 ; 'J'
  FFF2E98F  059285FF          bsr.a   sub_FFF26F21  ; XREF OUT: 0xFFF26F21:sub_FFF26F21
  FFF2E993  38C702            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2E996:
  ; XREF IN: 0xFFF2E888(Code_Near_Jump)
  FFF2E996  EFA5              mov.l   r10, r5
  FFF2E998  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E99E  75154E            mul     #4Eh, r5 ; 'N'
  FFF2E9A1  4B54              add     r5, r4
  FFF2E9A3  B885              movu.w  10h+var_C[sp], r5
  FFF2E9A5  72441201          add     #112h, r4, r4
  FFF2E9A9  4BA5              add     r10, r5
  FFF2E9AB  715531            add     #31h, r5, r5 ; '1'
  FFF2E9AE  F8495452          mov.w   #5254h, [r4]
  FFF2E9B2  80C5              mov.b   r5, 2[r4]
  FFF2E9B4  EFA5              mov.l   r10, r5
  FFF2E9B6  751546            mul     #46h, r5 ; 'F'
  FFF2E9B9  06890503          add     10h+var_4[sp].l, r5
  FFF2E9BD  FB228ED10000      mov.l   #byte_D18E, r2  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF2E9C3  3C433A            mov.b   #3Ah, 3[r4] ; ':'
  FFF2E9C6  714104            add     #4, r4, r1
  FFF2E9C9  4B52              add     r5, r2
  FFF2E9CB  754346            mov.l   #46h, r3 ; 'F'
  FFF2E9CE  7F8F              smovf
  FFF2E9D0  388A02            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2E9D3:
  ; XREF IN: 0xFFF2E88E(Code_Near_Jump)
  FFF2E9D3  EFA4              mov.l   r10, r4
  FFF2E9D5  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2E9DB  75144E            mul     #4Eh, r4 ; 'N'
  FFF2E9DE  4B45              add     r4, r5
  FFF2E9E0  72561201          add     #112h, r5, r6
  FFF2E9E4  F86464            mov.b   #64h, [r6] ; 'd'
  FFF2E9E7  FB8222340000      mov.l   #byte_3422, r8  ; XREF OUT: 0x00003422:byte_3422
  FFF2E9ED  5C85              movu.w  [r8], r5
  FFF2E9EF  716101            add     #1, r6, r1
  FFF2E9F2  4BA5              add     r10, r5
  FFF2E9F4  806D              mov.b   r5, 1[r6]
  FFF2E9F6  EF12              mov.l   r1, r2
  FFF2E9F8  6613              mov.l   #1, r3
  FFF2E9FA  059A57FE          bsr.a   sub_FFF14194  ; XREF OUT: 0xFFF14194:sub_FFF14194
  FFF2E9FE  EF61              mov.l   r6, r1
  FFF2EA00  66F4              mov.l   #0Fh, r4
  FFF2EA02  754330            mov.l   #30h, r3 ; '0'
  FFF2EA05  6632              mov.l   #3, r2
  FFF2EA07  054C96FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2EA0B  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF2EA0E  5C85              movu.w  [r8], r5
  FFF2EA10  6236              add     #3, r6
  FFF2EA12  4BA5              add     r10, r5
  FFF2EA14  FB2237BF0000      mov.l   #byte_BF37, r2  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF2EA1A  751518            mul     #18h, r5
  FFF2EA1D  EF61              mov.l   r6, r1
  FFF2EA1F  4B52              add     r5, r2
  FFF2EA21  754318            mov.l   #18h, r3
  FFF2EA24  7F8F              smovf
  FFF2EA26  EF61              mov.l   r6, r1
  FFF2EA28  66F4              mov.l   #0Fh, r4
  FFF2EA2A  754330            mov.l   #30h, r3 ; '0'
  FFF2EA2D  754218            mov.l   #18h, r2
  FFF2EA30  38E101            bra.w   loc_FFF2EC11  ; XREF OUT: 0xFFF2EC11:loc_FFF2EC11
loc_FFF2EA33:
  ; XREF IN: 0xFFF2E894(Code_Near_Jump)
  FFF2EA33  FBE2AAC30000      mov.l   #byte_C3AA, r14  ; XREF OUT: 0x0000C3AA:byte_C3AA
  FFF2EA39  58E3              movu.b  [r14], r3
  FFF2EA3B  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2EA41  FDC135            shll    #1, r3, r5
  FFF2EA44  4B54              add     r5, r4
  FFF2EA46  C44803            mov.b   [r4], 3[r8]
  FFF2EA49  C5480104          mov.b   1[r4], 4[r8]
  FFF2EA4D  380D02            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EA50:
  ; XREF IN: 0xFFF2E89A(Code_Near_Jump)
  FFF2EA50  EFA5              mov.l   r10, r5
  FFF2EA52  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EA55  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EA5B  4B54              add     r5, r4
  FFF2EA5D  72431201          add     #112h, r4, r3
  FFF2EA61  713101            add     #1, r3, r1
  FFF2EA64  754246            mov.l   #46h, r2 ; 'F'
  FFF2EA67  EFF4              mov.l   r15, r4
  FFF2EA69  39813F            bsr.w   sub_FFF329EA  ; XREF OUT: 0xFFF329EA:sub_FFF329EA
  FFF2EA6C  38EE01            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EA6F:
  ; XREF IN: 0xFFF2E89F(Code_Near_Jump)
  FFF2EA6F  EFA4              mov.l   r10, r4
  FFF2EA71  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EA77  75144E            mul     #4Eh, r4 ; 'N'
  FFF2EA7A  4B45              add     r4, r5
  FFF2EA7C  72581201          add     #112h, r5, r8
  FFF2EA80  EF81              mov.l   r8, r1
  FFF2EA82  FB22E4E9F9FF      mov.l   #aMy_0, r2; "MY:"  ; XREF OUT: 0xFFF9E9E4:aMy_0
  FFF2EA88  6633              mov.l   #3, r3
  FFF2EA8A  7F8F              smovf
  FFF2EA8C  FBE297C70000      mov.l   #byte_C797, r14  ; XREF OUT: 0x0000C797:byte_C797
  FFF2EA92  59E201            movu.b  1[r14], r2
  FFF2EA95  718103            add     #3, r8, r1
  FFF2EA98  05F0F901          bsr.a   sub_FFF4E488  ; XREF OUT: 0xFFF4E488:sub_FFF4E488
  FFF2EA9C  71860C            add     #0Ch, r8, r6
  FFF2EA9F  71850B            add     #0Bh, r8, r5
  FFF2EAA2  6643              mov.l   #4, r3
  FFF2EAA4  4756              cmp     r5, r6
  FFF2EAA6  2A0A              bgt.b   loc_FFF2EAB0  ; XREF OUT: 0xFFF2EAB0:loc_FFF2EAB0
  FFF2EAA8  EF61              mov.l   r6, r1
  FFF2EAAA  EF52              mov.l   r5, r2
  FFF2EAAC  7F8F              smovf
  FFF2EAAE  2E0E              bra.b   loc_FFF2EABC  ; XREF OUT: 0xFFF2EABC:loc_FFF2EABC
loc_FFF2EAB0:
  ; XREF IN: 0xFFF2EAA6(Code_Near_Jump)
  FFF2EAB0  FF2163            add     r6, r3, r1
  FFF2EAB3  FF2253            add     r5, r3, r2
  FFF2EAB6  6011              sub     #1, r1
  FFF2EAB8  6012              sub     #1, r2
  FFF2EABA  7F8B              smovb
loc_FFF2EABC:
  ; XREF IN: 0xFFF2EAAE(Code_Near_Jump)
  FFF2EABC  EF61              mov.l   r6, r1
  FFF2EABE  6643              mov.l   #4, r3
  FFF2EAC0  EF72              mov.l   r7, r2
  FFF2EAC2  0539CB04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2EAC6  6101              cmp     #0, r1
  FFF2EAC8  3A9201            beq.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
  FFF2EACB  F9840B2F          mov.b   #2Fh, 0Bh[r8] ; '/'
  FFF2EACF  388B01            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EAD2:
  ; XREF IN: 0xFFF2E8A4(Code_Near_Jump)
  FFF2EAD2  EFA4              mov.l   r10, r4
  FFF2EAD4  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EADA  75144E            mul     #4Eh, r4 ; 'N'
  FFF2EADD  4B45              add     r4, r5
  FFF2EADF  72561201          add     #112h, r5, r6
  FFF2EAE3  FB2270090000      mov.l   #byte_970, r2  ; XREF OUT: 0x00000970:byte_970
  FFF2EAE9  EF61              mov.l   r6, r1
  FFF2EAEB  4BC2              add     r12, r2
  FFF2EAED  6633              mov.l   #3, r3
  FFF2EAEF  7F8F              smovf
  FFF2EAF1  EFA5              mov.l   r10, r5
  FFF2EAF3  FB224C090000      mov.l   #byte_94C, r2  ; XREF OUT: 0x0000094C:byte_94C
  FFF2EAF9  6395              mul     #9, r5
  FFF2EAFB  716115            add     #15h, r6, r1
  FFF2EAFE  4B52              add     r5, r2
  FFF2EB00  6693              mov.l   #9, r3
  FFF2EB02  7F8F              smovf
  FFF2EB04  EFA5              mov.l   r10, r5
  FFF2EB06  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EB0C  751512            mul     #12h, r5
  FFF2EB0F  716103            add     #3, r6, r1
  FFF2EB12  4B52              add     r5, r2
  FFF2EB14  754312            mov.l   #12h, r3
  FFF2EB17  7F8F              smovf
  FFF2EB19  384101            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EB1C:
  ; XREF IN: 0xFFF2E8A9(Code_Near_Jump)
  FFF2EB1C  EFA5              mov.l   r10, r5
  FFF2EB1E  FB62F0B10000      mov.l   #byte_B1F0, r6  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EB24  751519            mul     #19h, r5
  FFF2EB27  4B56              add     r5, r6
  FFF2EB29  FBE297C70000      mov.l   #byte_C797, r14  ; XREF OUT: 0x0000C797:byte_C797
  FFF2EB2F  716633            add     #33h, r6, r6 ; '3'
  FFF2EB32  59E201            movu.b  1[r14], r2
  FFF2EB35  EF61              mov.l   r6, r1
  FFF2EB37  0551F901          bsr.a   sub_FFF4E488  ; XREF OUT: 0xFFF4E488:sub_FFF4E488
  FFF2EB3B  716509            add     #9, r6, r5
  FFF2EB3E  716408            add     #8, r6, r4
  FFF2EB41  6643              mov.l   #4, r3
  FFF2EB43  4745              cmp     r4, r5
  FFF2EB45  2A0A              bgt.b   loc_FFF2EB4F  ; XREF OUT: 0xFFF2EB4F:loc_FFF2EB4F
  FFF2EB47  EF51              mov.l   r5, r1
  FFF2EB49  EF42              mov.l   r4, r2
  FFF2EB4B  7F8F              smovf
  FFF2EB4D  2E0E              bra.b   loc_FFF2EB5B  ; XREF OUT: 0xFFF2EB5B:loc_FFF2EB5B
loc_FFF2EB4F:
  ; XREF IN: 0xFFF2EB45(Code_Near_Jump)
  FFF2EB4F  FF2153            add     r5, r3, r1
  FFF2EB52  FF2243            add     r4, r3, r2
  FFF2EB55  6011              sub     #1, r1
  FFF2EB57  6012              sub     #1, r2
  FFF2EB59  7F8B              smovb
loc_FFF2EB5B:
  ; XREF IN: 0xFFF2EB4D(Code_Near_Jump)
  FFF2EB5B  716109            add     #9, r6, r1
  FFF2EB5E  6643              mov.l   #4, r3
  FFF2EB60  EF72              mov.l   r7, r2
  FFF2EB62  0599CA04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2EB66  6101              cmp     #0, r1
  FFF2EB68  3AF200            beq.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
  FFF2EB6B  3C682F            mov.b   #2Fh, 8[r6] ; '/'
  FFF2EB6E  38EC00            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EB71:
  ; XREF IN: 0xFFF2E8AE(Code_Near_Jump)
  FFF2EB71  EFA4              mov.l   r10, r4
  FFF2EB73  FBE297C70000      mov.l   #byte_C797, r14  ; XREF OUT: 0x0000C797:byte_C797
  FFF2EB79  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EB7F  751419            mul     #19h, r4
  FFF2EB82  58E2              movu.b  [r14], r2
  FFF2EB84  4B45              add     r4, r5
  FFF2EB86  715133            add     #33h, r5, r1 ; '3'
  FFF2EB89  6102              cmp     #0, r2
  FFF2EB8B  2110              bne.b   loc_FFF2EB9B  ; XREF OUT: 0xFFF2EB9B:loc_FFF2EB9B
  FFF2EB8D  FB22EDE9F9FF      mov.l   #aOff, r2; "OFF                 "  ; XREF OUT: 0xFFF9E9ED:aOff
  FFF2EB93  754314            mov.l   #14h, r3
  FFF2EB96  7F8F              smovf
  FFF2EB98  38C200            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EB9B:
  ; XREF IN: 0xFFF2EB8B(Code_Near_Jump)
  FFF2EB9B  0573F301          bsr.a   sub_FFF4DF0E  ; XREF OUT: 0xFFF4DF0E:sub_FFF4DF0E
  FFF2EB9F  38BB00            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EBA2:
  ; XREF IN: 0xFFF2E8B4(Code_Near_Jump)
  FFF2EBA2  EFA5              mov.l   r10, r5
  FFF2EBA4  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EBAA  751519            mul     #19h, r5
  FFF2EBAD  4B51              add     r5, r1
  FFF2EBAF  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EBB5  FDC4A5            shll    #4, r10, r5
  FFF2EBB8  711133            add     #33h, r1, r1 ; '3'
  FFF2EBBB  4B52              add     r5, r2
  FFF2EBBD  754310            mov.l   #10h, r3
  FFF2EBC0  7F8F              smovf
  FFF2EBC2  389800            bra.w   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EBC5:
  ; XREF IN: 0xFFF2E8BA(Code_Near_Jump)
  FFF2EBC5  EFA5              mov.l   r10, r5
  FFF2EBC7  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EBCD  751519            mul     #19h, r5
  FFF2EBD0  4B51              add     r5, r1
  FFF2EBD2  FB2244090000      mov.l   #byte_944, r2  ; XREF OUT: 0x00000944:byte_944
  FFF2EBD8  FDC3A5            shll    #3, r10, r5
  FFF2EBDB  711133            add     #33h, r1, r1 ; '3'
  FFF2EBDE  4B52              add     r5, r2
  FFF2EBE0  6683              mov.l   #8, r3
  FFF2EBE2  7F8F              smovf
  FFF2EBE4  2E76              bra.b   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EBE6:
  ; XREF IN: 0xFFF2E8C0(Code_Near_Jump)
  FFF2EBE6  EFA5              mov.l   r10, r5
  FFF2EBE8  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EBEE  751519            mul     #19h, r5
  FFF2EBF1  4B54              add     r5, r4
  FFF2EBF3  EFA5              mov.l   r10, r5
  FFF2EBF5  FB2275090000      mov.l   #byte_975, r2  ; XREF OUT: 0x00000975:byte_975
  FFF2EBFB  63C5              mul     #0Ch, r5
  FFF2EBFD  714133            add     #33h, r4, r1 ; '3'
  FFF2EC00  4B52              add     r5, r2
  FFF2EC02  66C3              mov.l   #0Ch, r3
  FFF2EC04  EF16              mov.l   r1, r6
  FFF2EC06  7F8F              smovf
  FFF2EC08  6644              mov.l   #4, r4
  FFF2EC0A  EF61              mov.l   r6, r1
  FFF2EC0C  754320            mov.l   #20h, r3 ; ' '
  FFF2EC0F  66C2              mov.l   #0Ch, r2
loc_FFF2EC11:
  ; XREF IN: 0xFFF2EA30(Code_Near_Jump)
  FFF2EC11  054294FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2EC15  2E45              bra.b   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EC17:
  ; XREF IN: 0xFFF2E8C6(Code_Near_Jump)
  FFF2EC17  EFA5              mov.l   r10, r5
  FFF2EC19  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EC1F  751519            mul     #19h, r5
  FFF2EC22  4B51              add     r5, r1
  FFF2EC24  EFA5              mov.l   r10, r5
  FFF2EC26  FB22A5090000      mov.l   #byte_9A5, r2  ; XREF OUT: 0x000009A5:byte_9A5
  FFF2EC2C  63B5              mul     #0Bh, r5
  FFF2EC2E  711133            add     #33h, r1, r1 ; '3'
  FFF2EC31  4B52              add     r5, r2
  FFF2EC33  66B3              mov.l   #0Bh, r3
  FFF2EC35  7F8F              smovf
  FFF2EC37  2E23              bra.b   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EC39:
  ; XREF IN: 0xFFF2E8CC(Code_Near_Jump)
  FFF2EC39  EFA5              mov.l   r10, r5
  FFF2EC3B  FB12F0B10000      mov.l   #byte_B1F0, r1  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EC41  751519            mul     #19h, r5
  FFF2EC44  4B51              add     r5, r1
  FFF2EC46  711133            add     #33h, r1, r1 ; '3'
  FFF2EC49  FB22D1090000      mov.l   #byte_9D1, r2  ; XREF OUT: 0x000009D1:byte_9D1
  FFF2EC4F  6683              mov.l   #8, r3
  FFF2EC51  7F8F              smovf
  FFF2EC53  0F                bra.s   loc_FFF2EC5A  ; XREF OUT: 0xFFF2EC5A:loc_FFF2EC5A
loc_FFF2EC54:
  ; XREF IN: 0xFFF2E8D2(Code_Near_Jump)
  FFF2EC54  718103            add     #3, r8, r1
  FFF2EC57  394007            bsr.w   sub_FFF2F397  ; XREF OUT: 0xFFF2F397:sub_FFF2F397
loc_FFF2EC5A:
  ; XREF IN: 0xFFF2E868(Code_Near_Jump), 0xFFF2E8D5(Code_Near_Jump), 0xFFF2E947(Code_Near_Jump), 0xFFF2E993(Code_Near_Jump), 0xFFF2E9D0(Code_Near_Jump), 0xFFF2EA4D(Code_Near_Jump), 0xFFF2EA6C(Code_Near_Jump), 0xFFF2EAC8(Code_Near_Jump), ... (+11)
  FFF2EC5A  5895              movu.b  [r9], r5
  FFF2EC5C  6135              cmp     #3, r5
  FFF2EC5E  3BA606            bne.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2EC61  5CB5              movu.w  [r11], r5
  FFF2EC63  FB32F4FAF7FF      mov.l   #unk_FFF7FAF4, r3  ; XREF OUT: 0xFFF7FAF4:unk_FFF7FAF4
  FFF2EC69  63C5              mul     #0Ch, r5
  FFF2EC6B  FEC534            movu.b  [r5, r3], r4
  FFF2EC6E  6174              cmp     #7, r4
  FFF2EC70  205A              beq.b   loc_FFF2ECCA  ; XREF OUT: 0xFFF2ECCA:loc_FFF2ECCA
  FFF2EC72  6194              cmp     #9, r4
  FFF2EC74  3A3001            beq.w   loc_FFF2EDA4  ; XREF OUT: 0xFFF2EDA4:loc_FFF2EDA4
  FFF2EC77  755423            cmp     #23h, r4 ; '#'
  FFF2EC7A  3A7701            beq.w   loc_FFF2EDF1  ; XREF OUT: 0xFFF2EDF1:loc_FFF2EDF1
  FFF2EC7D  61E4              cmp     #0Eh, r4
  FFF2EC7F  3AD401            beq.w   loc_FFF2EE53  ; XREF OUT: 0xFFF2EE53:loc_FFF2EE53
  FFF2EC82  61B4              cmp     #0Bh, r4
  FFF2EC84  3A1902            beq.w   loc_FFF2EE9D  ; XREF OUT: 0xFFF2EE9D:loc_FFF2EE9D
  FFF2EC87  75541A            cmp     #1Ah, r4
  FFF2EC8A  3A7F02            beq.w   loc_FFF2EF09  ; XREF OUT: 0xFFF2EF09:loc_FFF2EF09
  FFF2EC8D  75541D            cmp     #1Dh, r4
  FFF2EC90  3A8F02            beq.w   loc_FFF2EF1F  ; XREF OUT: 0xFFF2EF1F:loc_FFF2EF1F
  FFF2EC93  61D4              cmp     #0Dh, r4
  FFF2EC95  3AB902            beq.w   loc_FFF2EF4E  ; XREF OUT: 0xFFF2EF4E:loc_FFF2EF4E
  FFF2EC98  6184              cmp     #8, r4
  FFF2EC9A  3AEE02            beq.w   loc_FFF2EF88  ; XREF OUT: 0xFFF2EF88:loc_FFF2EF88
  FFF2EC9D  755421            cmp     #21h, r4 ; '!'
  FFF2ECA0  3A6903            beq.w   loc_FFF2F009  ; XREF OUT: 0xFFF2F009:loc_FFF2F009
  FFF2ECA3  75541E            cmp     #1Eh, r4
  FFF2ECA6  3ACC03            beq.w   loc_FFF2F072  ; XREF OUT: 0xFFF2F072:loc_FFF2F072
  FFF2ECA9  75541F            cmp     #1Fh, r4
  FFF2ECAC  3A0304            beq.w   loc_FFF2F0AF  ; XREF OUT: 0xFFF2F0AF:loc_FFF2F0AF
  FFF2ECAF  755420            cmp     #20h, r4 ; ' '
  FFF2ECB2  3A5504            beq.w   loc_FFF2F107  ; XREF OUT: 0xFFF2F107:loc_FFF2F107
  FFF2ECB5  755426            cmp     #26h, r4 ; '&'
  FFF2ECB8  3A3F05            beq.w   loc_FFF2F1F7  ; XREF OUT: 0xFFF2F1F7:loc_FFF2F1F7
  FFF2ECBB  755427            cmp     #27h, r4 ; '''
  FFF2ECBE  3AB205            beq.w   loc_FFF2F270  ; XREF OUT: 0xFFF2F270:loc_FFF2F270
  FFF2ECC1  755429            cmp     #29h, r4 ; ')'
  FFF2ECC4  3AF105            beq.w   loc_FFF2F2B5  ; XREF OUT: 0xFFF2F2B5:loc_FFF2F2B5
  FFF2ECC7  383D06            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2ECCA:
  ; XREF IN: 0xFFF2EC70(Code_Near_Jump)
  FFF2ECCA  EFA5              mov.l   r10, r5
  FFF2ECCC  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2ECD2  75154E            mul     #4Eh, r5 ; 'N'
  FFF2ECD5  4B54              add     r5, r4
  FFF2ECD7  72481201          add     #112h, r4, r8
  FFF2ECDB  718902            add     #2, r8, r9
  FFF2ECDE  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2ECE4  FDC4A5            shll    #4, r10, r5
  FFF2ECE7  EF91              mov.l   r9, r1
  FFF2ECE9  4B52              add     r5, r2
  FFF2ECEB  754310            mov.l   #10h, r3
  FFF2ECEE  7F8F              smovf
  FFF2ECF0  FDC3A6            shll    #3, r10, r6
  FFF2ECF3  FB2244090000      mov.l   #byte_944, r2  ; XREF OUT: 0x00000944:byte_944
  FFF2ECF9  718112            add     #12h, r8, r1
  FFF2ECFC  4B62              add     r6, r2
  FFF2ECFE  6683              mov.l   #8, r3
  FFF2ED00  7F8F              smovf
  FFF2ED02  FB2278090000      mov.l   #byte_978, r2  ; XREF OUT: 0x00000978:byte_978
  FFF2ED08  71811A            add     #1Ah, r8, r1
  FFF2ED0B  4B62              add     r6, r2
  FFF2ED0D  6683              mov.l   #8, r3
  FFF2ED0F  7F8F              smovf
  FFF2ED11  FB4274090000      mov.l   #byte_974, r4  ; XREF OUT: 0x00000974:byte_974
  FFF2ED17  FECA45            movu.b  [r10, r4], r5
  FFF2ED1A  6105              cmp     #0, r5
  FFF2ED1C  16                beq.s   loc_FFF2ED22  ; XREF OUT: 0xFFF2ED22:loc_FFF2ED22
  FFF2ED1D  F9842D00          mov.b   #0, 2Dh[r8]
  FFF2ED21  0D                bra.s   loc_FFF2ED26  ; XREF OUT: 0xFFF2ED26:loc_FFF2ED26
loc_FFF2ED22:
  ; XREF IN: 0xFFF2ED1C(Code_Near_Jump)
  FFF2ED22  F9842D01          mov.b   #1, 2Dh[r8]
loc_FFF2ED26:
  ; XREF IN: 0xFFF2ED21(Code_Near_Jump)
  FFF2ED26  F9840100          mov.b   #0, 1[r8]
  FFF2ED2A  FB5264090000      mov.l   #byte_964, r5  ; XREF OUT: 0x00000964:byte_964
  FFF2ED30  FE6A52            mov.l   [r10, r5], r2
  FFF2ED33  6102              cmp     #0, r2
  FFF2ED35  2052              beq.b   loc_FFF2ED87  ; XREF OUT: 0xFFF2ED87:loc_FFF2ED87
  FFF2ED37  6040              sub     #4, sp
  FFF2ED39  718622            add     #22h, r8, r6 ; '"'
  FFF2ED3C  F80401            mov.b   #1, 14h+var_14[sp]
  FFF2ED3F  EF61              mov.l   r6, r1
  FFF2ED41  6614              mov.l   #1, r4
  FFF2ED43  6603              mov.l   #0, r3
  FFF2ED45  059564FF          bsr.a   sub_FFF251DA  ; XREF OUT: 0xFFF251DA:sub_FFF251DA
  FFF2ED49  6240              add     #4, sp
  FFF2ED4B  EF61              mov.l   r6, r1
  FFF2ED4D  6644              mov.l   #4, r4
  FFF2ED4F  754320            mov.l   #20h, r3 ; ' '
  FFF2ED52  66B2              mov.l   #0Bh, r2
  FFF2ED54  05FF92FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2ED58  F9840101          mov.b   #1, 1[r8]
  FFF2ED5C  39C5D0            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2ED5F  EF13              mov.l   r1, r3
  FFF2ED61  EF91              mov.l   r9, r1
  FFF2ED63  754210            mov.l   #10h, r2
  FFF2ED66  0521C6FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2ED6A  6101              cmp     #0, r1
  FFF2ED6C  2015              beq.b   loc_FFF2ED81  ; XREF OUT: 0xFFF2ED81:loc_FFF2ED81
  FFF2ED6E  F88400            mov.b   #0, [r8]
  FFF2ED71  EF61              mov.l   r6, r1
  FFF2ED73  6694              mov.l   #9, r4
  FFF2ED75  75432E            mov.l   #2Eh, r3 ; '.'
  FFF2ED78  66B2              mov.l   #0Bh, r2
  FFF2ED7A  05D992FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2ED7E  388605            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2ED81:
  ; XREF IN: 0xFFF2ED6C(Code_Near_Jump)
  FFF2ED81  F88402            mov.b   #2, [r8]
  FFF2ED84  388005            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2ED87:
  ; XREF IN: 0xFFF2ED35(Code_Near_Jump)
  FFF2ED87  399AD0            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2ED8A  EF13              mov.l   r1, r3
  FFF2ED8C  EF91              mov.l   r9, r1
  FFF2ED8E  754210            mov.l   #10h, r2
  FFF2ED91  05F6C5FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2ED95  6101              cmp     #0, r1
  FFF2ED97  1F                bne.s   loc_FFF2ED9E  ; XREF OUT: 0xFFF2ED9E:loc_FFF2ED9E
  FFF2ED98  F88401            mov.b   #1, [r8]
  FFF2ED9B  386905            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2ED9E:
  ; XREF IN: 0xFFF2ED97(Code_Near_Jump)
  FFF2ED9E  F88400            mov.b   #0, [r8]
  FFF2EDA1  386305            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EDA4:
  ; XREF IN: 0xFFF2EC74(Code_Near_Jump)
  FFF2EDA4  EFA5              mov.l   r10, r5
  FFF2EDA6  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EDAC  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EDAF  4B54              add     r5, r4
  FFF2EDB1  72481201          add     #112h, r4, r8
  FFF2EDB5  718601            add     #1, r8, r6
  FFF2EDB8  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EDBE  FDC4A5            shll    #4, r10, r5
  FFF2EDC1  EF61              mov.l   r6, r1
  FFF2EDC3  4B52              add     r5, r2
  FFF2EDC5  754310            mov.l   #10h, r3
  FFF2EDC8  7F8F              smovf
  FFF2EDCA  FB2244090000      mov.l   #byte_944, r2  ; XREF OUT: 0x00000944:byte_944
  FFF2EDD0  6C3A              shll    #3, r10
  FFF2EDD2  718111            add     #11h, r8, r1
  FFF2EDD5  4BA2              add     r10, r2
  FFF2EDD7  6683              mov.l   #8, r3
  FFF2EDD9  7F8F              smovf
  FFF2EDDB  3946D0            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2EDDE  EF13              mov.l   r1, r3
  FFF2EDE0  EF61              mov.l   r6, r1
  FFF2EDE2  754210            mov.l   #10h, r2
  FFF2EDE5  05A2C5FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2EDE9  6101              cmp     #0, r1
  FFF2EDEB  FCD080            sceq.b  [r8]
  FFF2EDEE  381605            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EDF1:
  ; XREF IN: 0xFFF2EC7A(Code_Near_Jump)
  FFF2EDF1  EFA4              mov.l   r10, r4
  FFF2EDF3  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EDF9  75144E            mul     #4Eh, r4 ; 'N'
  FFF2EDFC  4B45              add     r4, r5
  FFF2EDFE  72581201          add     #112h, r5, r8
  FFF2EE02  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EE08  FDC4A5            shll    #4, r10, r5
  FFF2EE0B  4B52              add     r5, r2
  FFF2EE0D  5825              movu.b  [r2], r5
  FFF2EE0F  7555FF            cmp     #-1, r5
  FFF2EE12  3AF204            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2EE15  718601            add     #1, r8, r6
  FFF2EE18  EF61              mov.l   r6, r1
  FFF2EE1A  754310            mov.l   #10h, r3
  FFF2EE1D  7F8F              smovf
  FFF2EE1F  FB2244090000      mov.l   #byte_944, r2  ; XREF OUT: 0x00000944:byte_944
  FFF2EE25  FDC3A5            shll    #3, r10, r5
  FFF2EE28  718111            add     #11h, r8, r1
  FFF2EE2B  4B52              add     r5, r2
  FFF2EE2D  6683              mov.l   #8, r3
  FFF2EE2F  7F8F              smovf
  FFF2EE31  FB4264090000      mov.l   #byte_964, r4  ; XREF OUT: 0x00000964:byte_964
  FFF2EE37  FECA45            movu.b  [r10, r4], r5
  FFF2EE3A  C78519            mov.b   r5, 19h[r8]
  FFF2EE3D  39E4CF            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2EE40  EF13              mov.l   r1, r3
  FFF2EE42  EF61              mov.l   r6, r1
  FFF2EE44  754210            mov.l   #10h, r2
  FFF2EE47  0540C5FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2EE4B  6101              cmp     #0, r1
  FFF2EE4D  FCD080            sceq.b  [r8]
  FFF2EE50  38B404            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EE53:
  ; XREF IN: 0xFFF2EC7F(Code_Near_Jump)
  FFF2EE53  EFA5              mov.l   r10, r5
  FFF2EE55  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EE5B  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EE5E  4B54              add     r5, r4
  FFF2EE60  72461201          add     #112h, r4, r6
  FFF2EE64  FB2270090000      mov.l   #byte_970, r2  ; XREF OUT: 0x00000970:byte_970
  FFF2EE6A  EF61              mov.l   r6, r1
  FFF2EE6C  4BC2              add     r12, r2
  FFF2EE6E  6633              mov.l   #3, r3
  FFF2EE70  7F8F              smovf
  FFF2EE72  EFA5              mov.l   r10, r5
  FFF2EE74  FB224C090000      mov.l   #byte_94C, r2  ; XREF OUT: 0x0000094C:byte_94C
  FFF2EE7A  6395              mul     #9, r5
  FFF2EE7C  716115            add     #15h, r6, r1
  FFF2EE7F  4B52              add     r5, r2
  FFF2EE81  6693              mov.l   #9, r3
  FFF2EE83  7F8F              smovf
  FFF2EE85  EFA5              mov.l   r10, r5
  FFF2EE87  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EE8D  751512            mul     #12h, r5
  FFF2EE90  716103            add     #3, r6, r1
  FFF2EE93  4B52              add     r5, r2
  FFF2EE95  754312            mov.l   #12h, r3
  FFF2EE98  7F8F              smovf
  FFF2EE9A  386A04            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EE9D:
  ; XREF IN: 0xFFF2EC84(Code_Near_Jump)
  FFF2EE9D  EFA5              mov.l   r10, r5
  FFF2EE9F  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EEA5  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EEA8  4B54              add     r5, r4
  FFF2EEAA  72481201          add     #112h, r4, r8
  FFF2EEAE  FB42FC080000      mov.l   #byte_8FC, r4  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2EEB4  FEDA45            movu.w  [r10, r4], r5
  FFF2EEB7  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EEBD  715531            add     #31h, r5, r5 ; '1'
  FFF2EEC0  C385              mov.b   r5, [r8]
  FFF2EEC2  EFA5              mov.l   r10, r5
  FFF2EEC4  63C5              mul     #0Ch, r5
  FFF2EEC6  F984013A          mov.b   #3Ah, 1[r8] ; ':'
  FFF2EECA  718102            add     #2, r8, r1
  FFF2EECD  4B52              add     r5, r2
  FFF2EECF  66D3              mov.l   #0Dh, r3
  FFF2EED1  7F8F              smovf
  FFF2EED3  71860B            add     #0Bh, r8, r6
  FFF2EED6  71840A            add     #0Ah, r8, r4
  FFF2EED9  6643              mov.l   #4, r3
  FFF2EEDB  4746              cmp     r4, r6
  FFF2EEDD  2A0A              bgt.b   loc_FFF2EEE7  ; XREF OUT: 0xFFF2EEE7:loc_FFF2EEE7
  FFF2EEDF  EF61              mov.l   r6, r1
  FFF2EEE1  EF42              mov.l   r4, r2
  FFF2EEE3  7F8F              smovf
  FFF2EEE5  2E0E              bra.b   loc_FFF2EEF3  ; XREF OUT: 0xFFF2EEF3:loc_FFF2EEF3
loc_FFF2EEE7:
  ; XREF IN: 0xFFF2EEDD(Code_Near_Jump)
  FFF2EEE7  FF2163            add     r6, r3, r1
  FFF2EEEA  FF2243            add     r4, r3, r2
  FFF2EEED  6011              sub     #1, r1
  FFF2EEEF  6012              sub     #1, r2
  FFF2EEF1  7F8B              smovb
loc_FFF2EEF3:
  ; XREF IN: 0xFFF2EEE5(Code_Near_Jump)
  FFF2EEF3  EF61              mov.l   r6, r1
  FFF2EEF5  6643              mov.l   #4, r3
  FFF2EEF7  EF72              mov.l   r7, r2
  FFF2EEF9  0502C704          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2EEFD  6101              cmp     #0, r1
  FFF2EEFF  3A0504            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2EF02  F9840A2F          mov.b   #2Fh, 0Ah[r8] ; '/'
  FFF2EF06  38FE03            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EF09:
  ; XREF IN: 0xFFF2EC8A(Code_Near_Jump)
  FFF2EF09  FB6222340000      mov.l   #byte_3422, r6  ; XREF OUT: 0x00003422:byte_3422
  FFF2EF0F  5C65              movu.w  [r6], r5
  FFF2EF11  EFA2              mov.l   r10, r2
  FFF2EF13  FF215D            add     r5, r13, r1
  FFF2EF16  5B11              movu.b  r1, r1
  FFF2EF18  051F83FF          bsr.a   sub_FFF27237  ; XREF OUT: 0xFFF27237:sub_FFF27237
  FFF2EF1C  38E803            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EF1F:
  ; XREF IN: 0xFFF2EC90(Code_Near_Jump)
  FFF2EF1F  EFA4              mov.l   r10, r4
  FFF2EF21  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EF27  75144E            mul     #4Eh, r4 ; 'N'
  FFF2EF2A  4B45              add     r4, r5
  FFF2EF2C  71A431            add     #31h, r10, r4 ; '1'
  FFF2EF2F  CB541201          mov.b   r4, 112h[r5]
  FFF2EF33  FB42ABC30000      mov.l   #byte_C3AB, r4  ; XREF OUT: 0x0000C3AB:byte_C3AB
  FFF2EF39  6C1A              shll    #1, r10
  FFF2EF3B  FA5413013A        mov.b   #3Ah, 113h[r5] ; ':'
  FFF2EF40  4BA4              add     r10, r4
  FFF2EF42  C8451401          mov.b   [r4], 114h[r5]
  FFF2EF46  C945011501        mov.b   1[r4], 115h[r5]
  FFF2EF4B  38B903            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EF4E:
  ; XREF IN: 0xFFF2EC95(Code_Near_Jump)
  FFF2EF4E  EFA5              mov.l   r10, r5
  FFF2EF50  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EF56  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EF59  FB32FC080000      mov.l   #byte_8FC, r3  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2EF5F  4B54              add     r5, r4
  FFF2EF61  FEDA35            movu.w  [r10, r3], r5
  FFF2EF64  72441201          add     #112h, r4, r4
  FFF2EF68  715530            add     #30h, r5, r5 ; '0'
  FFF2EF6B  C345              mov.b   r5, [r4]
  FFF2EF6D  EFA5              mov.l   r10, r5
  FFF2EF6F  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2EF75  751514            mul     #14h, r5
  FFF2EF78  3C413A            mov.b   #3Ah, 1[r4] ; ':'
  FFF2EF7B  714102            add     #2, r4, r1
  FFF2EF7E  4B52              add     r5, r2
  FFF2EF80  754314            mov.l   #14h, r3
  FFF2EF83  7F8F              smovf
  FFF2EF85  387F03            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2EF88:
  ; XREF IN: 0xFFF2EC9A(Code_Near_Jump)
  FFF2EF88  EFA5              mov.l   r10, r5
  FFF2EF8A  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2EF90  75154E            mul     #4Eh, r5 ; 'N'
  FFF2EF93  4B54              add     r5, r4
  FFF2EF95  72481201          add     #112h, r4, r8
  FFF2EF99  3988CE            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2EF9C  FB6204090000      mov.l   #byte_904, r6  ; XREF OUT: 0x00000904:byte_904
  FFF2EFA2  FDC4A5            shll    #4, r10, r5
  FFF2EFA5  4B56              add     r5, r6
  FFF2EFA7  EF13              mov.l   r1, r3
  FFF2EFA9  EF61              mov.l   r6, r1
  FFF2EFAB  754210            mov.l   #10h, r2
  FFF2EFAE  05D9C3FE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF2EFB2  FDC3A9            shll    #3, r10, r9
  FFF2EFB5  6605              mov.l   #0, r5
  FFF2EFB7  6101              cmp     #0, r1
  FFF2EFB9  1B                bne.s   loc_FFF2EFBC  ; XREF OUT: 0xFFF2EFBC:loc_FFF2EFBC
  FFF2EFBA  6615              mov.l   #1, r5
loc_FFF2EFBC:
  ; XREF IN: 0xFFF2EFB9(Code_Near_Jump)
  FFF2EFBC  C385              mov.b   r5, [r8]
  FFF2EFBE  718101            add     #1, r8, r1
  FFF2EFC1  EF62              mov.l   r6, r2
  FFF2EFC3  754310            mov.l   #10h, r3
  FFF2EFC6  7F8F              smovf
  FFF2EFC8  FB2244090000      mov.l   #byte_944, r2  ; XREF OUT: 0x00000944:byte_944
  FFF2EFCE  718113            add     #13h, r8, r1
  FFF2EFD1  4B92              add     r9, r2
  FFF2EFD3  6683              mov.l   #8, r3
  FFF2EFD5  7F8F              smovf
  FFF2EFD7  F9842001          mov.b   #1, 20h[r8]
  FFF2EFDB  FB4264090000      mov.l   #byte_964, r4  ; XREF OUT: 0x00000964:byte_964
  FFF2EFE1  FECA45            movu.b  [r10, r4], r5
  FFF2EFE4  FB4268090000      mov.l   #byte_968, r4  ; XREF OUT: 0x00000968:byte_968
  FFF2EFEA  C78521            mov.b   r5, 21h[r8]
  FFF2EFED  FECA45            movu.b  [r10, r4], r5
  FFF2EFF0  FB226C090000      mov.l   #byte_96C, r2  ; XREF OUT: 0x0000096C:byte_96C
  FFF2EFF6  C78522            mov.b   r5, 22h[r8]
  FFF2EFF9  EFA5              mov.l   r10, r5
  FFF2EFFB  6355              mul     #5, r5
  FFF2EFFD  718123            add     #23h, r8, r1 ; '#'
  FFF2F000  4B52              add     r5, r2
  FFF2F002  6653              mov.l   #5, r3
  FFF2F004  7F8F              smovf
  FFF2F006  38FE02            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F009:
  ; XREF IN: 0xFFF2ECA0(Code_Near_Jump)
  FFF2F009  EFA4              mov.l   r10, r4
  FFF2F00B  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F011  75144E            mul     #4Eh, r4 ; 'N'
  FFF2F014  4B45              add     r4, r5
  FFF2F016  FB32FC080000      mov.l   #byte_8FC, r3  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2F01C  FDC1A4            shll    #1, r10, r4
  FFF2F01F  4B43              add     r4, r3
  FFF2F021  5C34              movu.w  [r3], r4
  FFF2F023  66A2              mov.l   #0Ah, r2
  FFF2F025  6214              add     #1, r4
  FFF2F027  5B43              movu.b  r4, r3
  FFF2F029  EF34              mov.l   r3, r4
  FFF2F02B  FC2324            div     r2, r4
  FFF2F02E  72551201          add     #112h, r5, r5
  FFF2F032  714430            add     #30h, r4, r4 ; '0'
  FFF2F035  C354              mov.b   r4, [r5]
  FFF2F037  EF34              mov.l   r3, r4
  FFF2F039  FC2324            div     r2, r4
  FFF2F03C  4F24              mul     r2, r4
  FFF2F03E  4343              sub     r4, r3
  FFF2F040  713330            add     #30h, r3, r3 ; '0'
  FFF2F043  805B              mov.b   r3, 1[r5]
  FFF2F045  3C523A            mov.b   #3Ah, 2[r5] ; ':'
  FFF2F048  5854              movu.b  [r5], r4
  FFF2F04A  755430            cmp     #30h, r4 ; '0'
  FFF2F04D  1C                bne.s   loc_FFF2F051  ; XREF OUT: 0xFFF2F051:loc_FFF2F051
  FFF2F04E  F85404            mov.b   #4, [r5]
loc_FFF2F051:
  ; XREF IN: 0xFFF2F04D(Code_Near_Jump)
  FFF2F051  B05C              movu.b  1[r5], r4
  FFF2F053  755430            cmp     #30h, r4 ; '0'
  FFF2F056  1C                bne.s   loc_FFF2F05A  ; XREF OUT: 0xFFF2F05A:loc_FFF2F05A
  FFF2F057  3C510F            mov.b   #0Fh, 1[r5]
loc_FFF2F05A:
  ; XREF IN: 0xFFF2F056(Code_Near_Jump)
  FFF2F05A  715103            add     #3, r5, r1
  FFF2F05D  EFA5              mov.l   r10, r5
  FFF2F05F  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF2F065  751517            mul     #17h, r5
  FFF2F068  4B52              add     r5, r2
  FFF2F06A  754317            mov.l   #17h, r3
  FFF2F06D  7F8F              smovf
  FFF2F06F  389502            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F072:
  ; XREF IN: 0xFFF2ECA6(Code_Near_Jump)
  FFF2F072  EFA4              mov.l   r10, r4
  FFF2F074  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F07A  751419            mul     #19h, r4
  FFF2F07D  4B45              add     r4, r5
  FFF2F07F  715633            add     #33h, r5, r6 ; '3'
  FFF2F082  0519C503          bsr.a   sub_FFF6B59B  ; XREF OUT: 0xFFF6B59B:sub_FFF6B59B
  FFF2F086  6101              cmp     #0, r1
  FFF2F088  3A7C02            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F08B  EF61              mov.l   r6, r1
  FFF2F08D  754314            mov.l   #14h, r3
  FFF2F090  754220            mov.l   #20h, r2 ; ' '
  FFF2F093  7F88              sstr.b
  FFF2F095  EFA5              mov.l   r10, r5
  FFF2F097  FB223A150100      mov.l   #byte_1153A, r2  ; XREF OUT: 0x0001153A:byte_1153A
  FFF2F09D  75151E            mul     #1Eh, r5
  FFF2F0A0  4B52              add     r5, r2
  FFF2F0A2  5825              movu.b  [r2], r5
  FFF2F0A4  6105              cmp     #0, r5
  FFF2F0A6  3A5E02            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F0A9  B523              movu.b  14h[r2], r3
  FFF2F0AB  EF61              mov.l   r6, r1
  FFF2F0AD  2E54              bra.b   loc_FFF2F101  ; XREF OUT: 0xFFF2F101:loc_FFF2F101
loc_FFF2F0AF:
  ; XREF IN: 0xFFF2ECAC(Code_Near_Jump)
  FFF2F0AF  EFA4              mov.l   r10, r4
  FFF2F0B1  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F0B7  751419            mul     #19h, r4
  FFF2F0BA  4B45              add     r4, r5
  FFF2F0BC  715633            add     #33h, r5, r6 ; '3'
  FFF2F0BF  EF61              mov.l   r6, r1
  FFF2F0C1  754314            mov.l   #14h, r3
  FFF2F0C4  754220            mov.l   #20h, r2 ; ' '
  FFF2F0C7  7F88              sstr.b
  FFF2F0C9  FBE210210000      mov.l   #byte_2110, r14  ; XREF OUT: 0x00002110:byte_2110
  FFF2F0CF  ECE5              mov.l   [r14], r5
  FFF2F0D1  6105              cmp     #0, r5
  FFF2F0D3  2805              bge.b   loc_FFF2F0D8  ; XREF OUT: 0xFFF2F0D8:loc_FFF2F0D8
  FFF2F0D5  382F02            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F0D8:
  ; XREF IN: 0xFFF2F0D3(Code_Near_Jump)
  FFF2F0D8  FBE2581C0100      mov.l   #byte_11C58, r14  ; XREF OUT: 0x00011C58:byte_11C58
  FFF2F0DE  58E5              movu.b  [r14], r5
  FFF2F0E0  6105              cmp     #0, r5
  FFF2F0E2  3B2202            bne.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F0E5  EFA5              mov.l   r10, r5
  FFF2F0E7  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF2F0ED  751530            mul     #30h, r5 ; '0'
  FFF2F0F0  4B52              add     r5, r2
  FFF2F0F2  5825              movu.b  [r2], r5
  FFF2F0F4  6105              cmp     #0, r5
  FFF2F0F6  3A0E02            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F0F9  B523              movu.b  14h[r2], r3
  FFF2F0FB  EF61              mov.l   r6, r1
  FFF2F0FD  6043              sub     #4, r3
  FFF2F0FF  5B33              movu.b  r3, r3
loc_FFF2F101:
  ; XREF IN: 0xFFF2F0AD(Code_Near_Jump)
  FFF2F101  397740            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF2F104  380002            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F107:
  ; XREF IN: 0xFFF2ECB2(Code_Near_Jump)
  FFF2F107  EFA5              mov.l   r10, r5
  FFF2F109  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F10F  75154E            mul     #4Eh, r5 ; 'N'
  FFF2F112  4B54              add     r5, r4
  FFF2F114  724B1201          add     #112h, r4, r11
  FFF2F118  05FFC403          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF2F11C  EF16              mov.l   r1, r6
  FFF2F11E  EF01              mov.l   sp, r1
  FFF2F120  EFA2              mov.l   r10, r2
  FFF2F122  052EC603          bsr.a   sub_FFF6B750  ; XREF OUT: 0xFFF6B750:sub_FFF6B750
  FFF2F126  EF19              mov.l   r1, r9
  FFF2F128  0582C603          bsr.a   sub_FFF6B7AA  ; XREF OUT: 0xFFF6B7AA:sub_FFF6B7AA
  FFF2F12C  6101              cmp     #0, r1
  FFF2F12E  3AD601            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F131  6109              cmp     #0, r9
  FFF2F133  1A                bne.s   loc_FFF2F13D  ; XREF OUT: 0xFFF2F13D:loc_FFF2F13D
  FFF2F134  059BC603          bsr.a   sub_FFF6B7CF  ; XREF OUT: 0xFFF6B7CF:sub_FFF6B7CF
  FFF2F138  6101              cmp     #0, r1
  FFF2F13A  3ACA01            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F13D:
  ; XREF IN: 0xFFF2F133(Code_Near_Jump)
  FFF2F13D  6106              cmp     #0, r6
  FFF2F13F  3AC501            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F142  71B801            add     #1, r11, r8
  FFF2F145  EF81              mov.l   r8, r1
  FFF2F147  754313            mov.l   #13h, r3
  FFF2F14A  754220            mov.l   #20h, r2 ; ' '
  FFF2F14D  7F88              sstr.b
  FFF2F14F  EFA5              mov.l   r10, r5
  FFF2F151  FB62B2150100      mov.l   #byte_115B2, r6  ; XREF OUT: 0x000115B2:byte_115B2
  FFF2F157  751515            mul     #15h, r5
  FFF2F15A  4B56              add     r5, r6
  FFF2F15C  5865              movu.b  [r6], r5
  FFF2F15E  6105              cmp     #0, r5
  FFF2F160  202B              beq.b   loc_FFF2F18B  ; XREF OUT: 0xFFF2F18B:loc_FFF2F18B
  FFF2F162  71B30B            add     #0Bh, r11, r3
  FFF2F165  EF82              mov.l   r8, r2
  FFF2F167  EF61              mov.l   r6, r1
  FFF2F169  39E13D            bsr.w   sub_FFF32F4A  ; XREF OUT: 0xFFF32F4A:sub_FFF32F4A
  FFF2F16C  6101              cmp     #0, r1
  FFF2F16E  16                beq.s   loc_FFF2F174  ; XREF OUT: 0xFFF2F174:loc_FFF2F174
  FFF2F16F  F8B400            mov.b   #0, [r11]
  FFF2F172  2E19              bra.b   loc_FFF2F18B  ; XREF OUT: 0xFFF2F18B:loc_FFF2F18B
loc_FFF2F174:
  ; XREF IN: 0xFFF2F16E(Code_Near_Jump)
  FFF2F174  F8B401            mov.b   #1, [r11]
  FFF2F177  B565              movu.b  14h[r6], r5
  FFF2F179  754313            mov.l   #13h, r3
  FFF2F17C  6045              sub     #4, r5
  FFF2F17E  755513            cmp     #13h, r5
  FFF2F181  2204              bgeu.b  loc_FFF2F185  ; XREF OUT: 0xFFF2F185:loc_FFF2F185
  FFF2F183  EF53              mov.l   r5, r3
loc_FFF2F185:
  ; XREF IN: 0xFFF2F181(Code_Near_Jump)
  FFF2F185  EF81              mov.l   r8, r1
  FFF2F187  EF62              mov.l   r6, r2
  FFF2F189  7F8F              smovf
loc_FFF2F18B:
  ; XREF IN: 0xFFF2F160(Code_Near_Jump), 0xFFF2F172(Code_Near_Jump)
  FFF2F18B  FBE210210000      mov.l   #byte_2110, r14  ; XREF OUT: 0x00002110:byte_2110
  FFF2F191  ECE5              mov.l   [r14], r5
  FFF2F193  6105              cmp     #0, r5
  FFF2F195  2A05              bgt.b   loc_FFF2F19A  ; XREF OUT: 0xFFF2F19A:loc_FFF2F19A
  FFF2F197  386D01            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F19A:
  ; XREF IN: 0xFFF2F195(Code_Near_Jump)
  FFF2F19A  6109              cmp     #0, r9
  FFF2F19C  3A6801            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F19F  EC04              mov.l   10h+var_10[sp], r4
  FFF2F1A1  B04D              movu.b  1[r4], r5
  FFF2F1A3  6105              cmp     #0, r5
  FFF2F1A5  3A5F01            beq.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F1A8  ED4223            mov.l   8Ch[r4], r2
  FFF2F1AB  6112              cmp     #1, r2
  FFF2F1AD  2204              bgeu.b  loc_FFF2F1B1  ; XREF OUT: 0xFFF2F1B1:loc_FFF2F1B1
  FFF2F1AF  6612              mov.l   #1, r2
loc_FFF2F1B1:
  ; XREF IN: 0xFFF2F1AD(Code_Near_Jump)
  FFF2F1B1  71B124            add     #24h, r11, r1 ; '$'
  FFF2F1B4  6683              mov.l   #8, r3
  FFF2F1B6  71B614            add     #14h, r11, r6
  FFF2F1B9  39B43C            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF2F1BC  EF61              mov.l   r6, r1
  FFF2F1BE  66A3              mov.l   #0Ah, r3
  FFF2F1C0  754220            mov.l   #20h, r2 ; ' '
  FFF2F1C3  7F88              sstr.b
  FFF2F1C5  EF61              mov.l   r6, r1
  FFF2F1C7  EC02              mov.l   10h+var_10[sp], r2
  FFF2F1C9  66A3              mov.l   #0Ah, r3
  FFF2F1CB  6222              add     #2, r2
  FFF2F1CD  39AB3F            bsr.w   sub_FFF33178  ; XREF OUT: 0xFFF33178:sub_FFF33178
  FFF2F1D0  EF61              mov.l   r6, r1
  FFF2F1D2  6694              mov.l   #9, r4
  FFF2F1D4  75432E            mov.l   #2Eh, r3 ; '.'
  FFF2F1D7  66A2              mov.l   #0Ah, r2
  FFF2F1D9  71B61E            add     #1Eh, r11, r6
  FFF2F1DC  05778EFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2F1E0  EF61              mov.l   r6, r1
  FFF2F1E2  6663              mov.l   #6, r3
  FFF2F1E4  754220            mov.l   #20h, r2 ; ' '
  FFF2F1E7  7F88              sstr.b
  FFF2F1E9  EF61              mov.l   r6, r1
  FFF2F1EB  EC05              mov.l   10h+var_10[sp], r5
  FFF2F1ED  6663              mov.l   #6, r3
  FFF2F1EF  71520D            add     #0Dh, r5, r2
  FFF2F1F2  7F8F              smovf
  FFF2F1F4  381001            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F1F7:
  ; XREF IN: 0xFFF2ECB8(Code_Near_Jump)
  FFF2F1F7  EFA4              mov.l   r10, r4
  FFF2F1F9  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F1FF  75144E            mul     #4Eh, r4 ; 'N'
  FFF2F202  4B45              add     r4, r5
  FFF2F204  72561201          add     #112h, r5, r6
  FFF2F208  71A531            add     #31h, r10, r5 ; '1'
  FFF2F20B  716803            add     #3, r6, r8
  FFF2F20E  F86454            mov.b   #54h, [r6] ; 'T'
  FFF2F211  806D              mov.b   r5, 1[r6]
  FFF2F213  3C623A            mov.b   #3Ah, 2[r6] ; ':'
  FFF2F216  EF81              mov.l   r8, r1
  FFF2F218  754310            mov.l   #10h, r3
  FFF2F21B  754220            mov.l   #20h, r2 ; ' '
  FFF2F21E  7F88              sstr.b
  FFF2F220  716913            add     #13h, r6, r9
  FFF2F223  EF91              mov.l   r9, r1
  FFF2F225  6643              mov.l   #4, r3
  FFF2F227  754220            mov.l   #20h, r2 ; ' '
  FFF2F22A  7F88              sstr.b
  FFF2F22C  EFA5              mov.l   r10, r5
  FFF2F22E  FB62A8170000      mov.l   #byte_17A8, r6  ; XREF OUT: 0x000017A8:byte_17A8
  FFF2F234  751518            mul     #18h, r5
  FFF2F237  4B56              add     r5, r6
  FFF2F239  5865              movu.b  [r6], r5
  FFF2F23B  6115              cmp     #1, r5
  FFF2F23D  210E              bne.b   loc_FFF2F24B  ; XREF OUT: 0xFFF2F24B:loc_FFF2F24B
  FFF2F23F  EF81              mov.l   r8, r1
  FFF2F241  716201            add     #1, r6, r2
  FFF2F244  754310            mov.l   #10h, r3
  FFF2F247  7F8F              smovf
  FFF2F249  5865              movu.b  [r6], r5
loc_FFF2F24B:
  ; XREF IN: 0xFFF2F23D(Code_Near_Jump)
  FFF2F24B  6115              cmp     #1, r5
  FFF2F24D  2011              beq.b   loc_FFF2F25E  ; XREF OUT: 0xFFF2F25E:loc_FFF2F25E
  FFF2F24F  6125              cmp     #2, r5
  FFF2F251  200D              beq.b   loc_FFF2F25E  ; XREF OUT: 0xFFF2F25E:loc_FFF2F25E
  FFF2F253  FB4202EAF9FF      mov.l   #asc_FFF9EA02, r4; "-:-- "  ; XREF OUT: 0xFFF9EA02:asc_FFF9EA02
  FFF2F259  E049              mov.l   [r4], [r9]
  FFF2F25B  38A900            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F25E:
  ; XREF IN: 0xFFF2F24D(Code_Near_Jump), 0xFFF2F251(Code_Near_Jump)
  FFF2F25E  B4E5              movu.b  12h[r6], r5
  FFF2F260  EF91              mov.l   r9, r1
  FFF2F262  FD744501          max     #1, r5
  FFF2F266  5B52              movu.b  r5, r2
  FFF2F268  6643              mov.l   #4, r3
  FFF2F26A  39033C            bsr.w   sub_FFF32E6D  ; XREF OUT: 0xFFF32E6D:sub_FFF32E6D
  FFF2F26D  389700            bra.w   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F270:
  ; XREF IN: 0xFFF2ECBE(Code_Near_Jump)
  FFF2F270  EFA4              mov.l   r10, r4
  FFF2F272  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F278  751419            mul     #19h, r4
  FFF2F27B  4B45              add     r4, r5
  FFF2F27D  610A              cmp     #0, r10
  FFF2F27F  200C              beq.b   loc_FFF2F28B  ; XREF OUT: 0xFFF2F28B:loc_FFF2F28B
  FFF2F281  611A              cmp     #1, r10
  FFF2F283  2018              beq.b   loc_FFF2F29B  ; XREF OUT: 0xFFF2F29B:loc_FFF2F29B
  FFF2F285  612A              cmp     #2, r10
  FFF2F287  2024              beq.b   loc_FFF2F2AB  ; XREF OUT: 0xFFF2F2AB:loc_FFF2F2AB
  FFF2F289  2E7B              bra.b   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F28B:
  ; XREF IN: 0xFFF2F27F(Code_Near_Jump)
  FFF2F28B  F9543301          mov.b   #1, 33h[r5]
  FFF2F28F  FBE2AAC30000      mov.l   #byte_C3AA, r14  ; XREF OUT: 0x0000C3AA:byte_C3AA
  FFF2F295  C5E58434          mov.b   84h[r14], 34h[r5]
  FFF2F299  2E6B              bra.b   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F29B:
  ; XREF IN: 0xFFF2F283(Code_Near_Jump)
  FFF2F29B  F9543301          mov.b   #1, 33h[r5]
  FFF2F29F  FBE2AAC30000      mov.l   #byte_C3AA, r14  ; XREF OUT: 0x0000C3AA:byte_C3AA
  FFF2F2A5  C5E58534          mov.b   85h[r14], 34h[r5]
  FFF2F2A9  2E5B              bra.b   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F2AB:
  ; XREF IN: 0xFFF2F287(Code_Near_Jump)
  FFF2F2AB  F9543300          mov.b   #0, 33h[r5]
  FFF2F2AF  F9543401          mov.b   #1, 34h[r5]
  FFF2F2B3  2E51              bra.b   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
loc_FFF2F2B5:
  ; XREF IN: 0xFFF2ECC4(Code_Near_Jump)
  FFF2F2B5  EFA5              mov.l   r10, r5
  FFF2F2B7  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2F2BD  75154E            mul     #4Eh, r5 ; 'N'
  FFF2F2C0  4B54              add     r5, r4
  FFF2F2C2  FB8204090000      mov.l   #byte_904, r8  ; XREF OUT: 0x00000904:byte_904
  FFF2F2C8  72491201          add     #112h, r4, r9
  FFF2F2CC  4BA8              add     r10, r8
  FFF2F2CE  C089              mov.b   [r8], [r9]
  FFF2F2D0  719601            add     #1, r9, r6
  FFF2F2D3  EF61              mov.l   r6, r1
  FFF2F2D5  754313            mov.l   #13h, r3
  FFF2F2D8  754220            mov.l   #20h, r2 ; ' '
  FFF2F2DB  7F88              sstr.b
  FFF2F2DD  EFA5              mov.l   r10, r5
  FFF2F2DF  FB2210090000      mov.l   #byte_910, r2  ; XREF OUT: 0x00000910:byte_910
  FFF2F2E5  751513            mul     #13h, r5
  FFF2F2E8  EF61              mov.l   r6, r1
  FFF2F2EA  4B52              add     r5, r2
  FFF2F2EC  754313            mov.l   #13h, r3
  FFF2F2EF  7F8F              smovf
  FFF2F2F1  5885              movu.b  [r8], r5
  FFF2F2F3  6105              cmp     #0, r5
  FFF2F2F5  210F              bne.b   loc_FFF2F304  ; XREF OUT: 0xFFF2F304:loc_FFF2F304
  FFF2F2F7  FB4208090000      mov.l   #byte_908, r4  ; XREF OUT: 0x00000908:byte_908
  FFF2F2FD  6C1A              shll    #1, r10
  FFF2F2FF  4BA4              add     r10, r4
  FFF2F301  D4490A            mov.w   [r4], 14h[r9]
loc_FFF2F304:
  ; XREF IN: 0xFFF2EC5E(Code_Near_Jump), 0xFFF2ECC7(Code_Near_Jump), 0xFFF2ED7E(Code_Near_Jump), 0xFFF2ED84(Code_Near_Jump), 0xFFF2ED9B(Code_Near_Jump), 0xFFF2EDA1(Code_Near_Jump), 0xFFF2EDEE(Code_Near_Jump), 0xFFF2EE12(Code_Near_Jump), ... (+29)
  FFF2F304  EFDA              mov.l   r13, r10
  FFF2F306  614D              cmp     #4, r13
  FFF2F308  2805              bge.b   loc_FFF2F30D  ; XREF OUT: 0xFFF2F30D:loc_FFF2F30D
  FFF2F30A  3837F4            bra.w   loc_FFF2E741  ; XREF OUT: 0xFFF2E741:loc_FFF2E741
loc_FFF2F30D:
  ; XREF IN: 0xFFF2F308(Code_Near_Jump)
  FFF2F30D  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2F313  B94D              movu.w  0Ah[r4], r5
  FFF2F315  755533            cmp     #33h, r5 ; '3'
  FFF2F318  2156              bne.b   loc_FFF2F36E  ; XREF OUT: 0xFFF2F36E:loc_FFF2F36E
  FFF2F31A  B885              movu.w  10h+var_C[sp], r5
  FFF2F31C  FB428AAF0000      mov.l   #byte_AF8A, r4  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2F322  6335              mul     #3, r5
  FFF2F324  4B54              add     r5, r4
  FFF2F326  6214              add     #1, r4
  FFF2F328  6603              mov.l   #0, r3
loc_FFF2F32A:
  ; XREF IN: 0xFFF2F339(Code_Near_Jump)
  FFF2F32A  5C45              movu.w  [r4], r5
  FFF2F32C  755510            cmp     #10h, r5
  FFF2F32F  200C              beq.b   loc_FFF2F33B  ; XREF OUT: 0xFFF2F33B:loc_FFF2F33B
  FFF2F331  6213              add     #1, r3
  FFF2F333  5B33              movu.b  r3, r3
  FFF2F335  6234              add     #3, r4
  FFF2F337  6143              cmp     #4, r3
  FFF2F339  29F1              blt.b   loc_FFF2F32A  ; XREF OUT: 0xFFF2F32A:loc_FFF2F32A
loc_FFF2F33B:
  ; XREF IN: 0xFFF2F32F(Code_Near_Jump)
  FFF2F33B  6143              cmp     #4, r3
  FFF2F33D  2831              bge.b   loc_FFF2F36E  ; XREF OUT: 0xFFF2F36E:loc_FFF2F36E
  FFF2F33F  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF2F345  5845              movu.b  [r4], r5
  FFF2F347  6115              cmp     #1, r5
  FFF2F349  2012              beq.b   loc_FFF2F35B  ; XREF OUT: 0xFFF2F35B:loc_FFF2F35B
  FFF2F34B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2F351  5A453001          movu.b  130h[r4], r5
  FFF2F355  754211            mov.l   #11h, r2
  FFF2F358  6115              cmp     #1, r5
  FFF2F35A  1C                bne.s   loc_FFF2F35E  ; XREF OUT: 0xFFF2F35E:loc_FFF2F35E
loc_FFF2F35B:
  ; XREF IN: 0xFFF2F349(Code_Near_Jump)
  FFF2F35B  754212            mov.l   #12h, r2
loc_FFF2F35E:
  ; XREF IN: 0xFFF2F35A(Code_Near_Jump)
  FFF2F35E  EF35              mov.l   r3, r5
  FFF2F360  751519            mul     #19h, r5
  FFF2F363  FB1221B20000      mov.l   #byte_B221, r1  ; XREF OUT: 0x0000B221:byte_B221
  FFF2F369  4B51              add     r5, r1
  FFF2F36B  394CF3            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
loc_FFF2F36E:
  ; XREF IN: 0xFFF2F318(Code_Near_Jump), 0xFFF2F33D(Code_Near_Jump)
  FFF2F36E  FB2285B20000      mov.l   #byte_B285, r2  ; XREF OUT: 0x0000B285:byte_B285
  FFF2F374  6601              mov.l   #0, r1
  FFF2F376  05A95CFF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF2F37A  FB4284B20000      mov.l   #byte_B284, r4  ; XREF OUT: 0x0000B284:byte_B284
  FFF2F380  B04D              movu.b  1[r4], r5
  FFF2F382  6115              cmp     #1, r5
  FFF2F384  12                beq.s   loc_FFF2F38E  ; XREF OUT: 0xFFF2F38E:loc_FFF2F38E
  FFF2F385  6125              cmp     #2, r5
  FFF2F387  17                beq.s   loc_FFF2F38E  ; XREF OUT: 0xFFF2F38E:loc_FFF2F38E
  FFF2F388  6135              cmp     #3, r5
  FFF2F38A  14                beq.s   loc_FFF2F38E  ; XREF OUT: 0xFFF2F38E:loc_FFF2F38E
  FFF2F38B  6145              cmp     #4, r5
  FFF2F38D  1F                bne.s   loc_FFF2F394  ; XREF OUT: 0xFFF2F394:loc_FFF2F394
loc_FFF2F38E:
  ; XREF IN: 0xFFF2F384(Code_Near_Jump), 0xFFF2F387(Code_Near_Jump), 0xFFF2F38A(Code_Near_Jump)
  FFF2F38E  F84400            mov.b   #0, [r4]
  FFF2F391  3F6D0C            rtsd    #30h, r6-r13 ; '0'
loc_FFF2F394:
  ; XREF IN: 0xFFF2F38D(Code_Near_Jump)
  FFF2F394  3F6D0C            rtsd    #30h, r6-r13
