; ============================================================================
; Function: sub_FFF306E7
; Address:  0xFFF306E7 - 0xFFF308DF (size=504 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF51E7A (sub_FFF51E7A) [Code_Near_Call]
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF2BE7B (sub_FFF2BE7B) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF2FB0D (sub_FFF2FB0D) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; Strings referenced (5):
;   0xFFF9EA6C: '-- No Name --   '
;   0xFFF9EA7D: '        '
;   0xFFF9EA86: 'GRP  '
;   0xFFF9EA90: 'DUP-'
;   0xFFF9EA95: 'DUP+'
; ============================================================================

sub_FFF306E7:
  ; XREF IN: 0xFFF81B04(Data_Offset), 0xFFF81B0C(Data_Offset), 0xFFF81B14(Data_Offset), 0xFFF81B1C(Data_Offset), 0xFFF81B24(Data_Offset), 0xFFF81B2C(Data_Offset)
  FFF306E7  6E69              pushm   r6-r9
  FFF306E9  05911702          bsr.a   sub_FFF51E7A  ; XREF OUT: 0xFFF51E7A:sub_FFF51E7A
  FFF306ED  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF306F3  B94D              movu.w  0Ah[r4], r5
  FFF306F5  FB7217B20000      mov.l   #byte_B217, r7  ; XREF OUT: 0x0000B217:byte_B217
  FFF306FB  7152DB            add     #-25h, r5, r2
  FFF306FE  EF71              mov.l   r7, r1
  FFF30700  5F22              movu.w  r2, r2
  FFF30702  39B5DF            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF30705  391CB7            bsr.w   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF30708  EF13              mov.l   r1, r3
  FFF3070A  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF30710  754210            mov.l   #10h, r2
  FFF30713  0574ACFE          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF30717  6608              mov.l   #0, r8
  FFF30719  6101              cmp     #0, r1
  FFF3071B  2015              beq.b   loc_FFF30730  ; XREF OUT: 0xFFF30730:loc_FFF30730
  FFF3071D  3CF200            mov.b   #0, 12h[r7]
  FFF30720  717102            add     #2, r7, r1
  FFF30723  FB2204090000      mov.l   #byte_904, r2  ; XREF OUT: 0x00000904:byte_904
  FFF30729  754310            mov.l   #10h, r3
  FFF3072C  7F8F              smovf
  FFF3072E  2E2A              bra.b   loc_FFF30758  ; XREF OUT: 0xFFF30758:loc_FFF30758
loc_FFF30730:
  ; XREF IN: 0xFFF3071B(Code_Near_Jump)
  FFF30730  3CF201            mov.b   #1, 12h[r7]
  FFF30733  3948B7            bsr.w   sub_FFF2BE7B  ; XREF OUT: 0xFFF2BE7B:sub_FFF2BE7B
  FFF30736  6111              cmp     #1, r1
  FFF30738  2112              bne.b   loc_FFF3074A  ; XREF OUT: 0xFFF3074A:loc_FFF3074A
  FFF3073A  717102            add     #2, r7, r1
  FFF3073D  FB225BEAF9FF      mov.l   #unk_FFF9EA5B, r2  ; XREF OUT: 0xFFF9EA5B:unk_FFF9EA5B
  FFF30743  754310            mov.l   #10h, r3
  FFF30746  7F8F              smovf
  FFF30748  2E10              bra.b   loc_FFF30758  ; XREF OUT: 0xFFF30758:loc_FFF30758
loc_FFF3074A:
  ; XREF IN: 0xFFF30738(Code_Near_Jump)
  FFF3074A  717102            add     #2, r7, r1
  FFF3074D  FB226CEAF9FF      mov.l   #aNoName, r2; "-- No Name --   "  ; XREF OUT: 0xFFF9EA6C:aNoName
  FFF30753  754310            mov.l   #10h, r3
  FFF30756  7F8F              smovf
loc_FFF30758:
  ; XREF IN: 0xFFF3072E(Code_Near_Jump), 0xFFF30748(Code_Near_Jump)
  FFF30758  717113            add     #13h, r7, r1
  FFF3075B  FB2214090000      mov.l   #byte_914, r2  ; XREF OUT: 0x00000914:byte_914
  FFF30761  6683              mov.l   #8, r3
  FFF30763  7F8F              smovf
  FFF30765  71761B            add     #1Bh, r7, r6
  FFF30768  EF61              mov.l   r6, r1
  FFF3076A  FB221C090000      mov.l   #byte_91C, r2  ; XREF OUT: 0x0000091C:byte_91C
  FFF30770  6683              mov.l   #8, r3
  FFF30772  7F8F              smovf
  FFF30774  FB227DEAF9FF      mov.l   #asc_FFF9EA7D, r2; "        "  ; XREF OUT: 0xFFF9EA7D:asc_FFF9EA7D
  FFF3077A  EF61              mov.l   r6, r1
  FFF3077C  6683              mov.l   #8, r3
  FFF3077E  057DAE04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF30782  6101              cmp     #0, r1
  FFF30784  1B                bne.s   loc_FFF30787  ; XREF OUT: 0xFFF30787:loc_FFF30787
  FFF30785  6618              mov.l   #1, r8
loc_FFF30787:
  ; XREF IN: 0xFFF30784(Code_Near_Jump)
  FFF30787  717623            add     #23h, r7, r6 ; '#'
  FFF3078A  EF61              mov.l   r6, r1
  FFF3078C  FB2286EAF9FF      mov.l   #aGrp, r2; "GRP  "  ; XREF OUT: 0xFFF9EA86:aGrp
  FFF30792  6653              mov.l   #5, r3
  FFF30794  7F8F              smovf
  FFF30796  FB9224090000      mov.l   #byte_924, r9  ; XREF OUT: 0x00000924:byte_924
  FFF3079C  5894              movu.b  [r9], r4
  FFF3079E  66A3              mov.l   #0Ah, r3
  FFF307A0  6214              add     #1, r4
  FFF307A2  5B45              movu.b  r4, r5
  FFF307A4  EF54              mov.l   r5, r4
  FFF307A6  FC2334            div     r3, r4
  FFF307A9  714430            add     #30h, r4, r4 ; '0'
  FFF307AC  C77426            mov.b   r4, 26h[r7]
  FFF307AF  EF54              mov.l   r5, r4
  FFF307B1  FC2334            div     r3, r4
  FFF307B4  4F34              mul     r3, r4
  FFF307B6  4345              sub     r4, r5
  FFF307B8  715530            add     #30h, r5, r5 ; '0'
  FFF307BB  C77527            mov.b   r5, 27h[r7]
  FFF307BE  EF61              mov.l   r6, r1
  FFF307C0  66F4              mov.l   #0Fh, r4
  FFF307C2  754330            mov.l   #30h, r3 ; '0'
  FFF307C5  6652              mov.l   #5, r2
  FFF307C7  058C78FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF307CB  717128            add     #28h, r7, r1 ; '('
  FFF307CE  FB2225090000      mov.l   #byte_925, r2  ; XREF OUT: 0x00000925:byte_925
  FFF307D4  66B3              mov.l   #0Bh, r3
  FFF307D6  7F8F              smovf
  FFF307D8  597531            movu.b  31h[r7], r5
  FFF307DB  61F5              cmp     #0Fh, r5
  FFF307DD  2116              bne.b   loc_FFF307F3  ; XREF OUT: 0xFFF307F3:loc_FFF307F3
  FFF307DF  597532            movu.b  32h[r7], r5
  FFF307E2  61F5              cmp     #0Fh, r5
  FFF307E4  210F              bne.b   loc_FFF307F3  ; XREF OUT: 0xFFF307F3:loc_FFF307F3
  FFF307E6  717130            add     #30h, r7, r1 ; '0'
  FFF307E9  FB228CEAF9FF      mov.l   #asc_FFF9EA8C, r2; "   "  ; XREF OUT: 0xFFF9EA8C:asc_FFF9EA8C
  FFF307EF  6633              mov.l   #3, r3
  FFF307F1  7F8F              smovf
loc_FFF307F3:
  ; XREF IN: 0xFFF307DD(Code_Near_Jump), 0xFFF307E4(Code_Near_Jump)
  FFF307F3  59950C            movu.b  0Ch[r9], r5
  FFF307F6  6115              cmp     #1, r5
  FFF307F8  17                beq.s   loc_FFF307FF  ; XREF OUT: 0xFFF307FF:loc_FFF307FF
  FFF307F9  6125              cmp     #2, r5
  FFF307FB  200E              beq.b   loc_FFF30809  ; XREF OUT: 0xFFF30809:loc_FFF30809
  FFF307FD  2E19              bra.b   loc_FFF30816  ; XREF OUT: 0xFFF30816:loc_FFF30816
loc_FFF307FF:
  ; XREF IN: 0xFFF307F8(Code_Near_Jump)
  FFF307FF  717433            add     #33h, r7, r4 ; '3'
  FFF30802  FB3290EAF9FF      mov.l   #aDup, r3; "DUP-"  ; XREF OUT: 0xFFF9EA90:aDup
  FFF30808  0A                bra.s   loc_FFF30812  ; XREF OUT: 0xFFF30812:loc_FFF30812
loc_FFF30809:
  ; XREF IN: 0xFFF307FB(Code_Near_Jump)
  FFF30809  717433            add     #33h, r7, r4 ; '3'
  FFF3080C  FB3295EAF9FF      mov.l   #aDup_0, r3; "DUP+"  ; XREF OUT: 0xFFF9EA95:aDup_0
loc_FFF30812:
  ; XREF IN: 0xFFF30808(Code_Near_Jump)
  FFF30812  E034              mov.l   [r3], [r4]
  FFF30814  2E0C              bra.b   loc_FFF30820  ; XREF OUT: 0xFFF30820:loc_FFF30820
loc_FFF30816:
  ; XREF IN: 0xFFF307FD(Code_Near_Jump)
  FFF30816  717133            add     #33h, r7, r1 ; '3'
  FFF30819  6643              mov.l   #4, r3
  FFF3081B  754220            mov.l   #20h, r2 ; ' '
  FFF3081E  7F88              sstr.b
loc_FFF30820:
  ; XREF IN: 0xFFF30814(Code_Near_Jump)
  FFF30820  59930F            movu.b  0Fh[r9], r3
  FFF30823  F17737            bset    #7, 37h[r7].b
  FFF30826  6103              cmp     #0, r3
  FFF30828  2031              beq.b   loc_FFF30859  ; XREF OUT: 0xFFF30859:loc_FFF30859
  FFF3082A  6108              cmp     #0, r8
  FFF3082C  212D              bne.b   loc_FFF30859  ; XREF OUT: 0xFFF30859:loc_FFF30859
  FFF3082E  F17637            bset    #6, 37h[r7].b
  FFF30831  59920D            movu.b  0Dh[r9], r2
  FFF30834  597437            movu.b  37h[r7], r4
  FFF30837  6432              and     #3, r2
  FFF30839  7624CF00          and     #0CFh, r4
  FFF3083D  6C42              shll    #4, r2
  FFF3083F  5724              or      r2, r4
  FFF30841  C77437            mov.b   r4, 37h[r7]
  FFF30844  59920E            movu.b  0Eh[r9], r2
  FFF30847  597438            movu.b  38h[r7], r4
  FFF3084A  64F2              and     #0Fh, r2
  FFF3084C  64F4              and     #0Fh, r4
  FFF3084E  6C42              shll    #4, r2
  FFF30850  5724              or      r2, r4
  FFF30852  7624F000          and     #0F0h, r4
  FFF30856  C77438            mov.b   r4, 38h[r7]
loc_FFF30859:
  ; XREF IN: 0xFFF30828(Code_Near_Jump), 0xFFF3082C(Code_Near_Jump)
  FFF30859  6108              cmp     #0, r8
  FFF3085B  13                beq.s   loc_FFF3085E  ; XREF OUT: 0xFFF3085E:loc_FFF3085E
  FFF3085C  6603              mov.l   #0, r3
loc_FFF3085E:
  ; XREF IN: 0xFFF3085B(Code_Near_Jump)
  FFF3085E  6040              sub     #4, sp
  FFF30860  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF30866  59549B            movu.b  9Bh[r5], r4
  FFF30869  ED9204            mov.l   10h[r9], r2
  FFF3086C  F8090001          mov.w   #100h, 4+var_4[sp]
  FFF30870  717139            add     #39h, r7, r1 ; '9'
  FFF30873  399AF2            bsr.w   sub_FFF2FB0D  ; XREF OUT: 0xFFF2FB0D:sub_FFF2FB0D
  FFF30876  6240              add     #4, sp
  FFF30878  FB4238090000      mov.l   #byte_938, r4  ; XREF OUT: 0x00000938:byte_938
  FFF3087E  5845              movu.b  [r4], r5
  FFF30880  755599            cmp     #-67h, r5
  FFF30883  1F                bne.s   loc_FFF3088A  ; XREF OUT: 0xFFF3088A:loc_FFF3088A
  FFF30884  B04D              movu.b  1[r4], r5
  FFF30886  755599            cmp     #-67h, r5
  FFF30889  15                beq.s   loc_FFF3088E  ; XREF OUT: 0xFFF3088E:loc_FFF3088E
loc_FFF3088A:
  ; XREF IN: 0xFFF30883(Code_Near_Jump)
  FFF3088A  6108              cmp     #0, r8
  FFF3088C  200E              beq.b   loc_FFF3089A  ; XREF OUT: 0xFFF3089A:loc_FFF3089A
loc_FFF3088E:
  ; XREF IN: 0xFFF30889(Code_Near_Jump)
  FFF3088E  717140            add     #40h, r7, r1 ; '@'
  FFF30891  6653              mov.l   #5, r3
  FFF30893  754214            mov.l   #14h, r2
  FFF30896  7F88              sstr.b
  FFF30898  2E38              bra.b   loc_FFF308D0  ; XREF OUT: 0xFFF308D0:loc_FFF308D0
loc_FFF3089A:
  ; XREF IN: 0xFFF3088C(Code_Near_Jump)
  FFF3089A  717640            add     #40h, r7, r6 ; '@'
  FFF3089D  EF42              mov.l   r4, r2
  FFF3089F  EF61              mov.l   r6, r1
  FFF308A1  6613              mov.l   #1, r3
  FFF308A3  052FA4FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF308A7  FB2239090000      mov.l   #byte_939, r2  ; XREF OUT: 0x00000939:byte_939
  FFF308AD  717143            add     #43h, r7, r1 ; 'C'
  FFF308B0  6613              mov.l   #1, r3
  FFF308B2  0520A4FE          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF308B6  EF61              mov.l   r6, r1
  FFF308B8  6644              mov.l   #4, r4
  FFF308BA  754330            mov.l   #30h, r3 ; '0'
  FFF308BD  6612              mov.l   #1, r2
  FFF308BF  059477FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF308C3  EF61              mov.l   r6, r1
  FFF308C5  66F4              mov.l   #0Fh, r4
  FFF308C7  754330            mov.l   #30h, r3 ; '0'
  FFF308CA  6652              mov.l   #5, r2
  FFF308CC  058777FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF308D0:
  ; XREF IN: 0xFFF30898(Code_Near_Jump)
  FFF308D0  F974423A          mov.b   #3Ah, 42h[r7] ; ':'
  FFF308D4  717245            add     #45h, r7, r2 ; 'E'
  FFF308D7  6601              mov.l   #0, r1
  FFF308D9  6F69              popm    r6-r9
  FFF308DB  044447FF          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
