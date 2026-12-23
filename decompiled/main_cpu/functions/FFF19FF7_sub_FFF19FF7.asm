; ============================================================================
; Function: sub_FFF19FF7
; Address:  0xFFF19FF7 - 0xFFF1A1FC (size=517 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1A217 (sub_FFF1A1FC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF19D6B (sub_FFF19D6B) [Code_Near_Call]
; ============================================================================

sub_FFF19FF7:
  ; XREF IN: 0xFFF1A217(Code_Near_Call)
  FFF19FF7  6E6D              pushm   r6-r13
  FFF19FF9  7100E8            add     #-18h, sp, sp
  FFF19FFC  6605              mov.l   #0, r5
  FFF19FFE  EF18              mov.l   r1, r8
  FFF1A000  EF1F              mov.l   r1, r15
  FFF1A002  72510002          add     #200h, r5, r1
  FFF1A006  8102              mov.b   r2, 18h+var_14[sp]
  FFF1A008  FB7A0001          mov.l   #100h, r7
  FFF1A00C  FB6216300000      mov.l   #byte_3016, r6  ; XREF OUT: 0x00003016:byte_3016
  FFF1A012  FB32B7AEF9FF      mov.l   #unk_FFF9AEB7, r3  ; XREF OUT: 0xFFF9AEB7:unk_FFF9AEB7
loc_FFF1A018:
  ; XREF IN: 0xFFF1A040(Code_Near_Jump)
  FFF1A018  FD3834            movu.b  [r3+], r4
  FFF1A01B  FD28F5            mov.b   [r15+], r5
  FFF1A01E  7112FF            add     #-1, r1, r2
  FFF1A021  4F45              mul     r4, r5
  FFF1A023  5F22              movu.w  r2, r2
  FFF1A025  6A85              shar    #8, r5
  FFF1A027  FD2165            mov.w   r5, [r6+]
  FFF1A02A  FE4285            mov.b   [r2, r8], r5
  FFF1A02D  FBE216300000      mov.l   #byte_3016, r14  ; XREF OUT: 0x00003016:byte_3016
  FFF1A033  4F45              mul     r4, r5
  FFF1A035  6A85              shar    #8, r5
  FFF1A037  5F11              movu.w  r1, r1
  FFF1A039  FE12E5            mov.w   r5, [r2, r14]
  FFF1A03C  6011              sub     #1, r1
  FFF1A03E  6017              sub     #1, r7
  FFF1A040  21D8              bne.b   loc_FFF1A018  ; XREF OUT: 0xFFF1A018:loc_FFF1A018
  FFF1A042  6602              mov.l   #0, r2
  FFF1A044  661F              mov.l   #1, r15
  FFF1A046  FB1218300000      mov.l   #byte_3018, r1  ; XREF OUT: 0x00003018:byte_3018
loc_FFF1A04C:
  ; XREF IN: 0xFFF1A07A(Code_Near_Jump)
  FFF1A04C  FB3A0001          mov.l   #100h, r3
  FFF1A050  0B                bra.s   loc_FFF1A053  ; XREF OUT: 0xFFF1A053:loc_FFF1A053
loc_FFF1A051:
  ; XREF IN: 0xFFF1A05C(Code_Near_Jump)
  FFF1A051  6813              shlr    #1, r3
loc_FFF1A053:
  ; XREF IN: 0xFFF1A050(Code_Near_Jump)
  FFF1A053  5F33              movu.w  r3, r3
  FFF1A055  FC3732            xor     r3, r2
  FFF1A058  5F22              movu.w  r2, r2
  FFF1A05A  4723              cmp     r2, r3
  FFF1A05C  2AF5              bgt.b   loc_FFF1A051  ; XREF OUT: 0xFFF1A051:loc_FFF1A051
  FFF1A05E  472F              cmp     r2, r15
  FFF1A060  2812              bge.b   loc_FFF1A072  ; XREF OUT: 0xFFF1A072:loc_FFF1A072
  FFF1A062  FB6216300000      mov.l   #byte_3016, r6  ; XREF OUT: 0x00003016:byte_3016
  FFF1A068  DC14              mov.w   [r1], r4
  FFF1A06A  FE5265            mov.w   [r2, r6], r5
  FFF1A06D  D315              mov.w   r5, [r1]
  FFF1A06F  FE1264            mov.w   r4, [r2, r6]
loc_FFF1A072:
  ; XREF IN: 0xFFF1A060(Code_Near_Jump)
  FFF1A072  621F              add     #1, r15
  FFF1A074  6221              add     #2, r1
  FFF1A076  760FFF01          cmp     #1FFh, r15
  FFF1A07A  29D2              blt.b   loc_FFF1A04C  ; XREF OUT: 0xFFF1A04C:loc_FFF1A04C
  FFF1A07C  3C0800            mov.b   #0, 18h+var_10[sp]
  FFF1A07F  661A              mov.l   #1, r10
  FFF1A081  38F900            bra.w   loc_FFF1A17A  ; XREF OUT: 0xFFF1A17A:loc_FFF1A17A
loc_FFF1A084:
  ; XREF IN: 0xFFF1A187(Code_Near_Jump)
  FFF1A084  B204              movu.b  18h+var_10[sp], r4
  FFF1A086  FD81A1            shlr    #1, r10, r1
  FFF1A089  6214              add     #1, r4
  FFF1A08B  8204              mov.b   r4, 18h+var_10[sp]
  FFF1A08D  6602              mov.l   #0, r2
loc_FFF1A08F:
  ; XREF IN: 0xFFF1A0BA(Code_Near_Jump)
  FFF1A08F  FF252A            add     r2, r10, r5
  FFF1A092  5F55              movu.w  r5, r5
  FFF1A094  FB6216300000      mov.l   #byte_3016, r6  ; XREF OUT: 0x00003016:byte_3016
  FFF1A09A  FDC154            shll    #1, r5, r4
  FFF1A09D  4B64              add     r6, r4
  FFF1A09F  DC43              mov.w   [r4], r3
  FFF1A0A1  FE5265            mov.w   [r2, r6], r5
  FFF1A0A4  4335              sub     r3, r5
  FFF1A0A6  D345              mov.w   r5, [r4]
  FFF1A0A8  FE5265            mov.w   [r2, r6], r5
  FFF1A0AB  4B35              add     r3, r5
  FFF1A0AD  FE1265            mov.w   r5, [r2, r6]
  FFF1A0B0  06C90206          add     18h+var_C[sp].uw, r2
  FFF1A0B4  5F22              movu.w  r2, r2
  FFF1A0B6  76020002          cmp     #200h, r2
  FFF1A0BA  29D5              blt.b   loc_FFF1A08F  ; XREF OUT: 0xFFF1A08F:loc_FFF1A08F
  FFF1A0BC  B205              movu.b  18h+var_10[sp], r5
  FFF1A0BE  FBB2708BF8FF      mov.l   #unk_FFF88B70, r11  ; XREF OUT: 0xFFF88B70:unk_FFF88B70
  FFF1A0C4  7154FF            add     #-1, r5, r4
  FFF1A0C7  6C14              shll    #1, r4
  FFF1A0C9  FB52709DF8FF      mov.l   #unk_FFF89D70, r5  ; XREF OUT: 0xFFF89D70:unk_FFF89D70
  FFF1A0CF  5F11              movu.w  r1, r1
  FFF1A0D1  4B45              add     r4, r5
  FFF1A0D3  4B4B              add     r4, r11
  FFF1A0D5  A101              mov.l   r1, 18h+var_8[sp]
  FFF1A0D7  A10D              mov.l   r5, 18h+var_4[sp]
  FFF1A0D9  6619              mov.l   #1, r9
  FFF1A0DB  389300            bra.w   loc_FFF1A16E  ; XREF OUT: 0xFFF1A16E:loc_FFF1A16E
loc_FFF1A0DE:
  ; XREF IN: 0xFFF1A174(Code_Near_Jump)
  FFF1A0DE  A90D              mov.l   18h+var_4[sp], r5
  FFF1A0E0  DCBD              mov.w   [r11], r13
  FFF1A0E2  DC5C              mov.w   [r5], r12
  FFF1A0E4  6601              mov.l   #0, r1
  FFF1A0E6  E30B              mov.l   r11, 18h+var_18[sp]
loc_FFF1A0E8:
  ; XREF IN: 0xFFF1A15E(Code_Near_Jump)
  FFF1A0E8  FF2819            add     r1, r9, r8
  FFF1A0EB  5F88              movu.w  r8, r8
  FFF1A0ED  5D0B06            movu.w  18h+var_C[sp], r11
  FFF1A0F0  FF25A8            add     r10, r8, r5
  FFF1A0F3  4B1B              add     r1, r11
  FFF1A0F5  5F55              movu.w  r5, r5
  FFF1A0F7  FDC156            shll    #1, r5, r6
  FFF1A0FA  FF059B            sub     r9, r11, r5
  FFF1A0FD  5F55              movu.w  r5, r5
  FFF1A0FF  FBF216300000      mov.l   #byte_3016, r15  ; XREF OUT: 0x00003016:byte_3016
  FFF1A105  6C15              shll    #1, r5
  FFF1A107  4BF6              add     r15, r6
  FFF1A109  4B5F              add     r5, r15
  FFF1A10B  DC62              mov.w   [r6], r2
  FFF1A10D  DCF3              mov.w   [r15], r3
  FFF1A10F  4BA1              add     r10, r1
  FFF1A111  4391              sub     r9, r1
  FFF1A113  FF35D2            mul     r13, r2, r5
  FFF1A116  FF34C3            mul     r12, r3, r4
  FFF1A119  5F11              movu.w  r1, r1
  FFF1A11B  FF2754            add     r5, r4, r7
  FFF1A11E  FF34D3            mul     r13, r3, r4
  FFF1A121  FF35C2            mul     r12, r2, r5
  FFF1A124  FB2216300000      mov.l   #byte_3016, r2  ; XREF OUT: 0x00003016:byte_3016
  FFF1A12A  6C11              shll    #1, r1
  FFF1A12C  4354              sub     r5, r4
  FFF1A12E  4B12              add     r1, r2
  FFF1A130  6AE4              shar    #0Eh, r4
  FFF1A132  DC23              mov.w   [r2], r3
  FFF1A134  DF44              mov.w   r4, r4
  FFF1A136  FF0534            sub     r3, r4, r5
  FFF1A139  D365              mov.w   r5, [r6]
  FFF1A13B  DC25              mov.w   [r2], r5
  FFF1A13D  6AE7              shar    #0Eh, r7
  FFF1A13F  4B45              add     r4, r5
  FFF1A141  D3F5              mov.w   r5, [r15]
  FFF1A143  FB4216300000      mov.l   #byte_3016, r4  ; XREF OUT: 0x00003016:byte_3016
  FFF1A149  FE5845            mov.w   [r8, r4], r5
  FFF1A14C  4375              sub     r7, r5
  FFF1A14E  D325              mov.w   r5, [r2]
  FFF1A150  FE5845            mov.w   [r8, r4], r5
  FFF1A153  4B75              add     r7, r5
  FFF1A155  FE1845            mov.w   r5, [r8, r4]
  FFF1A158  5FB1              movu.w  r11, r1
  FFF1A15A  76010002          cmp     #200h, r1
  FFF1A15E  298A              blt.b   loc_FFF1A0E8  ; XREF OUT: 0xFFF1A0E8:loc_FFF1A0E8
  FFF1A160  A90D              mov.l   18h+var_4[sp], r5
  FFF1A162  EC0B              mov.l   18h+var_18[sp], r11
  FFF1A164  715512            add     #12h, r5, r5
  FFF1A167  A10D              mov.l   r5, 18h+var_4[sp]
  FFF1A169  71BB12            add     #12h, r11, r11
  FFF1A16C  6219              add     #1, r9
loc_FFF1A16E:
  ; XREF IN: 0xFFF1A0DB(Code_Near_Jump)
  FFF1A16E  06850904          cmp     18h+var_8[sp].l, r9
  FFF1A172  2805              bge.b   loc_FFF1A177  ; XREF OUT: 0xFFF1A177:loc_FFF1A177
  FFF1A174  386AFF            bra.w   loc_FFF1A0DE  ; XREF OUT: 0xFFF1A0DE:loc_FFF1A0DE
loc_FFF1A177:
  ; XREF IN: 0xFFF1A172(Code_Near_Jump)
  FFF1A177  5D0A06            movu.w  18h+var_C[sp], r10
loc_FFF1A17A:
  ; XREF IN: 0xFFF1A081(Code_Near_Jump)
  FFF1A17A  FDC1A5            shll    #1, r10, r5
  FFF1A17D  9185              mov.w   r5, 18h+var_C[sp]
  FFF1A17F  5F55              movu.w  r5, r5
  FFF1A181  76050002          cmp     #200h, r5
  FFF1A185  2A05              bgt.b   loc_FFF1A18A  ; XREF OUT: 0xFFF1A18A:loc_FFF1A18A
  FFF1A187  38FDFE            bra.w   loc_FFF1A084  ; XREF OUT: 0xFFF1A084:loc_FFF1A084
loc_FFF1A18A:
  ; XREF IN: 0xFFF1A185(Code_Near_Jump)
  FFF1A18A  FB5A0002          mov.l   #200h, r5
  FFF1A18E  725862FF          add     #-9Eh, r5, r8
  FFF1A192  B105              movu.b  18h+var_14[sp], r5
  FFF1A194  FB7252310000      mov.l   #byte_3152, r7  ; XREF OUT: 0x00003152:byte_3152
  FFF1A19A  754935            mov.l   #35h, r9 ; '5'
  FFF1A19D  FB6284AA0000      mov.l   #byte_AA84, r6  ; XREF OUT: 0x0000AA84:byte_AA84
  FFF1A1A3  6105              cmp     #0, r5
  FFF1A1A5  212A              bne.b   loc_FFF1A1CF  ; XREF OUT: 0xFFF1A1CF:loc_FFF1A1CF
loc_FFF1A1A7:
  ; XREF IN: 0xFFF1A1CB(Code_Near_Jump)
  FFF1A1A7  7185FF            add     #-1, r8, r5
  FFF1A1AA  5F55              movu.w  r5, r5
  FFF1A1AC  FB2216300000      mov.l   #byte_3016, r2  ; XREF OUT: 0x00003016:byte_3016
  FFF1A1B2  FD2973            mov.w   [r7+], r3
  FFF1A1B5  FE5524            mov.w   [r5, r2], r4
  FFF1A1B8  FF3133            mul     r3, r3, r1
  FFF1A1BB  4F44              mul     r4, r4
  FFF1A1BD  4B41              add     r4, r1
  FFF1A1BF  39ACFB            bsr.w   sub_FFF19D6B  ; XREF OUT: 0xFFF19D6B:sub_FFF19D6B
  FFF1A1C2  5F88              movu.w  r8, r8
  FFF1A1C4  FD2061            mov.b   r1, [r6+]
  FFF1A1C7  6018              sub     #1, r8
  FFF1A1C9  6019              sub     #1, r9
  FFF1A1CB  21DC              bne.b   loc_FFF1A1A7  ; XREF OUT: 0xFFF1A1A7:loc_FFF1A1A7
  FFF1A1CD  2E2C              bra.b   loc_FFF1A1F9  ; XREF OUT: 0xFFF1A1F9:loc_FFF1A1F9
loc_FFF1A1CF:
  ; XREF IN: 0xFFF1A1A5(Code_Near_Jump), 0xFFF1A1F7(Code_Near_Jump)
  FFF1A1CF  7184FF            add     #-1, r8, r4
  FFF1A1D2  FBA216300000      mov.l   #byte_3016, r10  ; XREF OUT: 0x00003016:byte_3016
  FFF1A1D8  5F44              movu.w  r4, r4
  FFF1A1DA  FD2973            mov.w   [r7+], r3
  FFF1A1DD  FE54A5            mov.w   [r4, r10], r5
  FFF1A1E0  FF3133            mul     r3, r3, r1
  FFF1A1E3  4F55              mul     r5, r5
  FFF1A1E5  4B51              add     r5, r1
  FFF1A1E7  3984FB            bsr.w   sub_FFF19D6B  ; XREF OUT: 0xFFF19D6B:sub_FFF19D6B
  FFF1A1EA  4861              add     [r6], r1
  FFF1A1EC  6811              shlr    #1, r1
  FFF1A1EE  5F88              movu.w  r8, r8
  FFF1A1F0  FD2061            mov.b   r1, [r6+]
  FFF1A1F3  6018              sub     #1, r8
  FFF1A1F5  6019              sub     #1, r9
  FFF1A1F7  21D8              bne.b   loc_FFF1A1CF  ; XREF OUT: 0xFFF1A1CF:loc_FFF1A1CF
loc_FFF1A1F9:
  ; XREF IN: 0xFFF1A1CD(Code_Near_Jump)
  FFF1A1F9  3F6D0E            rtsd    #38h, r6-r13
