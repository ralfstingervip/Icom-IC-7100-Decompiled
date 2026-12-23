; ============================================================================
; Function: sub_FFF72823
; Address:  0xFFF72823 - 0xFFF72BE0 (size=957 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF72D3A (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF73439 (sub_FFF730B0) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF720B5 (sub_FFF720B5) [Code_Near_Call]
;   -> 0xFFF772ED (sub_FFF772ED) [Code_Near_Call]
;   -> 0xFFF77B49 (sub_FFF77B49) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF72823:
  ; XREF IN: 0xFFF72D3A(Code_Near_Call), 0xFFF73439(Code_Near_Call)
  FFF72823  6E6D              pushm   r6-r13
  FFF72825  710094            add     #-6Ch, sp, sp
  FFF72828  AF96              mov.l   78h[r1], r6
  FFF7282A  AD14              mov.l   50h[r1], r4
  FFF7282C  6605              mov.l   #0, r5
  FFF7282E  EF18              mov.l   r1, r8
  FFF72830  A389              mov.l   r1, 6Ch+var_30[sp]
  FFF72832  A185              mov.l   r5, 6Ch+var_54[sp]
  FFF72834  A405              mov.l   r5, 6Ch+var_2C[sp]
  FFF72836  A40D              mov.l   r5, 6Ch+var_28[sp]
  FFF72838  A485              mov.l   r5, 6Ch+var_24[sp]
  FFF7283A  A48D              mov.l   r5, 6Ch+var_20[sp]
  FFF7283C  C70550            mov.b   r5, 6Ch+var_1C[sp]
  FFF7283F  A286              mov.l   r6, 6Ch+var_44[sp]
  FFF72841  6104              cmp     #0, r4
  FFF72843  240D              bgtu.b  locret_FFF72850  ; XREF OUT: 0xFFF72850:locret_FFF72850
  FFF72845  ACED              mov.l   4Ch[r6], r5
  FFF72847  7C35              btst    #3, r5
  FFF72849  17                beq.s   locret_FFF72850  ; XREF OUT: 0xFFF72850:locret_FFF72850
  FFF7284A  3E8500            mov.l   #0, 6Ch+var_18[sp]
  FFF7284D  388E03            bra.w   loc_FFF72BDB  ; XREF OUT: 0xFFF72BDB:loc_FFF72BDB
locret_FFF72850:
  ; XREF IN: 0xFFF72843(Code_Near_Jump), 0xFFF72849(Code_Near_Jump)
  FFF72850  AF62              mov.l   70h[r6], r2
  FFF72852  ED6126            mov.l   98h[r6], r1
  FFF72855  ED6725            mov.l   94h[r6], r7
  FFF72858  7504FF            cmp     #-1, r4
  FFF7285B  1D                bne.s   loc_FFF72860  ; XREF OUT: 0xFFF72860:loc_FFF72860
  FFF7285C  F9045001          mov.b   #1, 6Ch+var_1C[sp]
loc_FFF72860:
  ; XREF IN: 0xFFF7285B(Code_Near_Jump)
  FFF72860  AD63              mov.l   50h[r6], r3
  FFF72862  AD6C              mov.l   54h[r6], r4
  FFF72864  A30B              mov.l   r3, 6Ch+var_38[sp]
  FFF72866  7504FF            cmp     #-1, r4
  FFF72869  212C              bne.b   loc_FFF72895  ; XREF OUT: 0xFFF72895:loc_FFF72895
  FFF7286B  FBFE008000        mov.l   #byte_8000, r15  ; XREF OUT: 0x00008000:byte_8000
  FFF72870  FD611F            shar    r1, r15
  FFF72873  E70F12            mov.l   r15, 6Ch+var_24[sp]
  FFF72876  FDC235            shll    #2, r3, r5
  FFF72879  6132              cmp     #3, r2
  FFF7287B  200D              beq.b   loc_FFF72888  ; XREF OUT: 0xFFF72888:loc_FFF72888
  FFF7287D  FDC135            shll    #1, r3, r5
  FFF72880  6122              cmp     #2, r2
  FFF72882  16                beq.s   loc_FFF72888  ; XREF OUT: 0xFFF72888:loc_FFF72888
  FFF72883  FD8135            shlr    #1, r3, r5
  FFF72886  4B35              add     r3, r5
loc_FFF72888:
  ; XREF IN: 0xFFF7287B(Code_Near_Jump), 0xFFF72882(Code_Near_Jump)
  FFF72888  4B75              add     r7, r5
  FFF7288A  06C96508          add     10h[r6].uw, r5
  FFF7288E  6015              sub     #1, r5
  FFF72890  FD6015            shlr    r1, r5
  FFF72893  A40D              mov.l   r5, 6Ch+var_28[sp]
loc_FFF72895:
  ; XREF IN: 0xFFF72869(Code_Near_Jump)
  FFF72895  7504FF            cmp     #-1, r4
  FFF72898  1B                bne.s   loc_FFF7289B  ; XREF OUT: 0xFFF7289B:loc_FFF7289B
  FFF72899  6624              mov.l   #2, r4
loc_FFF7289B:
  ; XREF IN: 0xFFF72898(Code_Near_Jump)
  FFF7289B  A20C              mov.l   r4, 6Ch+var_48[sp]
  FFF7289D  6124              cmp     #2, r4
  FFF7289F  2306              bltu.b  loc_FFF728A5  ; XREF OUT: 0xFFF728A5:loc_FFF728A5
  FFF728A1  4734              cmp     r3, r4
  FFF728A3  2306              bltu.b  loc_FFF728A9  ; XREF OUT: 0xFFF728A9:loc_FFF728A9
loc_FFF728A5:
  ; XREF IN: 0xFFF7289F(Code_Near_Jump)
  FFF728A5  6624              mov.l   #2, r4
  FFF728A7  A20C              mov.l   r4, 6Ch+var_48[sp]
loc_FFF728A9:
  ; XREF IN: 0xFFF728A3(Code_Near_Jump)
  FFF728A9  6112              cmp     #1, r2
  FFF728AB  1D                bne.s   loc_FFF728B0  ; XREF OUT: 0xFFF728B0:loc_FFF728B0
  FFF728AC  7A04              bclr    #0, r4
  FFF728AE  A20C              mov.l   r4, 6Ch+var_48[sp]
loc_FFF728B0:
  ; XREF IN: 0xFFF728AB(Code_Near_Jump)
  FFF728B0  FDC245            shll    #2, r4, r5
  FFF728B3  6132              cmp     #3, r2
  FFF728B5  200D              beq.b   loc_FFF728C2  ; XREF OUT: 0xFFF728C2:loc_FFF728C2
  FFF728B7  FDC145            shll    #1, r4, r5
  FFF728BA  6122              cmp     #2, r2
  FFF728BC  16                beq.s   loc_FFF728C2  ; XREF OUT: 0xFFF728C2:loc_FFF728C2
  FFF728BD  FD8145            shlr    #1, r4, r5
  FFF728C0  4B45              add     r4, r5
loc_FFF728C2:
  ; XREF IN: 0xFFF728B5(Code_Near_Jump), 0xFFF728BC(Code_Near_Jump)
  FFF728C2  FF2F57            add     r5, r7, r15
  FFF728C5  AFEC              mov.l   7Ch[r6], r4
  FFF728C7  ED6523            mov.l   8Ch[r6], r5
  FFF728CA  EFF2              mov.l   r15, r2
  FFF728CC  FD6042            shlr    r4, r2
  FFF728CF  6015              sub     #1, r5
  FFF728D1  535F              and     r5, r15
  FFF728D3  4314              sub     r1, r4
  FFF728D5  EF25              mov.l   r2, r5
  FFF728D7  FD6245            shll    r4, r5
  FFF728DA  F80600            mov.l   #0, 6Ch+var_6C[sp]
  FFF728DD  EF04              mov.l   sp, r4
  FFF728DF  6613              mov.l   #1, r3
  FFF728E1  EF81              mov.l   r8, r1
  FFF728E3  A58A              mov.l   r2, 6Ch+var_10[sp]
  FFF728E5  E70F16            mov.l   r15, 6Ch+var_14[sp]
  FFF728E8  A605              mov.l   r5, 6Ch+var_C[sp]
  FFF728EA  39CBF7            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF728ED  6101              cmp     #0, r1
  FFF728EF  211C              bne.b   loc_FFF7290B  ; XREF OUT: 0xFFF7290B:loc_FFF7290B
  FFF728F1  ED0F16            mov.l   6Ch+var_14[sp], r15
  FFF728F4  A80D              mov.l   6Ch+var_68[sp], r5
  FFF728F6  AD8A              mov.l   6Ch+var_10[sp], r2
  FFF728F8  4B5F              add     r5, r15
  FFF728FA  06890502          add     6Ch+var_64[sp].l, r5
  FFF728FE  6212              add     #1, r2
  FFF72900  A58A              mov.l   r2, 6Ch+var_10[sp]
  FFF72902  E70F04            mov.l   r15, 6Ch+var_5C[sp]
  FFF72905  A385              mov.l   r5, 6Ch+var_34[sp]
  FFF72907  3E8600            mov.l   #0, 6Ch+var_14[sp]
  FFF7290A  0F                bra.s   loc_FFF72911  ; XREF OUT: 0xFFF72911:loc_FFF72911
loc_FFF7290B:
  ; XREF IN: 0xFFF728EF(Code_Near_Jump)
  FFF7290B  6605              mov.l   #0, r5
  FFF7290D  A385              mov.l   r5, 6Ch+var_34[sp]
  FFF7290F  A105              mov.l   r5, 6Ch+var_5C[sp]
loc_FFF72911:
  ; XREF IN: 0xFFF7290A(Code_Near_Jump)
  FFF72911  F9662700          mov.l   #0, 9Ch[r6]
  FFF72915  F9662800          mov.l   #0, 0A0h[r6]
  FFF72919  ED8514            mov.l   50h[r8], r5
  FFF7291C  3E0800            mov.l   #0, 6Ch+var_4C[sp]
  FFF7291F  7505FF            cmp     #-1, r5
  FFF72922  1C                bne.s   loc_FFF72926  ; XREF OUT: 0xFFF72926:loc_FFF72926
  FFF72923  AD65              mov.l   50h[r6], r5
  FFF72925  0C                bra.s   loc_FFF72929  ; XREF OUT: 0xFFF72929:loc_FFF72929
loc_FFF72926:
  ; XREF IN: 0xFFF72922(Code_Near_Jump)
  FFF72926  754510            mov.l   #10h, r5
loc_FFF72929:
  ; XREF IN: 0xFFF72925(Code_Near_Jump)
  FFF72929  A28D              mov.l   r5, 6Ch+var_40[sp]
  FFF7292B  6625              mov.l   #2, r5
  FFF7292D  A18D              mov.l   r5, 6Ch+var_50[sp]
  FFF7292F  A305              mov.l   r5, 6Ch+var_3C[sp]
  FFF72931  3E0500            mov.l   #0, 6Ch+var_58[sp]
loc_FFF72934:
  ; XREF IN: 0xFFF72B1C(Code_Near_Jump), 0xFFF72B25(Code_Near_Jump), 0xFFF72B70(Code_Near_Jump)
  FFF72934  590550            movu.b  6Ch+var_1C[sp], r5
  FFF72937  A680              mov.l   sp, 6Ch+var_4[sp]
  FFF72939  A60D              mov.l   r5, 6Ch+var_8[sp]
  FFF7293B  A907              mov.l   6Ch+var_5C[sp], r7
  FFF7293D  ED080E            mov.l   6Ch+var_34[sp], r8
  FFF72940  ED0913            mov.l   6Ch+var_20[sp], r9
  FFF72943  ED0B16            mov.l   6Ch+var_14[sp], r11
  FFF72946  ED0A17            mov.l   6Ch+var_10[sp], r10
  FFF72949  ED0C18            mov.l   6Ch+var_C[sp], r12
  FFF7294C  ED0D05            mov.l   6Ch+var_58[sp], r13
loc_FFF7294F:
  ; XREF IN: 0xFFF72A66(Code_Near_Jump)
  FFF7294F  AB04              mov.l   6Ch+var_3C[sp], r4
  FFF72951  0685040D          cmp     6Ch+var_38[sp].l, r4
  FFF72955  2305              bltu.b  loc_FFF7295A  ; XREF OUT: 0xFFF7295A:loc_FFF7295A
  FFF72957  381C02            bra.w   loc_FFF72B73  ; XREF OUT: 0xFFF72B73:loc_FFF72B73
loc_FFF7295A:
  ; XREF IN: 0xFFF72955(Code_Near_Jump)
  FFF7295A  4787              cmp     r8, r7
  FFF7295C  2205              bgeu.b  loc_FFF72961  ; XREF OUT: 0xFFF72961:loc_FFF72961
  FFF7295E  38DB00            bra.w   loc_FFF72A39  ; XREF OUT: 0xFFF72A39:loc_FFF72A39
loc_FFF72961:
  ; XREF IN: 0xFFF7295C(Code_Near_Jump)
  FFF72961  EC05              mov.l   6Ch+var_6C[sp], r5
  FFF72963  6105              cmp     #0, r5
  FFF72965  17                beq.s   loc_FFF7296C  ; XREF OUT: 0xFFF7296C:loc_FFF7296C
  FFF72966  EF01              mov.l   sp, r1
  FFF72968  05854900          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF7296C:
  ; XREF IN: 0xFFF72965(Code_Near_Jump)
  FFF7296C  ED0F10            mov.l   6Ch+var_2C[sp], r15
  FFF7296F  610F              cmp     #0, r15
  FFF72971  205E              beq.b   loc_FFF729CF  ; XREF OUT: 0xFFF729CF:loc_FFF729CF
  FFF72973  AC0E              mov.l   6Ch+var_28[sp], r6
  FFF72975  6615              mov.l   #1, r5
  FFF72977  43C6              sub     r12, r6
  FFF72979  06A1050612        min     6Ch+var_24[sp].l, r6
  FFF7297E  7EA5              push.l  r5
  FFF72980  7EA5              push.l  r5
  FFF72982  AC09              mov.l   74h+var_30[sp], r1
  FFF72984  EFF3              mov.l   r15, r3
  FFF72986  EF64              mov.l   r6, r4
  FFF72988  EFA2              mov.l   r10, r2
  FFF7298A  05BF5100          bsr.a   sub_FFF77B49  ; XREF OUT: 0xFFF77B49:sub_FFF77B49
  FFF7298E  6280              add     #8, sp
  FFF72990  4761              cmp     r6, r1
  FFF72992  201B              beq.b   loc_FFF729AD  ; XREF OUT: 0xFFF729AD:loc_FFF729AD
  FFF72994  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF72997  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF7299A  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF7299D  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF729A0  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF729A3  A107              mov.l   r7, 6Ch+var_5C[sp]
  FFF729A5  F90A13FFB9        mov.l   #-4601h, 6Ch+var_20[sp]
  FFF729AA  381902            bra.w   loc_FFF72BC3  ; XREF OUT: 0xFFF72BC3:loc_FFF72BC3
loc_FFF729AD:
  ; XREF IN: 0xFFF72992(Code_Near_Jump)
  FFF729AD  AA83              mov.l   6Ch+var_44[sp], r3
  FFF729AF  ED0F10            mov.l   6Ch+var_2C[sp], r15
  FFF729B2  ED3426            mov.l   98h[r3], r4
  FFF729B5  EF15              mov.l   r1, r5
  FFF729B7  FD6245            shll    r4, r5
  FFF729BA  FF28F5            add     r15, r5, r8
  FFF729BD  AFBD              mov.l   7Ch[r3], r5
  FFF729BF  FF27FB            add     r15, r11, r7
  FFF729C2  4345              sub     r4, r5
  FFF729C4  EF14              mov.l   r1, r4
  FFF729C6  FD6154            shar    r5, r4
  FFF729C9  4B4A              add     r4, r10
  FFF729CB  4B1C              add     r1, r12
  FFF729CD  2E6A              bra.b   loc_FFF72A37  ; XREF OUT: 0xFFF72A37:loc_FFF72A37
loc_FFF729CF:
  ; XREF IN: 0xFFF72971(Code_Near_Jump)
  FFF729CF  AE84              mov.l   6Ch+var_4[sp], r4
  FFF729D1  AB89              mov.l   6Ch+var_30[sp], r1
  FFF729D3  6613              mov.l   #1, r3
  FFF729D5  EFA2              mov.l   r10, r2
  FFF729D7  39DEF6            bsr.w   sub_FFF720B5  ; XREF OUT: 0xFFF720B5:sub_FFF720B5
  FFF729DA  AE0D              mov.l   6Ch+var_8[sp], r5
  FFF729DC  EF19              mov.l   r1, r9
  FFF729DE  6105              cmp     #0, r5
  FFF729E0  2030              beq.b   loc_FFF72A10  ; XREF OUT: 0xFFF72A10:loc_FFF72A10
  FFF729E2  FBE2E6DA0000      mov.l   #byte_DAE6, r14  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF729E8  58E5              movu.b  [r14], r5
  FFF729EA  6105              cmp     #0, r5
  FFF729EC  2024              beq.b   loc_FFF72A10  ; XREF OUT: 0xFFF72A10:loc_FFF72A10
  FFF729EE  FB42E7DA0000      mov.l   #byte_DAE7, r4  ; XREF OUT: 0x0000DAE7:byte_DAE7
  FFF729F4  F84401            mov.b   #1, [r4]
  FFF729F7  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF729FA  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF729FD  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF72A00  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF72A03  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF72A06  A107              mov.l   r7, 6Ch+var_5C[sp]
  FFF72A08  F90A13FFB9        mov.l   #-4601h, 6Ch+var_20[sp]
  FFF72A0D  38B601            bra.w   loc_FFF72BC3  ; XREF OUT: 0xFFF72BC3:loc_FFF72BC3
loc_FFF72A10:
  ; XREF IN: 0xFFF729E0(Code_Near_Jump), 0xFFF729EC(Code_Near_Jump)
  FFF72A10  6109              cmp     #0, r9
  FFF72A12  2819              bge.b   loc_FFF72A2B  ; XREF OUT: 0xFFF72A2B:loc_FFF72A2B
  FFF72A14  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF72A17  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF72A1A  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF72A1D  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF72A20  E70913            mov.l   r9, 6Ch+var_20[sp]
  FFF72A23  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF72A26  A107              mov.l   r7, 6Ch+var_5C[sp]
  FFF72A28  389B01            bra.w   loc_FFF72BC3  ; XREF OUT: 0xFFF72BC3:loc_FFF72BC3
loc_FFF72A2B:
  ; XREF IN: 0xFFF72A12(Code_Near_Jump)
  FFF72A2B  A80D              mov.l   6Ch+var_68[sp], r5
  FFF72A2D  ED0802            mov.l   6Ch+var_64[sp], r8
  FFF72A30  FF275B            add     r5, r11, r7
  FFF72A33  4B58              add     r5, r8
  FFF72A35  621A              add     #1, r10
loc_FFF72A37:
  ; XREF IN: 0xFFF729CD(Code_Near_Jump)
  FFF72A37  660B              mov.l   #0, r11
loc_FFF72A39:
  ; XREF IN: 0xFFF7295E(Code_Near_Jump)
  FFF72A39  AA84              mov.l   6Ch+var_44[sp], r4
  FFF72A3B  AF45              mov.l   70h[r4], r5
  FFF72A3D  6115              cmp     #1, r5
  FFF72A3F  201C              beq.b   loc_FFF72A5B  ; XREF OUT: 0xFFF72A5B:loc_FFF72A5B
  FFF72A41  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF72A44  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF72A47  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF72A4A  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF72A4D  E70913            mov.l   r9, 6Ch+var_20[sp]
  FFF72A50  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF72A53  A107              mov.l   r7, 6Ch+var_5C[sp]
  FFF72A55  6125              cmp     #2, r5
  FFF72A57  205B              beq.b   loc_FFF72AB2  ; XREF OUT: 0xFFF72AB2:loc_FFF72AB2
  FFF72A59  2E67              bra.b   loc_FFF72AC0  ; XREF OUT: 0xFFF72AC0:loc_FFF72AC0
loc_FFF72A5B:
  ; XREF IN: 0xFFF72A3F(Code_Near_Jump)
  FFF72A5B  610D              cmp     #0, r13
  FFF72A5D  210C              bne.b   loc_FFF72A69  ; XREF OUT: 0xFFF72A69:loc_FFF72A69
  FFF72A5F  FD3875            movu.b  [r7+], r5
  FFF72A62  661D              mov.l   #1, r13
  FFF72A64  A185              mov.l   r5, 6Ch+var_54[sp]
  FFF72A66  38E9FE            bra.w   loc_FFF7294F  ; XREF OUT: 0xFFF7294F:loc_FFF7294F
loc_FFF72A69:
  ; XREF IN: 0xFFF72A5D(Code_Near_Jump)
  FFF72A69  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF72A6C  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF72A6F  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF72A72  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF72A75  E70913            mov.l   r9, 6Ch+var_20[sp]
  FFF72A78  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF72A7B  A107              mov.l   r7, 6Ch+var_5C[sp]
  FFF72A7D  A904              mov.l   6Ch+var_5C[sp], r4
  FFF72A7F  5845              movu.b  [r4], r5
  FFF72A81  714301            add     #1, r4, r3
  FFF72A84  A90C              mov.l   6Ch+var_58[sp], r4
  FFF72A86  6114              cmp     #1, r4
  FFF72A88  211A              bne.b   loc_FFF72AA2  ; XREF OUT: 0xFFF72AA2:loc_FFF72AA2
  FFF72A8A  A984              mov.l   6Ch+var_54[sp], r4
  FFF72A8C  A185              mov.l   r5, 6Ch+var_54[sp]
  FFF72A8E  6C85              shll    #8, r5
  FFF72A90  7625000F          and     #0F00h, r5
  FFF72A94  5754              or      r5, r4
  FFF72A96  A103              mov.l   r3, 6Ch+var_5C[sp]
  FFF72A98  F90A07000F        mov.l   #0F00h, 6Ch+var_50[sp]
  FFF72A9D  3E0502            mov.l   #2, 6Ch+var_58[sp]
  FFF72AA0  2E3C              bra.b   loc_FFF72ADC  ; XREF OUT: 0xFFF72ADC:loc_FFF72ADC
loc_FFF72AA2:
  ; XREF IN: 0xFFF72A88(Code_Near_Jump)
  FFF72AA2  A103              mov.l   r3, 6Ch+var_5C[sp]
  FFF72AA4  A983              mov.l   6Ch+var_54[sp], r3
  FFF72AA6  6C45              shll    #4, r5
  FFF72AA8  FD8434            shlr    #4, r3, r4
  FFF72AAB  5754              or      r5, r4
  FFF72AAD  3E0500            mov.l   #0, 6Ch+var_58[sp]
  FFF72AB0  2E2C              bra.b   loc_FFF72ADC  ; XREF OUT: 0xFFF72ADC:loc_FFF72ADC
loc_FFF72AB2:
  ; XREF IN: 0xFFF72A57(Code_Near_Jump)
  FFF72AB2  A905              mov.l   6Ch+var_5C[sp], r5
  FFF72AB4  B05C              movu.b  1[r5], r4
  FFF72AB6  6C84              shll    #8, r4
  FFF72AB8  5454              or      [r5], r4
  FFF72ABA  6225              add     #2, r5
  FFF72ABC  A105              mov.l   r5, 6Ch+var_5C[sp]
  FFF72ABE  2E1E              bra.b   loc_FFF72ADC  ; XREF OUT: 0xFFF72ADC:loc_FFF72ADC
loc_FFF72AC0:
  ; XREF IN: 0xFFF72A59(Code_Near_Jump)
  FFF72AC0  A902              mov.l   6Ch+var_5C[sp], r2
  FFF72AC2  3E0704            mov.l   #4, 6Ch+var_50[sp]
  FFF72AC5  B0AB              movu.b  3[r2], r3
  FFF72AC7  B0A5              movu.b  2[r2], r5
  FFF72AC9  6D83              shll    #18h, r3
  FFF72ACB  6D05              shll    #10h, r5
  FFF72ACD  FF5435            or      r3, r5, r4
  FFF72AD0  B02D              movu.b  1[r2], r5
  FFF72AD2  6C85              shll    #8, r5
  FFF72AD4  5754              or      r5, r4
  FFF72AD6  5424              or      [r2], r4
  FFF72AD8  6242              add     #4, r2
  FFF72ADA  A102              mov.l   r2, 6Ch+var_5C[sp]
loc_FFF72ADC:
  ; XREF IN: 0xFFF72AA0(Code_Near_Jump), 0xFFF72AB0(Code_Near_Jump), 0xFFF72ABE(Code_Near_Jump)
  FFF72ADC  6104              cmp     #0, r4
  FFF72ADE  212C              bne.b   loc_FFF72B0A  ; XREF OUT: 0xFFF72B0A:loc_FFF72B0A
  FFF72AE0  AA01              mov.l   6Ch+var_4C[sp], r1
  FFF72AE2  755110            cmp     #10h, r1
  FFF72AE5  2218              bgeu.b  loc_FFF72AFD  ; XREF OUT: 0xFFF72AFD:loc_FFF72AFD
  FFF72AE7  AA83              mov.l   6Ch+var_44[sp], r3
  FFF72AE9  AA0A              mov.l   6Ch+var_48[sp], r2
  FFF72AEB  ED3427            mov.l   9Ch[r3], r4
  FFF72AEE  A18A              mov.l   r2, 6Ch+var_50[sp]
  FFF72AF0  714501            add     #1, r4, r5
  FFF72AF3  E73527            mov.l   r5, 9Ch[r3]
  FFF72AF6  7235A800          add     #0A8h, r3, r5
  FFF72AFA  FE2452            mov.l   r2, [r4, r5]
loc_FFF72AFD:
  ; XREF IN: 0xFFF72AE5(Code_Near_Jump)
  FFF72AFD  6211              add     #1, r1
  FFF72AFF  A201              mov.l   r1, 6Ch+var_4C[sp]
  FFF72B01  0685010B          cmp     6Ch+var_40[sp].l, r1
  FFF72B05  2305              bltu.b  loc_FFF72B0A  ; XREF OUT: 0xFFF72B0A:loc_FFF72B0A
  FFF72B07  388000            bra.w   loc_FFF72B87  ; XREF OUT: 0xFFF72B87:loc_FFF72B87
loc_FFF72B0A:
  ; XREF IN: 0xFFF72ADE(Code_Near_Jump), 0xFFF72B05(Code_Near_Jump)
  FFF72B0A  AB03              mov.l   6Ch+var_3C[sp], r3
  FFF72B0C  AA0D              mov.l   6Ch+var_48[sp], r5
  FFF72B0E  AB0C              mov.l   6Ch+var_38[sp], r4
  FFF72B10  6213              add     #1, r3
  FFF72B12  6215              add     #1, r5
  FFF72B14  A303              mov.l   r3, 6Ch+var_3C[sp]
  FFF72B16  A20D              mov.l   r5, 6Ch+var_48[sp]
  FFF72B18  4745              cmp     r4, r5
  FFF72B1A  2205              bgeu.b  loc_FFF72B1F  ; XREF OUT: 0xFFF72B1F:loc_FFF72B1F
  FFF72B1C  3818FE            bra.w   loc_FFF72934  ; XREF OUT: 0xFFF72934:loc_FFF72934
loc_FFF72B1F:
  ; XREF IN: 0xFFF72B1A(Code_Near_Jump)
  FFF72B1F  6014              sub     #1, r4
  FFF72B21  4743              cmp     r4, r3
  FFF72B23  2305              bltu.b  loc_FFF72B28  ; XREF OUT: 0xFFF72B28:loc_FFF72B28
  FFF72B25  380FFE            bra.w   loc_FFF72934  ; XREF OUT: 0xFFF72934:loc_FFF72934
loc_FFF72B28:
  ; XREF IN: 0xFFF72B23(Code_Near_Jump)
  FFF72B28  AA84              mov.l   6Ch+var_44[sp], r4
  FFF72B2A  6605              mov.l   #0, r5
  FFF72B2C  A385              mov.l   r5, 6Ch+var_34[sp]
  FFF72B2E  A105              mov.l   r5, 6Ch+var_5C[sp]
  FFF72B30  AF45              mov.l   70h[r4], r5
  FFF72B32  3E0902            mov.l   #2, 6Ch+var_48[sp]
  FFF72B35  6135              cmp     #3, r5
  FFF72B37  1E                bne.s   loc_FFF72B3D  ; XREF OUT: 0xFFF72B3D:loc_FFF72B3D
  FFF72B38  3E0708            mov.l   #8, 6Ch+var_50[sp]
  FFF72B3B  2E0C              bra.b   loc_FFF72B47  ; XREF OUT: 0xFFF72B47:loc_FFF72B47
loc_FFF72B3D:
  ; XREF IN: 0xFFF72B37(Code_Near_Jump)
  FFF72B3D  6125              cmp     #2, r5
  FFF72B3F  1C                bne.s   loc_FFF72B43  ; XREF OUT: 0xFFF72B43:loc_FFF72B43
  FFF72B40  6645              mov.l   #4, r5
  FFF72B42  0B                bra.s   loc_FFF72B45  ; XREF OUT: 0xFFF72B45:loc_FFF72B45
loc_FFF72B43:
  ; XREF IN: 0xFFF72B3F(Code_Near_Jump)
  FFF72B43  6635              mov.l   #3, r5
loc_FFF72B45:
  ; XREF IN: 0xFFF72B42(Code_Near_Jump)
  FFF72B45  A18D              mov.l   r5, 6Ch+var_50[sp]
loc_FFF72B47:
  ; XREF IN: 0xFFF72B3B(Code_Near_Jump)
  FFF72B47  AA82              mov.l   6Ch+var_44[sp], r2
  FFF72B49  3E0500            mov.l   #0, 6Ch+var_58[sp]
  FFF72B4C  ED2425            mov.l   94h[r2], r4
  FFF72B4F  AFAB              mov.l   7Ch[r2], r3
  FFF72B51  06890407          add     6Ch+var_50[sp].l, r4
  FFF72B55  EF41              mov.l   r4, r1
  FFF72B57  ED2523            mov.l   8Ch[r2], r5
  FFF72B5A  FD6031            shlr    r3, r1
  FFF72B5D  06812326          sub     98h[r2].l, r3
  FFF72B61  6015              sub     #1, r5
  FFF72B63  5354              and     r5, r4
  FFF72B65  EF15              mov.l   r1, r5
  FFF72B67  FD6235            shll    r3, r5
  FFF72B6A  A589              mov.l   r1, 6Ch+var_10[sp]
  FFF72B6C  A584              mov.l   r4, 6Ch+var_14[sp]
  FFF72B6E  A605              mov.l   r5, 6Ch+var_C[sp]
  FFF72B70  38C4FD            bra.w   loc_FFF72934  ; XREF OUT: 0xFFF72934:loc_FFF72934
loc_FFF72B73:
  ; XREF IN: 0xFFF72957(Code_Near_Jump)
  FFF72B73  E70D05            mov.l   r13, 6Ch+var_58[sp]
  FFF72B76  E70C18            mov.l   r12, 6Ch+var_C[sp]
  FFF72B79  E70A17            mov.l   r10, 6Ch+var_10[sp]
  FFF72B7C  E70B16            mov.l   r11, 6Ch+var_14[sp]
  FFF72B7F  E70913            mov.l   r9, 6Ch+var_20[sp]
  FFF72B82  E7080E            mov.l   r8, 6Ch+var_34[sp]
  FFF72B85  A107              mov.l   r7, 6Ch+var_5C[sp]
loc_FFF72B87:
  ; XREF IN: 0xFFF72B07(Code_Near_Jump)
  FFF72B87  AA82              mov.l   6Ch+var_44[sp], r2
  FFF72B89  ED2527            mov.l   9Ch[r2], r5
  FFF72B8C  755510            cmp     #10h, r5
  FFF72B8F  2904              blt.b   loc_FFF72B93  ; XREF OUT: 0xFFF72B93:loc_FFF72B93
  FFF72B91  6605              mov.l   #0, r5
loc_FFF72B93:
  ; XREF IN: 0xFFF72B8F(Code_Near_Jump)
  FFF72B93  AB09              mov.l   6Ch+var_38[sp], r1
  FFF72B95  E72529            mov.l   r5, 0A4h[r2]
  FFF72B98  0685010C          cmp     6Ch+var_3C[sp].l, r1
  FFF72B9C  240D              bgtu.b  loc_FFF72BA9  ; XREF OUT: 0xFFF72BA9:loc_FFF72BA9
  FFF72B9E  AA04              mov.l   6Ch+var_4C[sp], r4
  FFF72BA0  AB8D              mov.l   6Ch+var_30[sp], r5
  FFF72BA2  F1234F            bset    #3, 4Fh[r2].b
  FFF72BA5  A554              mov.l   r4, 50h[r5]
  FFF72BA7  A55C              mov.l   r4, 54h[r5]
loc_FFF72BA9:
  ; XREF IN: 0xFFF72B9C(Code_Near_Jump)
  FFF72BA9  ED2327            mov.l   9Ch[r2], r3
  FFF72BAC  6625              mov.l   #2, r5
  FFF72BAE  6103              cmp     #0, r3
  FFF72BB0  12                beq.s   loc_FFF72BBA  ; XREF OUT: 0xFFF72BBA:loc_FFF72BBA
  FFF72BB1  7224A400          add     #0A4h, r2, r4
  FFF72BB5  FE6345            mov.l   [r3, r4], r5
  FFF72BB8  6215              add     #1, r5
loc_FFF72BBA:
  ; XREF IN: 0xFFF72BB0(Code_Near_Jump)
  FFF72BBA  A52D              mov.l   r5, 54h[r2]
  FFF72BBC  4715              cmp     r1, r5
  FFF72BBE  2305              bltu.b  loc_FFF72BC3  ; XREF OUT: 0xFFF72BC3:loc_FFF72BC3
  FFF72BC0  3EA502            mov.l   #2, 54h[r2]
loc_FFF72BC3:
  ; XREF IN: 0xFFF729AA(Code_Near_Jump), 0xFFF72A0D(Code_Near_Jump), 0xFFF72A28(Code_Near_Jump), 0xFFF72BBE(Code_Near_Jump)
  FFF72BC3  AC01              mov.l   6Ch+var_2C[sp], r1
  FFF72BC5  6101              cmp     #0, r1
  FFF72BC7  15                beq.s   loc_FFF72BCC  ; XREF OUT: 0xFFF72BCC:loc_FFF72BCC
  FFF72BC8  05CF7C00          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
loc_FFF72BCC:
  ; XREF IN: 0xFFF72BC7(Code_Near_Jump)
  FFF72BCC  EC05              mov.l   6Ch+var_6C[sp], r5
  FFF72BCE  6105              cmp     #0, r5
  FFF72BD0  17                beq.s   loc_FFF72BD7  ; XREF OUT: 0xFFF72BD7:loc_FFF72BD7
  FFF72BD1  EF01              mov.l   sp, r1
  FFF72BD3  051A4700          bsr.a   sub_FFF772ED  ; XREF OUT: 0xFFF772ED:sub_FFF772ED
loc_FFF72BD7:
  ; XREF IN: 0xFFF72BD0(Code_Near_Jump)
  FFF72BD7  E5001315          mov.l   6Ch+var_20[sp], 6Ch+var_18[sp]
loc_FFF72BDB:
  ; XREF IN: 0xFFF7284D(Code_Near_Jump)
  FFF72BDB  AD09              mov.l   6Ch+var_18[sp], r1
  FFF72BDD  3F6D23            rtsd    #8Ch, r6-r13
