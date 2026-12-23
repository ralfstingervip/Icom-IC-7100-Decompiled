; ============================================================================
; Function: sub_FFF30325
; Address:  0xFFF30325 - 0xFFF306CB (size=934 bytes, chunks=1)
; Callees (29):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF4B45C (sub_FFF4B45C) [Code_Near_Call]
;   -> 0xFFF2649D (sub_FFF2649D) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF59E54 (sub_FFF59E54) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF2F87B (sub_FFF2F87B) [Code_Near_Call]
;   -> 0xFFF28862 (sub_FFF28862) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2F945 (sub_FFF2F945) [Code_Near_Call]
;   -> 0xFFF2F981 (sub_FFF2F981) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF1B4E3 (sub_FFF1B4E3) [Code_Near_Call]
;   -> 0xFFF1B36A (sub_FFF1B36A) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF54932 (sub_FFF54932) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF2FAB3 (sub_FFF2FAB3) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF2FF4D (sub_FFF2FF4D) [Code_Near_Call]
;   -> 0xFFF2FCD7 (sub_FFF2FCD7) [Code_Near_Call]
;   -> 0xFFF2FD51 (sub_FFF2FD51) [Code_Near_Call]
;   -> 0xFFF2FE66 (sub_FFF2FE66) [Code_Near_Call]
;   -> 0xFFF2FFAD (sub_FFF2FFAD) [Code_Near_Call]
;   -> 0xFFF2F777 (sub_FFF2F777) [Code_Near_Call]
;   -> 0xFFF2F813 (sub_FFF2F813) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9C89B: '----/--/-- --:------'
;   0xFFF9EA52: '--:--:--'
; ============================================================================

sub_FFF30325:
  ; XREF IN: 0xFFF81AEC(Data_Offset)
  FFF30325  6E6B              pushm   r6-r11
  FFF30327  60C0              sub     #0Ch, sp
  FFF30329  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3032F  B94D              movu.w  0Ah[r4], r5
  FFF30331  FB8217B20000      mov.l   #byte_B217, r8  ; XREF OUT: 0x0000B217:byte_B217
  FFF30337  7152DB            add     #-25h, r5, r2
  FFF3033A  FB92A2340000      mov.l   #byte_34A2, r9  ; XREF OUT: 0x000034A2:byte_34A2
  FFF30340  EF81              mov.l   r8, r1
  FFF30342  5F22              movu.w  r2, r2
  FFF30344  C090              mov.b   [r9], 0Ch+var_C[sp]
  FFF30346  3971E3            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF30349  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF3034F  59F402            movu.b  2[r15], r4
  FFF30352  FB723AC30000      mov.l   #byte_C33A, r7  ; XREF OUT: 0x0000C33A:byte_C33A
  FFF30358  6214              add     #1, r4
  FFF3035A  C78407            mov.b   r4, 7[r8]
  FFF3035D  05FFB001          bsr.a   sub_FFF4B45C  ; XREF OUT: 0xFFF4B45C:sub_FFF4B45C
  FFF30361  5872              movu.b  [r7], r2
  FFF30363  C78108            mov.b   r1, 8[r8]
  FFF30366  718102            add     #2, r8, r1
  FFF30369  053461FF          bsr.a   sub_FFF2649D  ; XREF OUT: 0xFFF2649D:sub_FFF2649D
  FFF3036D  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF30373  58F4              movu.b  [r15], r4
  FFF30375  66A1              mov.l   #0Ah, r1
  FFF30377  6214              add     #1, r4
  FFF30379  5B45              movu.b  r4, r5
  FFF3037B  EF54              mov.l   r5, r4
  FFF3037D  FC2314            div     r1, r4
  FFF30380  714330            add     #30h, r4, r3 ; '0'
  FFF30383  EF54              mov.l   r5, r4
  FFF30385  FC2314            div     r1, r4
  FFF30388  4F14              mul     r1, r4
  FFF3038A  FB22FBB10000      mov.l   #byte_B1FB, r2  ; XREF OUT: 0x0000B1FB:byte_B1FB
  FFF30390  4345              sub     r4, r5
  FFF30392  F82420            mov.b   #20h, [r2] ; ' '
  FFF30395  802B              mov.b   r3, 1[r2]
  FFF30397  715530            add     #30h, r5, r5 ; '0'
  FFF3039A  5B33              movu.b  r3, r3
  FFF3039C  80A5              mov.b   r5, 2[r2]
  FFF3039E  755330            cmp     #30h, r3 ; '0'
  FFF303A1  1C                bne.s   loc_FFF303A5  ; XREF OUT: 0xFFF303A5:loc_FFF303A5
  FFF303A2  3C210F            mov.b   #0Fh, 1[r2]
loc_FFF303A5:
  ; XREF IN: 0xFFF303A1(Code_Near_Jump)
  FFF303A5  B0A5              movu.b  2[r2], r5
  FFF303A7  755530            cmp     #30h, r5 ; '0'
  FFF303AA  1C                bne.s   loc_FFF303AE  ; XREF OUT: 0xFFF303AE:loc_FFF303AE
  FFF303AB  3C220F            mov.b   #0Fh, 2[r2]
loc_FFF303AE:
  ; XREF IN: 0xFFF303AA(Code_Near_Jump)
  FFF303AE  59F502            movu.b  2[r15], r5
  FFF303B1  6115              cmp     #1, r5
  FFF303B3  2014              beq.b   loc_FFF303C7  ; XREF OUT: 0xFFF303C7:loc_FFF303C7
  FFF303B5  6125              cmp     #2, r5
  FFF303B7  3AA300            beq.w   loc_FFF3045A  ; XREF OUT: 0xFFF3045A:loc_FFF3045A
  FFF303BA  6135              cmp     #3, r5
  FFF303BC  3AAE01            beq.w   loc_FFF3056A  ; XREF OUT: 0xFFF3056A:loc_FFF3056A
  FFF303BF  6145              cmp     #4, r5
  FFF303C1  3AD502            beq.w   loc_FFF30696  ; XREF OUT: 0xFFF30696:loc_FFF30696
  FFF303C4  38EF02            bra.w   loc_FFF306B3  ; XREF OUT: 0xFFF306B3:loc_FFF306B3
loc_FFF303C7:
  ; XREF IN: 0xFFF303B3(Code_Near_Jump)
  FFF303C7  395ABA            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF303CA  EF13              mov.l   r1, r3
  FFF303CC  FB12B2340000      mov.l   #byte_34B2, r1  ; XREF OUT: 0x000034B2:byte_34B2
  FFF303D2  6682              mov.l   #8, r2
  FFF303D4  05B3AFFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF303D8  EF17              mov.l   r1, r7
  FFF303DA  3947BA            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF303DD  EF13              mov.l   r1, r3
  FFF303DF  FB12BA340000      mov.l   #byte_34BA, r1  ; XREF OUT: 0x000034BA:byte_34BA
  FFF303E5  6682              mov.l   #8, r2
  FFF303E7  05A0AFFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF303EB  EF16              mov.l   r1, r6
  FFF303ED  FB12A6340000      mov.l   #byte_34A6, r1  ; XREF OUT: 0x000034A6:byte_34A6
  FFF303F3  05619A02          bsr.a   sub_FFF59E54  ; XREF OUT: 0xFFF59E54:sub_FFF59E54
  FFF303F7  6101              cmp     #0, r1
  FFF303F9  2155              bne.b   loc_FFF3044E  ; XREF OUT: 0xFFF3044E:loc_FFF3044E
  FFF303FB  F406              btst    #6, [sp].b
  FFF303FD  2151              bne.b   loc_FFF3044E  ; XREF OUT: 0xFFF3044E:loc_FFF3044E
  FFF303FF  6107              cmp     #0, r7
  FFF30401  2121              bne.b   loc_FFF30422  ; XREF OUT: 0xFFF30422:loc_FFF30422
  FFF30403  6106              cmp     #0, r6
  FFF30405  211D              bne.b   loc_FFF30422  ; XREF OUT: 0xFFF30422:loc_FFF30422
  FFF30407  6040              sub     #4, sp
  FFF30409  ED920A            mov.l   28h[r9], r2
  FFF3040C  F80401            mov.b   #1, 10h+var_10[sp]
  FFF3040F  71814A            add     #4Ah, r8, r1 ; 'J'
  FFF30412  6614              mov.l   #1, r4
  FFF30414  6603              mov.l   #0, r3
  FFF30416  05884CFF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF3041A  6240              add     #4, sp
  FFF3041C  F18709            bset    #7, 9[r8].b
  FFF3041F  38A002            bra.w   loc_FFF306BF  ; XREF OUT: 0xFFF306BF:loc_FFF306BF
loc_FFF30422:
  ; XREF IN: 0xFFF30401(Code_Near_Jump), 0xFFF30405(Code_Near_Jump)
  FFF30422  71822A            add     #2Ah, r8, r2 ; '*'
  FFF30425  71810A            add     #0Ah, r8, r1
  FFF30428  3953F4            bsr.w   sub_FFF2F87B  ; XREF OUT: 0xFFF2F87B:sub_FFF2F87B
  FFF3042B  6040              sub     #4, sp
  FFF3042D  71864A            add     #4Ah, r8, r6 ; 'J'
  FFF30430  ED920A            mov.l   28h[r9], r2
  FFF30433  F80401            mov.b   #1, 10h+var_10[sp]
  FFF30436  EF61              mov.l   r6, r1
  FFF30438  6614              mov.l   #1, r4
  FFF3043A  6603              mov.l   #0, r3
  FFF3043C  05624CFF          bsr.a   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF30440  6240              add     #4, sp
  FFF30442  EF61              mov.l   r6, r1
  FFF30444  6694              mov.l   #9, r4
  FFF30446  75432E            mov.l   #2Eh, r3 ; '.'
  FFF30449  66A2              mov.l   #0Ah, r2
  FFF3044B  381801            bra.w   loc_FFF30563  ; XREF OUT: 0xFFF30563:loc_FFF30563
loc_FFF3044E:
  ; XREF IN: 0xFFF303F9(Code_Near_Jump), 0xFFF303FD(Code_Near_Jump)
  FFF3044E  71822A            add     #2Ah, r8, r2 ; '*'
  FFF30451  71810A            add     #0Ah, r8, r1
  FFF30454  3927F4            bsr.w   sub_FFF2F87B  ; XREF OUT: 0xFFF2F87B:sub_FFF2F87B
  FFF30457  386802            bra.w   loc_FFF306BF  ; XREF OUT: 0xFFF306BF:loc_FFF306BF
loc_FFF3045A:
  ; XREF IN: 0xFFF303B7(Code_Near_Jump)
  FFF3045A  FB12D4340000      mov.l   #byte_34D4, r1  ; XREF OUT: 0x000034D4:byte_34D4
  FFF30460  754214            mov.l   #14h, r2
  FFF30463  05FF83FF          bsr.a   sub_FFF28862  ; XREF OUT: 0xFFF28862:sub_FFF28862
  FFF30467  718109            add     #9, r8, r1
  FFF3046A  FB22D4340000      mov.l   #byte_34D4, r2  ; XREF OUT: 0x000034D4:byte_34D4
  FFF30470  754314            mov.l   #14h, r3
  FFF30473  7F8F              smovf
  FFF30475  FBB2CE340000      mov.l   #byte_34CE, r11  ; XREF OUT: 0x000034CE:byte_34CE
  FFF3047B  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF30481  EFB1              mov.l   r11, r1
  FFF30483  6633              mov.l   #3, r3
  FFF30485  0576B104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF30489  6101              cmp     #0, r1
  FFF3048B  2053              beq.b   loc_FFF304DE  ; XREF OUT: 0xFFF304DE:loc_FFF304DE
  FFF3048D  FB2294C8F9FF      mov.l   #unk_FFF9C894, r2  ; XREF OUT: 0xFFF9C894:unk_FFF9C894
  FFF30493  FB12D1340000      mov.l   #byte_34D1, r1  ; XREF OUT: 0x000034D1:byte_34D1
  FFF30499  6633              mov.l   #3, r3
  FFF3049B  0560B104          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF3049F  6101              cmp     #0, r1
  FFF304A1  203D              beq.b   loc_FFF304DE  ; XREF OUT: 0xFFF304DE:loc_FFF304DE
  FFF304A3  71891D            add     #1Dh, r8, r9
  FFF304A6  EF91              mov.l   r9, r1
  FFF304A8  718A28            add     #28h, r8, r10 ; '('
  FFF304AB  399AF4            bsr.w   sub_FFF2F945  ; XREF OUT: 0xFFF2F945:sub_FFF2F945
  FFF304AE  EFA1              mov.l   r10, r1
  FFF304B0  6612              mov.l   #1, r2
  FFF304B2  39CFF4            bsr.w   sub_FFF2F981  ; XREF OUT: 0xFFF2F981:sub_FFF2F981
  FFF304B5  59B102            movu.b  2[r11], r1
  FFF304B8  05A0A4FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF304BC  EF17              mov.l   r1, r7
  FFF304BE  59B101            movu.b  1[r11], r1
  FFF304C1  0597A4FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF304C5  EF16              mov.l   r1, r6
  FFF304C7  58B1              movu.b  [r11], r1
  FFF304C9  058FA4FE          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF304CD  EF13              mov.l   r1, r3
  FFF304CF  7271D007          add     #7D0h, r7, r1
  FFF304D3  EF62              mov.l   r6, r2
  FFF304D5  050EB0FE          bsr.a   sub_FFF1B4E3  ; XREF OUT: 0xFFF1B4E3:sub_FFF1B4E3
  FFF304D9  C78127            mov.b   r1, 27h[r8]
  FFF304DC  2E20              bra.b   loc_FFF304FC  ; XREF OUT: 0xFFF304FC:loc_FFF304FC
loc_FFF304DE:
  ; XREF IN: 0xFFF3048B(Code_Near_Jump), 0xFFF304A1(Code_Near_Jump)
  FFF304DE  71891D            add     #1Dh, r8, r9
  FFF304E1  EF91              mov.l   r9, r1
  FFF304E3  FB229BC8F9FF      mov.l   #asc_FFF9C89B, r2; "----/--/-- --:------"  ; XREF OUT: 0xFFF9C89B:asc_FFF9C89B
  FFF304E9  66A3              mov.l   #0Ah, r3
  FFF304EB  7F8F              smovf
  FFF304ED  718A28            add     #28h, r8, r10 ; '('
  FFF304F0  EFA1              mov.l   r10, r1
  FFF304F2  FB2252EAF9FF      mov.l   #asc_FFF9EA52, r2; "--:--:--"  ; XREF OUT: 0xFFF9EA52:asc_FFF9EA52
  FFF304F8  6683              mov.l   #8, r3
  FFF304FA  7F8F              smovf
loc_FFF304FC:
  ; XREF IN: 0xFFF304DC(Code_Near_Jump)
  FFF304FC  EF91              mov.l   r9, r1
  FFF304FE  66A2              mov.l   #0Ah, r2
  FFF30500  056AAEFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF30504  EF12              mov.l   r1, r2
  FFF30506  EF91              mov.l   r9, r1
  FFF30508  66F4              mov.l   #0Fh, r4
  FFF3050A  754330            mov.l   #30h, r3 ; '0'
  FFF3050D  05467BFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30511  EFA1              mov.l   r10, r1
  FFF30513  6682              mov.l   #8, r2
  FFF30515  0555AEFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF30519  EF12              mov.l   r1, r2
  FFF3051B  EFA1              mov.l   r10, r1
  FFF3051D  66F4              mov.l   #0Fh, r4
  FFF3051F  754330            mov.l   #30h, r3 ; '0'
  FFF30522  05317BFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30526  EF91              mov.l   r9, r1
  FFF30528  66A2              mov.l   #0Ah, r2
  FFF3052A  0540AEFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF3052E  EF12              mov.l   r1, r2
  FFF30530  EF91              mov.l   r9, r1
  FFF30532  754414            mov.l   #14h, r4
  FFF30535  75432D            mov.l   #2Dh, r3 ; '-'
  FFF30538  051B7BFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF3053C  EFA1              mov.l   r10, r1
  FFF3053E  6682              mov.l   #8, r2
  FFF30540  052AAEFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF30544  EF12              mov.l   r1, r2
  FFF30546  EFA1              mov.l   r10, r1
  FFF30548  754414            mov.l   #14h, r4
  FFF3054B  75432D            mov.l   #2Dh, r3 ; '-'
  FFF3054E  05057BFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30552  EFA1              mov.l   r10, r1
  FFF30554  6682              mov.l   #8, r2
  FFF30556  0514AEFE          bsr.a   sub_FFF1B36A  ; XREF OUT: 0xFFF1B36A:sub_FFF1B36A
  FFF3055A  6644              mov.l   #4, r4
  FFF3055C  754320            mov.l   #20h, r3 ; ' '
  FFF3055F  EF12              mov.l   r1, r2
  FFF30561  EFA1              mov.l   r10, r1
loc_FFF30563:
  ; XREF IN: 0xFFF3044B(Code_Near_Jump)
  FFF30563  05F07AFF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF30567  385801            bra.w   loc_FFF306BF  ; XREF OUT: 0xFFF306BF:loc_FFF306BF
loc_FFF3056A:
  ; XREF IN: 0xFFF303BC(Code_Near_Jump)
  FFF3056A  710204            add     #0Ch+var_8, sp, r2
  FFF3056D  710108            add     #0Ch+var_4, sp, r1
  FFF30570  05C24302          bsr.a   sub_FFF54932  ; XREF OUT: 0xFFF54932:sub_FFF54932
  FFF30574  EF16              mov.l   r1, r6
  FFF30576  F18709            bset    #7, 9[r8].b
  FFF30579  6101              cmp     #0, r1
  FFF3057B  3A9400            beq.w   loc_FFF3060F  ; XREF OUT: 0xFFF3060F:loc_FFF3060F
  FFF3057E  A885              mov.l   0Ch+var_4[sp], r5
  FFF30580  6105              cmp     #0, r5
  FFF30582  2113              bne.b   loc_FFF30595  ; XREF OUT: 0xFFF30595:loc_FFF30595
  FFF30584  F18609            bset    #6, 9[r8].b
  FFF30587  598509            movu.b  9[r8], r5
  FFF3058A  7625CF00          and     #0CFh, r5
  FFF3058E  7855              bset    #5, r5
  FFF30590  C78509            mov.b   r5, 9[r8]
  FFF30593  2E7C              bra.b   loc_FFF3060F  ; XREF OUT: 0xFFF3060F:loc_FFF3060F
loc_FFF30595:
  ; XREF IN: 0xFFF30582(Code_Near_Jump)
  FFF30595  B103              movu.b  0Ch+var_8[sp], r3
  FFF30597  7553FF            cmp     #-1, r3
  FFF3059A  2075              beq.b   loc_FFF3060F  ; XREF OUT: 0xFFF3060F:loc_FFF3060F
  FFF3059C  F18609            bset    #6, 9[r8].b
  FFF3059F  598509            movu.b  9[r8], r5
  FFF305A2  7625CF00          and     #0CFh, r5
  FFF305A6  7845              bset    #4, r5
  FFF305A8  C78509            mov.b   r5, 9[r8]
  FFF305AB  5975D8            movu.b  0D8h[r7], r5
  FFF305AE  6125              cmp     #2, r5
  FFF305B0  17                beq.s   loc_FFF305B7  ; XREF OUT: 0xFFF305B7:loc_FFF305B7
  FFF305B1  6105              cmp     #0, r5
  FFF305B3  2025              beq.b   loc_FFF305D8  ; XREF OUT: 0xFFF305D8:loc_FFF305D8
  FFF305B5  2E48              bra.b   loc_FFF305FD  ; XREF OUT: 0xFFF305FD:loc_FFF305FD
loc_FFF305B7:
  ; XREF IN: 0xFFF305B0(Code_Near_Jump)
  FFF305B7  713508            add     #8, r3, r5
  FFF305BA  EF54              mov.l   r5, r4
  FFF305BC  FD748410          div     #10h, r4
  FFF305C0  751410            mul     #10h, r4
  FFF305C3  4345              sub     r4, r5
  FFF305C5  59840A            movu.b  0Ah[r8], r4
  FFF305C8  64F5              and     #0Fh, r5
  FFF305CA  64F4              and     #0Fh, r4
  FFF305CC  6C45              shll    #4, r5
  FFF305CE  5754              or      r5, r4
  FFF305D0  7624F000          and     #0F0h, r4
  FFF305D4  7834              bset    #3, r4
  FFF305D6  2E36              bra.b   loc_FFF3060C  ; XREF OUT: 0xFFF3060C:loc_FFF3060C
loc_FFF305D8:
  ; XREF IN: 0xFFF305B3(Code_Near_Jump)
  FFF305D8  59850A            movu.b  0Ah[r8], r5
  FFF305DB  64F5              and     #0Fh, r5
  FFF305DD  C7850A            mov.b   r5, 0Ah[r8]
  FFF305E0  754510            mov.l   #10h, r5
  FFF305E3  4335              sub     r3, r5
  FFF305E5  EF54              mov.l   r5, r4
  FFF305E7  FD748410          div     #10h, r4
  FFF305EB  751410            mul     #10h, r4
  FFF305EE  4345              sub     r4, r5
  FFF305F0  59840A            movu.b  0Ah[r8], r4
  FFF305F3  64F5              and     #0Fh, r5
  FFF305F5  7624F000          and     #0F0h, r4
  FFF305F9  5754              or      r5, r4
  FFF305FB  2E11              bra.b   loc_FFF3060C  ; XREF OUT: 0xFFF3060C:loc_FFF3060C
loc_FFF305FD:
  ; XREF IN: 0xFFF305B5(Code_Near_Jump)
  FFF305FD  59840A            movu.b  0Ah[r8], r4
  FFF30600  64F3              and     #0Fh, r3
  FFF30602  64F4              and     #0Fh, r4
  FFF30604  6C43              shll    #4, r3
  FFF30606  5734              or      r3, r4
  FFF30608  7624F000          and     #0F0h, r4
loc_FFF3060C:
  ; XREF IN: 0xFFF305D6(Code_Near_Jump), 0xFFF305FB(Code_Near_Jump)
  FFF3060C  C7840A            mov.b   r4, 0Ah[r8]
loc_FFF3060F:
  ; XREF IN: 0xFFF3057B(Code_Near_Jump), 0xFFF30593(Code_Near_Jump), 0xFFF3059A(Code_Near_Jump)
  FFF3060F  71840B            add     #0Bh, r8, r4
  FFF30612  FB32F8340000      mov.l   #byte_34F8, r3  ; XREF OUT: 0x000034F8:byte_34F8
  FFF30618  D034              mov.w   [r3], [r4]
  FFF3061A  B4FB              movu.b  13h[r7], r3
  FFF3061C  FB22E8340000      mov.l   #byte_34E8, r2  ; XREF OUT: 0x000034E8:byte_34E8
  FFF30622  71810D            add     #0Dh, r8, r1
  FFF30625  39A0F3            bsr.w   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF30628  B4FB              movu.b  13h[r7], r3
  FFF3062A  FB22EC340000      mov.l   #byte_34EC, r2  ; XREF OUT: 0x000034EC:byte_34EC
  FFF30630  718117            add     #17h, r8, r1
  FFF30633  3909F4            bsr.w   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF30636  FB32EC340000      mov.l   #byte_34EC, r3  ; XREF OUT: 0x000034EC:byte_34EC
  FFF3063C  FB22E8340000      mov.l   #byte_34E8, r2  ; XREF OUT: 0x000034E8:byte_34E8
  FFF30642  718122            add     #22h, r8, r1 ; '"'
  FFF30645  396EF4            bsr.w   sub_FFF2FAB3  ; XREF OUT: 0xFFF2FAB3:sub_FFF2FAB3
  FFF30648  6040              sub     #4, sp
  FFF3064A  B574              movu.b  14h[r7], r4
  FFF3064C  A88A              mov.l   10h+var_4[sp], r2
  FFF3064E  F8090101          mov.w   #101h, 10h+var_10[sp]
  FFF30652  718128            add     #28h, r8, r1 ; '('
  FFF30655  EF63              mov.l   r6, r3
  FFF30657  39B6F4            bsr.w   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF3065A  6240              add     #4, sp
  FFF3065C  599258            movu.b  58h[r9], r2
  FFF3065F  71812F            add     #2Fh, r8, r1 ; '/'
  FFF30662  39EBF8            bsr.w   sub_FFF2FF4D  ; XREF OUT: 0xFFF2FF4D:sub_FFF2FF4D
  FFF30665  5D9229            movu.w  52h[r9], r2
  FFF30668  718131            add     #31h, r8, r1 ; '1'
  FFF3066B  396CF6            bsr.w   sub_FFF2FCD7  ; XREF OUT: 0xFFF2FCD7:sub_FFF2FCD7
  FFF3066E  B57B              movu.b  15h[r7], r3
  FFF30670  5D922A            movu.w  54h[r9], r2
  FFF30673  718135            add     #35h, r8, r1 ; '5'
  FFF30676  39DBF6            bsr.w   sub_FFF2FD51  ; XREF OUT: 0xFFF2FD51:sub_FFF2FD51
  FFF30679  71954E            add     #4Eh, r9, r5 ; 'N'
  FFF3067C  EC52              mov.l   [r5], r2
  FFF3067E  B573              movu.b  14h[r7], r3
  FFF30680  71813D            add     #3Dh, r8, r1 ; '='
  FFF30683  6614              mov.l   #1, r4
  FFF30685  39E1F7            bsr.w   sub_FFF2FE66  ; XREF OUT: 0xFFF2FE66:sub_FFF2FE66
  FFF30688  FB22FB340000      mov.l   #byte_34FB, r2  ; XREF OUT: 0x000034FB:byte_34FB
  FFF3068E  718145            add     #45h, r8, r1 ; 'E'
  FFF30691  391CF9            bsr.w   sub_FFF2FFAD  ; XREF OUT: 0xFFF2FFAD:sub_FFF2FFAD
  FFF30694  2E2B              bra.b   loc_FFF306BF  ; XREF OUT: 0xFFF306BF:loc_FFF306BF
loc_FFF30696:
  ; XREF IN: 0xFFF303C1(Code_Near_Jump)
  FFF30696  FB12FF340000      mov.l   #byte_34FF, r1  ; XREF OUT: 0x000034FF:byte_34FF
  FFF3069C  75422B            mov.l   #2Bh, r2 ; '+'
  FFF3069F  05C381FF          bsr.a   sub_FFF28862  ; XREF OUT: 0xFFF28862:sub_FFF28862
  FFF306A3  718109            add     #9, r8, r1
  FFF306A6  FB22FF340000      mov.l   #byte_34FF, r2  ; XREF OUT: 0x000034FF:byte_34FF
  FFF306AC  75432B            mov.l   #2Bh, r3 ; '+'
  FFF306AF  7F8F              smovf
  FFF306B1  2E0E              bra.b   loc_FFF306BF  ; XREF OUT: 0xFFF306BF:loc_FFF306BF
loc_FFF306B3:
  ; XREF IN: 0xFFF303C4(Code_Near_Jump)
  FFF306B3  718109            add     #9, r8, r1
  FFF306B6  39C1F0            bsr.w   sub_FFF2F777  ; XREF OUT: 0xFFF2F777:sub_FFF2F777
  FFF306B9  718129            add     #29h, r8, r1 ; ')'
  FFF306BC  3957F1            bsr.w   sub_FFF2F813  ; XREF OUT: 0xFFF2F813:sub_FFF2F813
loc_FFF306BF:
  ; XREF IN: 0xFFF3041F(Code_Near_Jump), 0xFFF30457(Code_Near_Jump), 0xFFF30567(Code_Near_Jump), 0xFFF30694(Code_Near_Jump), 0xFFF306B1(Code_Near_Jump)
  FFF306BF  718254            add     #54h, r8, r2 ; 'T'
  FFF306C2  6601              mov.l   #0, r1
  FFF306C4  055B49FF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF306C8  3F6B09            rtsd    #24h, r6-r11
