; ============================================================================
; Function: sub_FFF1D8CA
; Address:  0xFFF1D8CA - 0xFFF1DA7C (size=434 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DED1 (sub_FFF1DECF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1D88D (sub_FFF1D88D) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1D874 (sub_FFF1D874) [Code_Near_Call]
; ============================================================================

sub_FFF1D8CA:
  ; XREF IN: 0xFFF1DED1(Code_Near_Call)
  FFF1D8CA  6E68              pushm   r6-r8
  FFF1D8CC  7100F0            add     #-10h, sp, sp
  FFF1D8CF  7FB8              clrpsw  i
loc_FFF1D8D1:
  ; XREF IN: 0xFFF1D8D6(Code_Near_Jump)
  FFF1D8D1  FD6A05            mvfc    psw, r5
  FFF1D8D4  7D05              btst    #10h, r5
  FFF1D8D6  21FB              bne.b   loc_FFF1D8D1  ; XREF OUT: 0xFFF1D8D1:loc_FFF1D8D1
  FFF1D8D8  FB22BCB50000      mov.l   #byte_B5BC, r2  ; XREF OUT: 0x0000B5BC:byte_B5BC
  FFF1D8DE  EF01              mov.l   sp, r1
  FFF1D8E0  6633              mov.l   #3, r3
  FFF1D8E2  7F8F              smovf
  FFF1D8E4  7FA8              setpsw  i
  FFF1D8E6  B009              movu.b  10h+var_F[sp], r1
  FFF1D8E8  6101              cmp     #0, r1
  FFF1D8EA  210D              bne.b   loc_FFF1D8F7  ; XREF OUT: 0xFFF1D8F7:loc_FFF1D8F7
  FFF1D8EC  6606              mov.l   #0, r6
  FFF1D8EE  FB82FCAA0000      mov.l   #byte_AAFC, r8  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1D8F4  380501            bra.w   loc_FFF1D9F9  ; XREF OUT: 0xFFF1D9F9:loc_FFF1D9F9
loc_FFF1D8F7:
  ; XREF IN: 0xFFF1D8EA(Code_Near_Jump)
  FFF1D8F7  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1D8FD  EF58              mov.l   r5, r8
  FFF1D8FF  F452              btst    #2, [r5].b
  FFF1D901  3BF600            bne.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
  FFF1D904  3989FF            bsr.w   sub_FFF1D88D  ; XREF OUT: 0xFFF1D88D:sub_FFF1D88D
  FFF1D907  8101              mov.b   r1, 10h+var_C[sp]
  FFF1D909  B105              movu.b  10h+var_C[sp], r5
  FFF1D90B  7555FF            cmp     #-1, r5
  FFF1D90E  3AE900            beq.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
  FFF1D911  B105              movu.b  10h+var_C[sp], r5
  FFF1D913  6115              cmp     #1, r5
  FFF1D915  2112              bne.b   loc_FFF1D927  ; XREF OUT: 0xFFF1D927:loc_FFF1D927
  FFF1D917  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1D91D  B2B5              movu.b  0Ah[r3], r5
  FFF1D91F  6115              cmp     #1, r5
  FFF1D921  16                beq.s   loc_FFF1D927  ; XREF OUT: 0xFFF1D927:loc_FFF1D927
  FFF1D922  6125              cmp     #2, r5
  FFF1D924  3BD300            bne.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
loc_FFF1D927:
  ; XREF IN: 0xFFF1D915(Code_Near_Jump), 0xFFF1D921(Code_Near_Jump)
  FFF1D927  B103              movu.b  10h+var_C[sp], r3
  FFF1D929  FB52C8FAF7FF      mov.l   #unk_FFF7FAC8, r5  ; XREF OUT: 0xFFF7FAC8:unk_FFF7FAC8
  FFF1D92F  FE6354            mov.l   [r3, r5], r4
  FFF1D932  5845              movu.b  [r4], r5
  FFF1D934  4405              cmp     10h+var_10[sp], r5
  FFF1D936  3BC100            bne.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
  FFF1D939  058735FF          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF1D93D  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1D943  5A354A02          movu.b  24Ah[r3], r5
  FFF1D947  6101              cmp     #0, r1
  FFF1D949  FCDB41            scne.l  r4
  FFF1D94C  8204              mov.b   r4, 10h+var_8[sp]
  FFF1D94E  6105              cmp     #0, r5
  FFF1D950  FCDB51            scne.l  r5
  FFF1D953  6104              cmp     #0, r4
  FFF1D955  12                beq.s   loc_FFF1D95F  ; XREF OUT: 0xFFF1D95F:loc_FFF1D95F
  FFF1D956  B105              movu.b  10h+var_C[sp], r5
  FFF1D958  6135              cmp     #3, r5
  FFF1D95A  3B9D00            bne.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
  FFF1D95D  2E0C              bra.b   loc_FFF1D969  ; XREF OUT: 0xFFF1D969:loc_FFF1D969
loc_FFF1D95F:
  ; XREF IN: 0xFFF1D955(Code_Near_Jump)
  FFF1D95F  6105              cmp     #0, r5
  FFF1D961  10                beq.s   loc_FFF1D969  ; XREF OUT: 0xFFF1D969:loc_FFF1D969
  FFF1D962  B105              movu.b  10h+var_C[sp], r5
  FFF1D964  6125              cmp     #2, r5
  FFF1D966  3B9100            bne.w   loc_FFF1D9F7  ; XREF OUT: 0xFFF1D9F7:loc_FFF1D9F7
loc_FFF1D969:
  ; XREF IN: 0xFFF1D95D(Code_Near_Jump), 0xFFF1D961(Code_Near_Jump)
  FFF1D969  EF02              mov.l   sp, r2
  FFF1D96B  FB12E4B10000      mov.l   #byte_B1E4, r1  ; XREF OUT: 0x0000B1E4:byte_B1E4
  FFF1D971  6633              mov.l   #3, r3
  FFF1D973  EF17              mov.l   r1, r7
  FFF1D975  0586DC05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D979  6101              cmp     #0, r1
  FFF1D97B  2177              bne.b   loc_FFF1D9F2  ; XREF OUT: 0xFFF1D9F2:loc_FFF1D9F2
  FFF1D97D  6601              mov.l   #0, r1
  FFF1D97F  8301              mov.b   r1, 10h+var_4[sp]
  FFF1D981  F484              btst    #4, [r8].b
  FFF1D983  204F              beq.b   loc_FFF1D9D2  ; XREF OUT: 0xFFF1D9D2:loc_FFF1D9D2
  FFF1D985  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1D98B  B95A              movu.w  0Ah[r5], r2
  FFF1D98D  6611              mov.l   #1, r1
  FFF1D98F  8301              mov.b   r1, 10h+var_4[sp]
  FFF1D991  755226            cmp     #26h, r2 ; '&'
  FFF1D994  2119              bne.b   loc_FFF1D9AD  ; XREF OUT: 0xFFF1D9AD:loc_FFF1D9AD
  FFF1D996  FB321E340000      mov.l   #byte_341E, r3  ; XREF OUT: 0x0000341E:byte_341E
  FFF1D99C  5C35              movu.w  [r3], r5
  FFF1D99E  FB42381DF8FF      mov.l   #unk_FFF81D38, r4  ; XREF OUT: 0xFFF81D38:unk_FFF81D38
  FFF1D9A4  6C55              shll    #5, r5
  FFF1D9A6  FEC545            movu.b  [r5, r4], r5
  FFF1D9A9  6135              cmp     #3, r5
  FFF1D9AB  2023              beq.b   loc_FFF1D9CE  ; XREF OUT: 0xFFF1D9CE:loc_FFF1D9CE
loc_FFF1D9AD:
  ; XREF IN: 0xFFF1D994(Code_Near_Jump)
  FFF1D9AD  755238            cmp     #38h, r2 ; '8'
  FFF1D9B0  210E              bne.b   loc_FFF1D9BE  ; XREF OUT: 0xFFF1D9BE:loc_FFF1D9BE
  FFF1D9B2  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1D9B8  5845              movu.b  [r4], r5
  FFF1D9BA  6115              cmp     #1, r5
  FFF1D9BC  2012              beq.b   loc_FFF1D9CE  ; XREF OUT: 0xFFF1D9CE:loc_FFF1D9CE
loc_FFF1D9BE:
  ; XREF IN: 0xFFF1D9B0(Code_Near_Jump)
  FFF1D9BE  75523C            cmp     #3Ch, r2 ; '<'
  FFF1D9C1  2111              bne.b   loc_FFF1D9D2  ; XREF OUT: 0xFFF1D9D2:loc_FFF1D9D2
  FFF1D9C3  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1D9C9  5845              movu.b  [r4], r5
  FFF1D9CB  6115              cmp     #1, r5
  FFF1D9CD  1D                bne.s   loc_FFF1D9D2  ; XREF OUT: 0xFFF1D9D2:loc_FFF1D9D2
loc_FFF1D9CE:
  ; XREF IN: 0xFFF1D9AB(Code_Near_Jump), 0xFFF1D9BC(Code_Near_Jump)
  FFF1D9CE  6621              mov.l   #2, r1
  FFF1D9D0  8301              mov.b   r1, 10h+var_4[sp]
loc_FFF1D9D2:
  ; XREF IN: 0xFFF1D983(Code_Near_Jump), 0xFFF1D9C1(Code_Near_Jump), 0xFFF1D9CD(Code_Near_Jump)
  FFF1D9D2  FB2216DA0000      mov.l   #byte_DA16, r2  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF1D9D8  FB3251B5F9FF      mov.l   #unk_FFF9B551, r3  ; XREF OUT: 0xFFF9B551:unk_FFF9B551
  FFF1D9DE  B324              movu.b  0Ch[r2], r4
  FFF1D9E0  FEC135            movu.b  [r1, r3], r5
  FFF1D9E3  6646              mov.l   #4, r6
  FFF1D9E5  4754              cmp     r5, r4
  FFF1D9E7  2918              blt.b   loc_FFF1D9FF  ; XREF OUT: 0xFFF1D9FF:loc_FFF1D9FF
  FFF1D9E9  6636              mov.l   #3, r6
  FFF1D9EB  F08C              bclr    #4, [r8].b
  FFF1D9ED  3C2C00            mov.b   #0, 0Ch[r2]
  FFF1D9F0  2E0F              bra.b   loc_FFF1D9FF  ; XREF OUT: 0xFFF1D9FF:loc_FFF1D9FF
loc_FFF1D9F2:
  ; XREF IN: 0xFFF1D97B(Code_Near_Jump)
  FFF1D9F2  6626              mov.l   #2, r6
  FFF1D9F4  F483              btst    #3, [r8].b
  FFF1D9F6  11                beq.s   loc_FFF1D9FF  ; XREF OUT: 0xFFF1D9FF:loc_FFF1D9FF
loc_FFF1D9F7:
  ; XREF IN: 0xFFF1D901(Code_Near_Jump), 0xFFF1D90E(Code_Near_Jump), 0xFFF1D924(Code_Near_Jump), 0xFFF1D936(Code_Near_Jump), 0xFFF1D95A(Code_Near_Jump), 0xFFF1D966(Code_Near_Jump)
  FFF1D9F7  6616              mov.l   #1, r6
loc_FFF1D9F9:
  ; XREF IN: 0xFFF1D8F4(Code_Near_Jump)
  FFF1D9F9  FB72E4B10000      mov.l   #byte_B1E4, r7  ; XREF OUT: 0x0000B1E4:byte_B1E4
loc_FFF1D9FF:
  ; XREF IN: 0xFFF1D9E7(Code_Near_Jump), 0xFFF1D9F0(Code_Near_Jump), 0xFFF1D9F6(Code_Near_Jump)
  FFF1D9FF  EF02              mov.l   sp, r2
  FFF1DA01  EF71              mov.l   r7, r1
  FFF1DA03  6633              mov.l   #3, r3
  FFF1DA05  7F8F              smovf
  FFF1DA07  6116              cmp     #1, r6
  FFF1DA09  2010              beq.b   loc_FFF1DA19  ; XREF OUT: 0xFFF1DA19:loc_FFF1DA19
  FFF1DA0B  6126              cmp     #2, r6
  FFF1DA0D  201F              beq.b   loc_FFF1DA2C  ; XREF OUT: 0xFFF1DA2C:loc_FFF1DA2C
  FFF1DA0F  6136              cmp     #3, r6
  FFF1DA11  2033              beq.b   loc_FFF1DA44  ; XREF OUT: 0xFFF1DA44:loc_FFF1DA44
  FFF1DA13  6146              cmp     #4, r6
  FFF1DA15  203E              beq.b   loc_FFF1DA53  ; XREF OUT: 0xFFF1DA53:loc_FFF1DA53
  FFF1DA17  2E4B              bra.b   loc_FFF1DA62  ; XREF OUT: 0xFFF1DA62:loc_FFF1DA62
loc_FFF1DA19:
  ; XREF IN: 0xFFF1DA09(Code_Near_Jump)
  FFF1DA19  F083              bset    #3, [r8].b
  FFF1DA1B  F082              bset    #2, [r8].b
  FFF1DA1D  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DA23  F84400            mov.b   #0, [r4]
  FFF1DA26  F487              btst    #7, [r8].b
  FFF1DA28  2047              beq.b   loc_FFF1DA6F  ; XREF OUT: 0xFFF1DA6F:loc_FFF1DA6F
  FFF1DA2A  2E48              bra.b   loc_FFF1DA72  ; XREF OUT: 0xFFF1DA72:loc_FFF1DA72
loc_FFF1DA2C:
  ; XREF IN: 0xFFF1DA0D(Code_Near_Jump)
  FFF1DA2C  F083              bset    #3, [r8].b
  FFF1DA2E  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DA34  F84430            mov.b   #30h, [r4] ; '0'
  FFF1DA37  FB4207AB0000      mov.l   #byte_AB07, r4  ; XREF OUT: 0x0000AB07:byte_AB07
  FFF1DA3D  F08A              bclr    #2, [r8].b
  FFF1DA3F  F844FF            mov.b   #-1, [r4]
  FFF1DA42  2E30              bra.b   loc_FFF1DA72  ; XREF OUT: 0xFFF1DA72:loc_FFF1DA72
loc_FFF1DA44:
  ; XREF IN: 0xFFF1DA11(Code_Near_Jump)
  FFF1DA44  F083              bset    #3, [r8].b
  FFF1DA46  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DA4C  F08A              bclr    #2, [r8].b
  FFF1DA4E  F84431            mov.b   #31h, [r4] ; '1'
  FFF1DA51  2E21              bra.b   loc_FFF1DA72  ; XREF OUT: 0xFFF1DA72:loc_FFF1DA72
loc_FFF1DA53:
  ; XREF IN: 0xFFF1DA15(Code_Near_Jump)
  FFF1DA53  F083              bset    #3, [r8].b
  FFF1DA55  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DA5B  F08A              bclr    #2, [r8].b
  FFF1DA5D  F84400            mov.b   #0, [r4]
  FFF1DA60  2E12              bra.b   loc_FFF1DA72  ; XREF OUT: 0xFFF1DA72:loc_FFF1DA72
loc_FFF1DA62:
  ; XREF IN: 0xFFF1DA17(Code_Near_Jump)
  FFF1DA62  F08B              bclr    #3, [r8].b
  FFF1DA64  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1DA6A  F08A              bclr    #2, [r8].b
  FFF1DA6C  F84400            mov.b   #0, [r4]
loc_FFF1DA6F:
  ; XREF IN: 0xFFF1DA28(Code_Near_Jump)
  FFF1DA6F  3905FE            bsr.w   sub_FFF1D874  ; XREF OUT: 0xFFF1D874:sub_FFF1D874
loc_FFF1DA72:
  ; XREF IN: 0xFFF1DA2A(Code_Near_Jump), 0xFFF1DA42(Code_Near_Jump), 0xFFF1DA51(Code_Near_Jump), 0xFFF1DA60(Code_Near_Jump)
  FFF1DA72  F483              btst    #3, [r8].b
  FFF1DA74  FCDB52            scgeu.l r5
  FFF1DA77  EF51              mov.l   r5, r1
  FFF1DA79  3F6807            rtsd    #1Ch, r6-r8
