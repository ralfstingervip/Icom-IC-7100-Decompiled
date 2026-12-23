; ============================================================================
; Function: sub_FFF5D853
; Address:  0xFFF5D853 - 0xFFF5DB4D (size=762 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6E8 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF5CF0D (sub_FFF5CF0D) [Code_Near_Call]
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF1AF11 (sub_FFF1AF11) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EFA0: 'C:\\IC-7100\\Gps'
; ============================================================================

sub_FFF5D853:
  ; XREF IN: 0xFFF5F6E8(Code_Near_Call)
  FFF5D853  6E6A              pushm   r6-r10
  FFF5D855  720068FF          add     #-98h, sp, sp
  FFF5D859  EF01              mov.l   sp, r1
  FFF5D85B  399FF5            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5D85E  FB428A160100      mov.l   #byte_1168A, r4  ; XREF OUT: 0x0001168A:byte_1168A
  FFF5D864  5845              movu.b  [r4], r5
  FFF5D866  FB86FF            mov.l   #-1, r8
  FFF5D869  6105              cmp     #0, r5
  FFF5D86B  200E              beq.b   loc_FFF5D879  ; XREF OUT: 0xFFF5D879:loc_FFF5D879
  FFF5D86D  6115              cmp     #1, r5
  FFF5D86F  2027              beq.b   loc_FFF5D896  ; XREF OUT: 0xFFF5D896:loc_FFF5D896
  FFF5D871  6125              cmp     #2, r5
  FFF5D873  3A5B02            beq.w   loc_FFF5DACE  ; XREF OUT: 0xFFF5DACE:loc_FFF5DACE
  FFF5D876  38D202            bra.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
loc_FFF5D879:
  ; XREF IN: 0xFFF5D86B(Code_Near_Jump)
  FFF5D879  FB72CC140000      mov.l   #byte_14CC, r7  ; XREF OUT: 0x000014CC:byte_14CC
  FFF5D87F  EC75              mov.l   [r7], r5
  FFF5D881  EC51              mov.l   [r5], r1
  FFF5D883  39823B            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5D886  754244            mov.l   #44h, r2 ; 'D'
  FFF5D889  39D5F6            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D88C  EC75              mov.l   [r7], r5
  FFF5D88E  EF18              mov.l   r1, r8
  FFF5D890  F856FF            mov.l   #-1, [r5]
  FFF5D893  38B502            bra.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
loc_FFF5D896:
  ; XREF IN: 0xFFF5D86F(Code_Near_Jump)
  FFF5D896  FB72CC140000      mov.l   #byte_14CC, r7  ; XREF OUT: 0x000014CC:byte_14CC
  FFF5D89C  EC74              mov.l   [r7], r4
  FFF5D89E  EC45              mov.l   [r4], r5
  FFF5D8A0  7505FF            cmp     #-1, r5
  FFF5D8A3  3B9700            bne.w   loc_FFF5D93A  ; XREF OUT: 0xFFF5D93A:loc_FFF5D93A
  FFF5D8A6  EF03              mov.l   sp, r3
  FFF5D8A8  FB12A0EFF9FF      mov.l   #aCIc7100Gps_0, r1; "C:\\IC-7100\\Gps"  ; XREF OUT: 0xFFF9EFA0:aCIc7100Gps_0
  FFF5D8AE  EF42              mov.l   r4, r2
  FFF5D8B0  392D3B            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5D8B3  754244            mov.l   #44h, r2 ; 'D'
  FFF5D8B6  39A8F6            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5D8B9  711800            add     #0, r1, r8
  FFF5D8BC  3B8C02            bne.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
  FFF5D8BF  710138            add     #98h+var_60, sp, r1
  FFF5D8C2  05E88C00          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF5D8C6  590138            movu.b  98h+var_60[sp], r1
  FFF5D8C9  FBA2D4140000      mov.l   #byte_14D4, r10  ; XREF OUT: 0x000014D4:byte_14D4
  FFF5D8CF  0589D0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D8D3  7215D007          add     #7D0h, r1, r5
  FFF5D8D7  590139            movu.b  98h+var_5F[sp], r1
  FFF5D8DA  D70523            mov.w   r5, 98h+var_52[sp]
  FFF5D8DD  057BD0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D8E1  C70144            mov.b   r1, 98h+var_54[sp]
  FFF5D8E4  59013A            movu.b  98h+var_5E[sp], r1
  FFF5D8E7  0571D0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D8EB  C70143            mov.b   r1, 98h+var_55[sp]
  FFF5D8EE  59013C            movu.b  98h+var_5C[sp], r1
  FFF5D8F1  0567D0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D8F5  C70142            mov.b   r1, 98h+var_56[sp]
  FFF5D8F8  59013D            movu.b  98h+var_5B[sp], r1
  FFF5D8FB  055DD0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D8FF  C70141            mov.b   r1, 98h+var_57[sp]
  FFF5D902  59013E            movu.b  98h+var_5A[sp], r1
  FFF5D905  0553D0FB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5D909  C70140            mov.b   r1, 98h+var_58[sp]
  FFF5D90C  710140            add     #98h+var_58, sp, r1
  FFF5D90F  0587D101          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF5D913  FB42D0140000      mov.l   #byte_14D0, r4  ; XREF OUT: 0x000014D0:byte_14D0
  FFF5D919  E341              mov.l   r1, [r4]
  FFF5D91B  FB42F03C0007      mov.l   #7003CF0h, r4
  FFF5D921  F9A60B00          mov.l   #0, 2Ch[r10]
  FFF5D925  F94601FF          mov.l   #-1, 4[r4]
  FFF5D929  FB12F83C0007      mov.l   #7003CF8h, r1
  FFF5D92F  754340            mov.l   #40h, r3 ; '@'
  FFF5D932  7542FF            mov.l   #-1, r2
  FFF5D935  7F88              sstr.b
  FFF5D937  381102            bra.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
loc_FFF5D93A:
  ; XREF IN: 0xFFF5D8A3(Code_Near_Jump)
  FFF5D93A  710548            add     #98h+var_50, sp, r5
  FFF5D93D  FBA2D4140000      mov.l   #byte_14D4, r10  ; XREF OUT: 0x000014D4:byte_14D4
  FFF5D943  E7A502            mov.l   r5, 8[r10]
  FFF5D946  F9A50637          mov.w   #37h, 0Ch[r10] ; '7'
  FFF5D94A  EC41              mov.l   [r4], r1
  FFF5D94C  EFA2              mov.l   r10, r2
  FFF5D94E  39283B            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D951  39BCF5            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D954  6101              cmp     #0, r1
  FFF5D956  3B5B01            bne.w   loc_FFF5DAB1  ; XREF OUT: 0xFFF5DAB1:loc_FFF5DAB1
  FFF5D959  59A40E            movu.b  0Eh[r10], r4
  FFF5D95C  6608              mov.l   #0, r8
  FFF5D95E  6134              cmp     #3, r4
  FFF5D960  3B4A01            bne.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D963  EDA90B            mov.l   2Ch[r10], r9
  FFF5D966  E5AA0C0B          mov.l   30h[r10], 2Ch[r10]
  FFF5D96A  72048000          add     #98h+var_18, sp, r4
  FFF5D96E  EC75              mov.l   [r7], r5
  FFF5D970  DDA606            mov.w   0Ch[r10], r6
  FFF5D973  E7A402            mov.l   r4, 8[r10]
  FFF5D976  F9A50614          mov.w   #14h, 0Ch[r10]
  FFF5D97A  EC51              mov.l   [r5], r1
  FFF5D97C  FB22D4140000      mov.l   #byte_14D4, r2  ; XREF OUT: 0x000014D4:byte_14D4
  FFF5D982  39F43A            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5D985  3988F5            bsr.w   sub_FFF5CF0D  ; XREF OUT: 0xFFF5CF0D:sub_FFF5CF0D
  FFF5D988  6101              cmp     #0, r1
  FFF5D98A  3B2001            bne.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D98D  755614            cmp     #14h, r6
  FFF5D990  2905              blt.b   loc_FFF5D995  ; XREF OUT: 0xFFF5D995:loc_FFF5D995
  FFF5D992  381801            bra.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
loc_FFF5D995:
  ; XREF IN: 0xFFF5D990(Code_Near_Jump)
  FFF5D995  59A50E            movu.b  0Eh[r10], r5
  FFF5D998  6115              cmp     #1, r5
  FFF5D99A  3B1001            bne.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D99D  59A30D            movu.b  0Dh[r10], r3
  FFF5D9A0  EDA102            mov.l   8[r10], r1
  FFF5D9A3  FB2288EFF9FF      mov.l   #unk_FFF9EF88, r2  ; XREF OUT: 0xFFF9EF88:unk_FFF9EF88
  FFF5D9A9  3930F8            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF5D9AC  6101              cmp     #0, r1
  FFF5D9AE  3AFC00            beq.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D9B1  755613            cmp     #13h, r6
  FFF5D9B4  2805              bge.b   loc_FFF5D9B9  ; XREF OUT: 0xFFF5D9B9:loc_FFF5D9B9
  FFF5D9B6  38F400            bra.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
loc_FFF5D9B9:
  ; XREF IN: 0xFFF5D9B4(Code_Near_Jump)
  FFF5D9B9  710151            add     #98h+var_47, sp, r1
  FFF5D9BC  6662              mov.l   #6, r2
  FFF5D9BE  05B2D4FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF5D9C2  6101              cmp     #0, r1
  FFF5D9C4  3AE600            beq.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D9C7  710148            add     #98h+var_50, sp, r1
  FFF5D9CA  6682              mov.l   #8, r2
  FFF5D9CC  05A4D4FB          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF5D9D0  6101              cmp     #0, r1
  FFF5D9D2  3AD800            beq.w   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5D9D5  710248            add     #98h+var_50, sp, r2
  FFF5D9D8  72019400          add     #98h+var_4, sp, r1
  FFF5D9DC  6643              mov.l   #4, r3
  FFF5D9DE  0533D5FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5D9E2  590494            movu.b  98h+var_4[sp], r4
  FFF5D9E5  71024C            add     #98h+var_4C, sp, r2
  FFF5D9E8  751464            mul     #64h, r4 ; 'd'
  FFF5D9EB  490495            add     98h+var_3[sp], r4
  FFF5D9EE  D70423            mov.w   r4, 98h+var_52[sp]
  FFF5D9F1  710144            add     #98h+var_54, sp, r1
  FFF5D9F4  6623              mov.l   #2, r3
  FFF5D9F6  051BD5FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5D9FA  71024E            add     #98h+var_4A, sp, r2
  FFF5D9FD  710143            add     #98h+var_55, sp, r1
  FFF5DA00  6623              mov.l   #2, r3
  FFF5DA02  050FD5FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5DA06  710251            add     #98h+var_47, sp, r2
  FFF5DA09  710142            add     #98h+var_56, sp, r1
  FFF5DA0C  6623              mov.l   #2, r3
  FFF5DA0E  0503D5FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5DA12  710253            add     #98h+var_45, sp, r2
  FFF5DA15  710141            add     #98h+var_57, sp, r1
  FFF5DA18  6623              mov.l   #2, r3
  FFF5DA1A  05F7D4FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5DA1E  710255            add     #98h+var_43, sp, r2
  FFF5DA21  710140            add     #98h+var_58, sp, r1
  FFF5DA24  6623              mov.l   #2, r3
  FFF5DA26  05EBD4FB          bsr.a   sub_FFF1AF11  ; XREF OUT: 0xFFF1AF11:sub_FFF1AF11
  FFF5DA2A  710140            add     #98h+var_58, sp, r1
  FFF5DA2D  0569D001          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF5DA31  EF17              mov.l   r1, r7
  FFF5DA33  7501FF            cmp     #-1, r1
  FFF5DA36  2074              beq.b   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
  FFF5DA38  FB42D0140000      mov.l   #byte_14D0, r4  ; XREF OUT: 0x000014D0:byte_14D0
  FFF5DA3E  068447            cmp     [r4].l, r7
  FFF5DA41  2218              bgeu.b  loc_FFF5DA59  ; XREF OUT: 0xFFF5DA59:loc_FFF5DA59
  FFF5DA43  FB42F03C0007      mov.l   #7003CF0h, r4
  FFF5DA49  A84D              mov.l   4[r4], r5
  FFF5DA4B  7505FF            cmp     #-1, r5
  FFF5DA4E  15                beq.s   loc_FFF5DA53  ; XREF OUT: 0xFFF5DA53:loc_FFF5DA53
  FFF5DA4F  4775              cmp     r7, r5
  FFF5DA51  2259              bgeu.b  loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
loc_FFF5DA53:
  ; XREF IN: 0xFFF5DA4E(Code_Near_Jump)
  FFF5DA53  E349              mov.l   r9, [r4]
  FFF5DA55  A04F              mov.l   r7, 4[r4]
  FFF5DA57  2E53              bra.b   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
loc_FFF5DA59:
  ; XREF IN: 0xFFF5DA41(Code_Near_Jump)
  FFF5DA59  FB32F83C0007      mov.l   #7003CF8h, r3
  FFF5DA5F  713104            add     #4, r3, r1
  FFF5DA62  6602              mov.l   #0, r2
loc_FFF5DA64:
  ; XREF IN: 0xFFF5DAA8(Code_Near_Jump)
  FFF5DA64  712401            add     #1, r2, r4
  FFF5DA67  068417            cmp     [r1].l, r7
  FFF5DA6A  2236              bgeu.b  loc_FFF5DAA0  ; XREF OUT: 0xFFF5DAA0:loc_FFF5DAA0
  FFF5DA6C  5B22              movu.b  r2, r2
  FFF5DA6E  FDC326            shll    #3, r2, r6
  FFF5DA71  6212              add     #1, r2
  FFF5DA73  FDC325            shll    #3, r2, r5
  FFF5DA76  6682              mov.l   #8, r2
  FFF5DA78  4342              sub     r4, r2
  FFF5DA7A  4B36              add     r3, r6
  FFF5DA7C  4B35              add     r3, r5
  FFF5DA7E  5B23              movu.b  r2, r3
  FFF5DA80  6C33              shll    #3, r3
  FFF5DA82  4765              cmp     r6, r5
  FFF5DA84  2A0A              bgt.b   loc_FFF5DA8E  ; XREF OUT: 0xFFF5DA8E:loc_FFF5DA8E
  FFF5DA86  EF51              mov.l   r5, r1
  FFF5DA88  EF62              mov.l   r6, r2
  FFF5DA8A  7F8F              smovf
  FFF5DA8C  2E0E              bra.b   loc_FFF5DA9A  ; XREF OUT: 0xFFF5DA9A:loc_FFF5DA9A
loc_FFF5DA8E:
  ; XREF IN: 0xFFF5DA84(Code_Near_Jump)
  FFF5DA8E  FF2153            add     r5, r3, r1
  FFF5DA91  FF2263            add     r6, r3, r2
  FFF5DA94  6011              sub     #1, r1
  FFF5DA96  6012              sub     #1, r2
  FFF5DA98  7F8B              smovb
loc_FFF5DA9A:
  ; XREF IN: 0xFFF5DA8C(Code_Near_Jump)
  FFF5DA9A  E369              mov.l   r9, [r6]
  FFF5DA9C  A06F              mov.l   r7, 4[r6]
  FFF5DA9E  2E0C              bra.b   loc_FFF5DAAA  ; XREF OUT: 0xFFF5DAAA:loc_FFF5DAAA
loc_FFF5DAA0:
  ; XREF IN: 0xFFF5DA6A(Code_Near_Jump)
  FFF5DAA0  EF42              mov.l   r4, r2
  FFF5DAA2  5B44              movu.b  r4, r4
  FFF5DAA4  6281              add     #8, r1
  FFF5DAA6  6184              cmp     #8, r4
  FFF5DAA8  29BC              blt.b   loc_FFF5DA64  ; XREF OUT: 0xFFF5DA64:loc_FFF5DA64
loc_FFF5DAAA:
  ; XREF IN: 0xFFF5D960(Code_Near_Jump), 0xFFF5D98A(Code_Near_Jump), 0xFFF5D992(Code_Near_Jump), 0xFFF5D99A(Code_Near_Jump), 0xFFF5D9AE(Code_Near_Jump), 0xFFF5D9B6(Code_Near_Jump), 0xFFF5D9C4(Code_Near_Jump), 0xFFF5D9D2(Code_Near_Jump), ... (+4)
  FFF5DAAA  E5AA0C0B          mov.l   30h[r10], 2Ch[r10]
  FFF5DAAE  389A00            bra.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
loc_FFF5DAB1:
  ; XREF IN: 0xFFF5D956(Code_Near_Jump)
  FFF5DAB1  76017EB9          cmp     #-4682h, r1
  FFF5DAB5  3B9300            bne.w   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
  FFF5DAB8  EC75              mov.l   [r7], r5
  FFF5DABA  EC51              mov.l   [r5], r1
  FFF5DABC  394939            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5DABF  754244            mov.l   #44h, r2 ; 'D'
  FFF5DAC2  399CF4            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5DAC5  EC75              mov.l   [r7], r5
  FFF5DAC7  EF18              mov.l   r1, r8
  FFF5DAC9  F856FF            mov.l   #-1, [r5]
  FFF5DACC  2E7C              bra.b   loc_FFF5DB48  ; XREF OUT: 0xFFF5DB48:loc_FFF5DB48
loc_FFF5DACE:
  ; XREF IN: 0xFFF5D873(Code_Near_Jump)
  FFF5DACE  710138            add     #98h+var_60, sp, r1
  FFF5DAD1  05D98A00          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF5DAD5  590138            movu.b  98h+var_60[sp], r1
  FFF5DAD8  FBA2D4140000      mov.l   #byte_14D4, r10  ; XREF OUT: 0x000014D4:byte_14D4
  FFF5DADE  057ACEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DAE2  7215D007          add     #7D0h, r1, r5
  FFF5DAE6  590139            movu.b  98h+var_5F[sp], r1
  FFF5DAE9  D70523            mov.w   r5, 98h+var_52[sp]
  FFF5DAEC  056CCEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DAF0  C70144            mov.b   r1, 98h+var_54[sp]
  FFF5DAF3  59013A            movu.b  98h+var_5E[sp], r1
  FFF5DAF6  0562CEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DAFA  C70143            mov.b   r1, 98h+var_55[sp]
  FFF5DAFD  59013C            movu.b  98h+var_5C[sp], r1
  FFF5DB00  0558CEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DB04  C70142            mov.b   r1, 98h+var_56[sp]
  FFF5DB07  59013D            movu.b  98h+var_5B[sp], r1
  FFF5DB0A  054ECEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DB0E  C70141            mov.b   r1, 98h+var_57[sp]
  FFF5DB11  59013E            movu.b  98h+var_5A[sp], r1
  FFF5DB14  0544CEFB          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF5DB18  C70140            mov.b   r1, 98h+var_58[sp]
  FFF5DB1B  710140            add     #98h+var_58, sp, r1
  FFF5DB1E  0578CF01          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF5DB22  FB42D0140000      mov.l   #byte_14D0, r4  ; XREF OUT: 0x000014D0:byte_14D0
  FFF5DB28  E341              mov.l   r1, [r4]
  FFF5DB2A  FB42F03C0007      mov.l   #7003CF0h, r4
  FFF5DB30  F9A60B00          mov.l   #0, 2Ch[r10]
  FFF5DB34  F94601FF          mov.l   #-1, 4[r4]
  FFF5DB38  FB12F83C0007      mov.l   #7003CF8h, r1
  FFF5DB3E  754340            mov.l   #40h, r3 ; '@'
  FFF5DB41  7542FF            mov.l   #-1, r2
  FFF5DB44  7F88              sstr.b
  FFF5DB46  6608              mov.l   #0, r8
loc_FFF5DB48:
  ; XREF IN: 0xFFF5D876(Code_Near_Jump), 0xFFF5D893(Code_Near_Jump), 0xFFF5D8BC(Code_Near_Jump), 0xFFF5D937(Code_Near_Jump), 0xFFF5DAAE(Code_Near_Jump), 0xFFF5DAB5(Code_Near_Jump), 0xFFF5DACC(Code_Near_Jump)
  FFF5DB48  EF81              mov.l   r8, r1
  FFF5DB4A  3F6A2B            rtsd    #0ACh, r6-r10
