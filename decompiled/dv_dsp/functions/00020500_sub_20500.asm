; ============================================================================
; Function: sub_20500
; Address:  0x00020500 - 0x00020981 (size=1153 bytes, chunks=1)
; Callers (1):
;   <- 0x00020C55 (sub_20B31) [Code_Near_Call]
; Callees (9):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x00020087 (sub_20087) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
;   -> 0x00024585 (sub_24585) [Code_Near_Call]
;   -> 0x00020144 (sub_20144) [Code_Near_Call]
;   -> 0x000201FE (sub_201FE) [Code_Near_Call]
;   -> 0x000202B2 (sub_202B2) [Code_Near_Call]
;   -> 0x0002036D (sub_2036D) [Code_Near_Call]
; Strings referenced (1):
;   0x000000D4: '2.00-0000'
; ============================================================================

sub_20500:
  ; XREF IN: 0x00020C55(Code_Near_Call)
  00020500  3876              psh     T3, T2
  00020502  50D5              pshboth XAR5
  00020504  50F5              pshboth XAR7
  00020506  50E5              pshboth XAR6
  00020508  4EA2              aadd    #-5Eh, SP
  0002050A  EB70B5            mov     XAR3, dbl(TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  0002050D  EDE8BF            mov     dbl(@dword_E8), XAR3  ; XREF OUT: 0x000000E8:dword_E8
  00020510  EB74A5            mov     XAR2, dbl(BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  00020513  EB7CB5            mov     XAR3, dbl(REA0H)  ; XREF OUT: 0x0000007C:MMR_REA0H
  00020516  EC21FE            amar    *AR1, XAR7
  00020519  EDE0BF            mov     dbl(@g_dv_dsp_ver_2+0Ch), XAR3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000E0
  0002051C  EDD0AF            mov     dbl(@g_dv_dsp_ver_1+10h), XAR2; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000D0
  0002051F  B0EC              mov     @word_EC << #16, AC0  ; XREF OUT: 0x000000EC:word_EC
  00020521  EB84B5            mov     XAR3, dbl(REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
  00020524  EC01DE            amar    *AR0, XAR5
  00020527  EDDCBF            mov     dbl(@g_dv_dsp_ver_2+8), XAR3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000DC
  0002052A  EB90A5            mov     XAR2, dbl(DBIER1)  ; XREF OUT: 0x00000090:MMR_DBIER1
  0002052D  A9E6              mov     @g_dv_dsp_ver_2+12h, AR1; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000E6
  0002052F  BC7A              mov     hi(AC0), RSA0L  ; XREF OUT: 0x0000007A:MMR_RSA0L
  00020531  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00020534  EB88B5            mov     XAR3, dbl(RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00020537  C478              mov     T0, RSA0H  ; XREF OUT: 0x00000078:MMR_RSA0H
  00020539  EB6CC5            mov     XAR4, dbl(BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  0002053C  E63400            mov     #0, BRC0  ; XREF OUT: 0x00000034:MMR_BRC0
  0002053F  E64A00            mov     #0, AC2H  ; XREF OUT: 0x0000004A:MMR_AC2H
  00020542  E64800            mov     #0, AC2L  ; XREF OUT: 0x00000048:MMR_AC2L
  00020545  EDCCAF            mov     dbl(@g_dv_dsp_ver_1+0Ch), XAR2; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000CC
  00020548  E64600            mov     #0, T3  ; XREF OUT: 0x00000046:MMR_T3
  0002054B  EDD8BF            mov     dbl(@g_dv_dsp_ver_2+4), XAR3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000D8
  0002054E  E64400            mov     #0, T2  ; XREF OUT: 0x00000044:MMR_T2
  00020551  E64000            mov     #0, T0  ; XREF OUT: 0x00000040:MMR_T0
  00020554  E63E00            mov     #0, @dword_3C+2  ; XREF OUT: 0x0000003E
  00020557  E63200            mov     #0, BK03  ; XREF OUT: 0x00000032:MMR_BK03
  0002055A  C980              mov     AR1, RSA1H  ; XREF OUT: 0x00000080:MMR_RSA1H
  0002055C  EB8CB5            mov     XAR3, dbl(IFR1)  ; XREF OUT: 0x0000008C:MMR_IFR1
  0002055F  E63C00            mov     #0, XPC  ; XREF OUT: 0x0000003C:dword_3C
  00020562  E63A00            mov     #0, PMST  ; XREF OUT: 0x0000003A
  00020565  5350              || mov T1, hi(AC0)
  00020567  EB94A5            mov     XAR2, dbl(IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  0002056A  1B0010            || or #0, AC0, AC1
  0002056D  EDD4BF            mov     dbl(@g_dv_dsp_ver_2), XAR3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000D4:g_dv_dsp_ver_2
  00020570  FB387D00          mov     #7D00h, REA0L  ; XREF OUT: 0x00000038:dword_38
  00020574  E6360A            mov     #0Ah, RSA0L  ; XREF OUT: 0x00000036
  00020577  EB9CB5            mov     XAR3, dbl(SPH)  ; XREF OUT: 0x0000009C:MMR_SPH
  0002057A  111820            || exp AC1, T2
  0002057D  EDC8AF            mov     dbl(@g_dv_dsp_ver_1+8), XAR2; DV DSP version string 1 (UTF-16BE): '1.00-0000'  ; XREF OUT: 0x000000C8
  00020580  ED84BF            mov     dbl(REA1H), XAR3  ; XREF OUT: 0x00000084:MMR_REA1H
  00020583  A7E4              mov     @g_dv_dsp_ver_2+10h, T3; DV DSP version string 2 (UTF-16BE): '2.00-0000'  ; XREF OUT: 0x000000E4
  00020585  3DF8              || mov #0Fh, AR0
  00020587  EC429E            amar    T1, XAR1  ; XREF OUT: 0x00000042:MMR_T1
  0002058A  5D09              || sfts AC0, T2
  0002058C  7A5B950A          mov     #5B95h << #16, AC0
  00020590  4505              || mov hi(AC0), T1
  00020592  EB98A5            mov     XAR2, dbl(SSP)  ; XREF OUT: 0x00000098:MMR_SSP
  00020595  3D04              || mov #0, T0
  00020597  E66100            mov     #0, *AR3
  0002059A  2768              || sub T2, AR0
  0002059C  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000205A0  C4A0              mov     T0, @dword_A0  ; XREF OUT: 0x000000A0:dword_A0
  000205A2  ED6C9F            mov     dbl(BSAC), XAR1  ; XREF OUT: 0x0000006C:MMR_BSAC
  000205A5  ED708F            mov     dbl(TRN1), XAR0  ; XREF OUT: 0x00000070:MMR_TRN1
  000205A8  EC4CAE            amar    AC2G, XAR2  ; XREF OUT: 0x0000004C:MMR_AC2G
  000205AB  08FAD9            call    sub_20087  ; XREF OUT: 0x00020087:sub_20087
  000205AE  ED90BF            mov     dbl(DBIER1), XAR3  ; XREF OUT: 0x00000090:MMR_DBIER1
  000205B1  B07A              mov     RSA0L << #16, AC0  ; XREF OUT: 0x0000007A:MMR_RSA0L
  000205B3  EBA4B5            mov     XAR3, dbl(@dword_A4)  ; XREF OUT: 0x000000A4:dword_A4
  000205B6  3D09              || mov #0, AR1
  000205B8  7A02001A          mov     #200h << #16, AC1
  000205BC  79154200          mpyk    #1542h, AC0
  000205C0  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  000205C2  EC4CBE            amar    AC2G, XAR3  ; XREF OUT: 0x0000004C:MMR_AC2G
  000205C5  2710              || sub AC1, AC0
  000205C7  BC7A              mov     hi(AC0), RSA0L  ; XREF OUT: 0x0000007A:MMR_RSA0L
  000205C9  3D09              || mov #0, AR1
  000205CB  C9B4              mov     AR1, @dword_B4  ; XREF OUT: 0x000000B4:dword_B4
  000205CD  EBA8B5            mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  000205D0  3D00              || mov #0, AC0
  000205D2  EBB008            mov     AC0, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  000205D5  EB9008            mov     AC0, dbl(DBIER1)  ; XREF OUT: 0x00000090:MMR_DBIER1
loc_205D8:
  ; XREF IN: 0x000208DF(Code_Near_Jump)
  000205D8  EDE108            mov     dbl(*AR7), AC0
  000205DB  ED74BF            mov     dbl(BRS1), XAR3  ; XREF OUT: 0x00000074:MMR_BRS1
  000205DE  EDA108            mov     dbl(*AR5), AC0
  000205E1  110810            || exp AC0, T1
  000205E4  AA78              mov     RSA0H, AR2  ; XREF OUT: 0x00000078:MMR_RSA0H
  000205E6  110820            || exp AC0, T2
  000205E9  266A              sub     T2, AR2
  000205EB  EDA108            mov     dbl(*AR5), AC0
  000205EE  D86195            sub     T1, *AR3, AR1
  000205F1  5D09              || sfts AC0, T2
  000205F3  EDE108            mov     dbl(*AR7), AC0
  000205F6  4504              || mov hi(AC0), T0
  000205F8  22A5              mov     AR2, T1
  000205FA  5D05              || sfts AC0, T1
  000205FC  EC20AE            amar    AR0, XAR2  ; XREF OUT: 0x00000020:MMR_AR0
  000205FF  4508              || mov hi(AC0), AR0
  00020601  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020605  ED70BF            mov     dbl(TRN1), XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  00020608  AA61              mov     *AR3, AR2
  0002060A  ED6CBF            mov     dbl(BSAC), XAR3  ; XREF OUT: 0x0000006C:MMR_BSAC
  0002060D  ED9008            mov     dbl(DBIER1), AC0  ; XREF OUT: 0x00000090:MMR_DBIER1
  00020610  7A40001A          mov     #4000h << #16, AC1
  00020614  3500              || neg AC0
  00020616  CA30              mov     AR2, SP  ; XREF OUT: 0x00000030:word_30
  00020618  11050A            || sfts AC0, #10
  0002061B  AA61              mov     *AR3, AR2
  0002061D  2346              || mov T0, T2
  0002061F  ED98BF            mov     dbl(SSP), XAR3  ; XREF OUT: 0x00000098:MMR_SSP
  00020622  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  00020624  2501              || add AC0, AC1
  00020626  4663              bset    FRCT
  00020628  111500            || sfts AC1, #0, AC0
  0002062B  CA28              mov     AR2, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  0002062D  110800            || exp AC0, T0
  00020630  B0A0              mov     @dword_A0 << #16, AC0  ; XREF OUT: 0x000000A0:dword_A0
  00020632  4319              || sub #1, AR1
  00020634  AA61              mov     *AR3, AR2
  00020636  5908              || mpy T2, AC0
  00020638  ED94BF            mov     dbl(IVPH), XAR3  ; XREF OUT: 0x00000094:MMR_IVPH
  0002063B  1A0020            or      #0, AC0, AC2
  0002063E  C920              mov     AR1, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  00020640  112810            || exp AC2, T1
  00020643  D64299            add     T1, AR1  ; XREF OUT: 0x00000042:MMR_T1
  00020646  CA2E              mov     AR2, AR7  ; XREF OUT: 0x0000002E:MMR_AR7
  00020648  5D05              || sfts AC0, T1
  0002064A  AA61              mov     *AR3, AR2
  0002064C  2759              || sub T1, AR1
  0002064E  76FFE298          mov     #-1Eh, AR1
  00020652  2395              || mov AR1, T1
  00020654  CA24              mov     AR2, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  00020656  2649              sub     T0, AR1
  00020658  4662              bclr    FRCT
  0002065A  5D51              || sfts AC1, T0
  0002065C  4418              mov     hi(AC1), AR0
  0002065E  EC2AAE            amar    AR5, XAR2  ; XREF OUT: 0x0000002A:MMR_AR5
  00020661  4504              || mov hi(AC0), T0
  00020663  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020667  E62A0F            mov     #0Fh, AR5  ; XREF OUT: 0x0000002A:MMR_AR5
  0002066A  9E84              xccpart T0 == #0
  0002066C  7A80000A          mov     #-8000h << #16, AC0
  00020670  9E84              xccpart T0 == #0
  00020672  040414            bcc     loc_20689, T0 == #0  ; XREF OUT: 0x00020689:loc_20689
  00020675  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  00020677  6C0240D0          call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  0002067B  104500            sfts    AC0, #0, AC1
  0002067E  101810            exp     AC1, T1
  00020681  3DF9              || mov #0Fh, AR1
  00020683  2659              sub     T1, AR1
  00020685  C92A              mov     AR1, AR5  ; XREF OUT: 0x0000002A:MMR_AR5
  00020687  5D05              || sfts AC0, T1
loc_20689:
  ; XREF IN: 0x00020672(Code_Near_Jump)
  00020689  A528              mov     AR4, T1  ; XREF OUT: 0x00000028:MMR_AR4
  0002068B  BCB6              mov     hi(AC0), @dword_B4+2  ; XREF OUT: 0x000000B6
  0002068D  4375              || sub #7, T1
  0002068F  B030              mov     SP << #16, AC0  ; XREF OUT: 0x00000030:word_30
  00020691  5C05              sfts    AC0, T1
  00020693  4409              mov     hi(AC0), AR1
  00020695  2290              mov     AR1, AC0
  00020697  10050E            sfts    AC0, #14
  0002069A  A97A              mov     RSA0L, AR1  ; XREF OUT: 0x0000007A:MMR_RSA0L
  0002069C  3501              || neg AC0, AC1
  0002069E  1A0021            or      #0, AC1, AC2
  000206A1  5290              mov     AR1, hi(AC0)
  000206A3  2402              add     AC0, AC2
  000206A5  4429              mov     hi(AC2), AR1
  000206A7  76020098          mov     #200h, AR1
  000206AB  2392              || mov AR1, AC2
  000206AD  EBB808            mov     AC0, dbl(@dword_B8)  ; XREF OUT: 0x000000B8:dword_B8
  000206B0  76010098          mov     #100h, AR1
  000206B4  3192              || min AR1, AC2
  000206B6  EDB850            add     dbl(@dword_B8), AC1  ; XREF OUT: 0x000000B8:dword_B8
  000206B9  4419              mov     hi(AC1), AR1
  000206BB  2F92              || max AR1, AC2
  000206BD  A430              mov     SP, T0  ; XREF OUT: 0x00000030:word_30
  000206BF  76020098          mov     #200h, AR1
  000206C3  2390              || mov AR1, AC0
  000206C5  EC26AE            amar    AR3, XAR2  ; XREF OUT: 0x00000026:MMR_AR3
  000206C8  76010098          mov     #100h, AR1
  000206CC  3190              || min AR1, AC0
  000206CE  A528              mov     AR4, T1  ; XREF OUT: 0x00000028:MMR_AR4
  000206D0  C27A              mov     AC2, RSA0L  ; XREF OUT: 0x0000007A:MMR_RSA0L
  000206D2  2F90              || max AR1, AC0
  000206D4  3C79              mov     #7, AR1
  000206D6  2308              || mov AC0, AR0
  000206D8  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  000206DC  3C89              mov     #8, AR1
  000206DE  127490            cmp     T3 < AR1, TC1
  000206E1  2248              mov     T0, AR0
  000206E3  046445            bcc     loc_2072B, TC1  ; XREF OUT: 0x0002072B:loc_2072B
  000206E6  A4B6              mov     @dword_B4+2, T0  ; XREF OUT: 0x000000B6
  000206E8  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  000206EA  A926              mov     AR3, AR1  ; XREF OUT: 0x00000026:MMR_AR3
  000206EC  6C024585          call    sub_24585  ; XREF OUT: 0x00024585:sub_24585
  000206F0  041422            bcc     loc_20715, T0 != #0  ; XREF OUT: 0x00020715:loc_20715
  000206F3  EDA4BF            mov     dbl(@dword_A4), XAR3  ; XREF OUT: 0x000000A4:dword_A4
  000206F6  AA61              mov     *AR3, AR2
  000206F8  64CA              bcc     loc_20703, AR2 > #0  ; XREF OUT: 0x00020703:loc_20703
  000206FA  A92E              mov     AR7, AR1  ; XREF OUT: 0x0000002E:MMR_AR7
  000206FC  C930              mov     AR1, SP  ; XREF OUT: 0x00000030:word_30
  000206FE  A924              mov     AR2, AR1  ; XREF OUT: 0x00000024:MMR_AR2
  00020700  060078            b       loc_2077B  ; XREF OUT: 0x0002077B:loc_2077B
loc_20703:
  ; XREF IN: 0x000206F8(Code_Near_Jump)
  00020703  EC2E8E            amar    AR7, XAR0  ; XREF OUT: 0x0000002E:MMR_AR7
  00020706  EC249E            amar    AR2, XAR1  ; XREF OUT: 0x00000024:MMR_AR2
  00020709  A4B6              mov     @dword_B4+2, T0  ; XREF OUT: 0x000000B6
  0002070B  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  0002070D  AB7A              mov     RSA0L, AR3  ; XREF OUT: 0x0000007A:MMR_RSA0L
  0002070F  08FA32            call    sub_20144  ; XREF OUT: 0x00020144:sub_20144
  00020712  060073            b       loc_20788  ; XREF OUT: 0x00020788:loc_20788
loc_20715:
  ; XREF IN: 0x000206F0(Code_Near_Jump)
  00020715  EC308E            amar    SP, XAR0  ; XREF OUT: 0x00000030:word_30
  00020718  EC289E            amar    AR4, XAR1  ; XREF OUT: 0x00000028:MMR_AR4
  0002071B  EC2EAE            amar    AR7, XAR2  ; XREF OUT: 0x0000002E:MMR_AR7
  0002071E  EC24BE            amar    AR2, XAR3  ; XREF OUT: 0x00000024:MMR_AR2
  00020721  A4B6              mov     @dword_B4+2, T0  ; XREF OUT: 0x000000B6
  00020723  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  00020725  08FAD6            call    sub_201FE  ; XREF OUT: 0x000201FE:sub_201FE
  00020728  06005D            b       loc_20788  ; XREF OUT: 0x00020788:loc_20788
loc_2072B:
  ; XREF IN: 0x000206E3(Code_Near_Jump)
  0002072B  4663              bset    FRCT
  0002072D  D33007            mpym    SP, T3, AC0  ; XREF OUT: 0x00000030:word_30
  00020730  1A0010            or      #0, AC0, AC1
  00020733  EC1CAE            amar    T3, XAR2  ; XREF OUT: 0x0000001C:word_1C
  00020736  111810            || exp AC1, T1
  00020739  D82895            sub     T1, AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  0002073C  A8B6              mov     @dword_B4+2, AR0  ; XREF OUT: 0x000000B6
  0002073E  41F9              || add #0Fh, AR1
  00020740  C91C              mov     AR1, T3  ; XREF OUT: 0x0000001C:word_1C
  00020742  4762              || bclr FRCT
  00020744  20                nop
  00020745  20                nop
  00020746  2295              mov     AR1, T1
  00020748  5D05              || sfts AC0, T1
  0002074A  A92A              mov     AR5, AR1  ; XREF OUT: 0x0000002A:MMR_AR5
  0002074C  4504              || mov hi(AC0), T0
  0002074E  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020752  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00020758  5270              mov     T3, hi(AC0)
  0002075A  90B1              mov     XAR3, AC1
  0002075C  2401              add     AC0, AC1
  0002075E  101500            sfts    AC1, #0, AC0
  00020761  100810            exp     AC0, T1
  00020764  3DF8              || mov #0Fh, AR0
  00020766  2658              sub     T1, AR0
  00020768  5340              || mov T0, hi(AC0)
  0002076A  EC1C9E            amar    T3, XAR1  ; XREF OUT: 0x0000001C:word_1C
  0002076D  5D55              || sfts AC1, T1
  0002076F  A41C              mov     T3, T0  ; XREF OUT: 0x0000001C:word_1C
  00020771  4515              || mov hi(AC1), T1
  00020773  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00020777  C430              mov     T0, SP  ; XREF OUT: 0x00000030:word_30
  00020779  A91C              mov     T3, AR1  ; XREF OUT: 0x0000001C:word_1C
loc_2077B:
  ; XREF IN: 0x00020700(Code_Near_Jump)
  0002077B  C928              mov     AR1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  0002077D  76012C48          mov     #12Ch, T0
  00020781  FB2E7FFF          mov     #7FFFh, AR7  ; XREF OUT: 0x0000002E:MMR_AR7
  00020785  E62405            mov     #5, AR2  ; XREF OUT: 0x00000024:MMR_AR2
loc_20788:
  ; XREF IN: 0x00020712(Code_Near_Jump), 0x00020728(Code_Near_Jump)
  00020788  EDA4BF            mov     dbl(@dword_A4), XAR3  ; XREF OUT: 0x000000A4:dword_A4
  0002078B  C461              mov     T0, *AR3
  0002078D  ED98BF            mov     dbl(SSP), XAR3  ; XREF OUT: 0x00000098:MMR_SSP
  00020790  A92E              mov     AR7, AR1  ; XREF OUT: 0x0000002E:MMR_AR7
  00020792  C961              mov     AR1, *AR3
  00020794  ED94BF            mov     dbl(IVPH), XAR3  ; XREF OUT: 0x00000094:MMR_IVPH
  00020797  A924              mov     AR2, AR1  ; XREF OUT: 0x00000024:MMR_AR2
  00020799  C961              mov     AR1, *AR3
  0002079B  ED70BF            mov     dbl(TRN1), XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  0002079E  A930              mov     SP, AR1  ; XREF OUT: 0x00000030:word_30
  000207A0  C961              mov     AR1, *AR3
  000207A2  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  000207A4  ED6CBF            mov     dbl(BSAC), XAR3  ; XREF OUT: 0x0000006C:MMR_BSAC
  000207A7  80A380            mov     dbl(*AR5), dbl(*AR7)
  000207AA  EC3C8E            amar    XPC, XAR0  ; XREF OUT: 0x0000003C:dword_3C
  000207AD  EC38AE            amar    REA0L, XAR2  ; XREF OUT: 0x00000038:dword_38
  000207B0  EC2CCE            amar    AR6, XAR4  ; XREF OUT: 0x0000002C:MMR_AR6
  000207B3  C961              mov     AR1, *AR3
  000207B5  EC22BE            amar    AR1, XAR3  ; XREF OUT: 0x00000022:MMR_AR1
  000207B8  A9B6              mov     @dword_B4+2, AR1  ; XREF OUT: 0x000000B6
  000207BA  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000207BD  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000207BF  A92A              mov     AR5, AR1  ; XREF OUT: 0x0000002A:MMR_AR5
  000207C1  C906              mov     AR1, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  000207C3  C608              mov     T2, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000207C5  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  000207C7  C90A              mov     AR1, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  000207C9  A9B4              mov     @dword_B4, AR1  ; XREF OUT: 0x000000B4:dword_B4
  000207CB  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  000207CD  A430              mov     SP, T0  ; XREF OUT: 0x00000030:word_30
  000207CF  EC36BE            amar    RSA0L, XAR3  ; XREF OUT: 0x00000036
  000207D2  A528              mov     AR4, T1  ; XREF OUT: 0x00000028:MMR_AR4
  000207D4  EC3A9E            amar    PMST, XAR1  ; XREF OUT: 0x0000003A
  000207D7  08FAD8            call    sub_202B2  ; XREF OUT: 0x000202B2:sub_202B2
  000207DA  A92A              mov     AR5, AR1  ; XREF OUT: 0x0000002A:MMR_AR5
  000207DC  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000207DE  A930              mov     SP, AR1  ; XREF OUT: 0x00000030:word_30
  000207E0  C902              mov     AR1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  000207E2  A928              mov     AR4, AR1  ; XREF OUT: 0x00000028:MMR_AR4
  000207E4  EC40BE            amar    T0, XAR3  ; XREF OUT: 0x00000040:MMR_T0
  000207E7  C904              mov     AR1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000207E9  EB08B5            mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000207EC  EC3EBE            amar    @dword_3C+2, XAR3  ; XREF OUT: 0x0000003E
  000207EF  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000207F2  ED84BF            mov     dbl(REA1H), XAR3  ; XREF OUT: 0x00000084:MMR_REA1H
  000207F5  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  000207F8  EC32BE            amar    BK03, XAR3  ; XREF OUT: 0x00000032:MMR_BK03
  000207FB  EB14B5            mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  000207FE  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  00020801  A9B4              mov     @dword_B4, AR1  ; XREF OUT: 0x000000B4:dword_B4
  00020803  A580              mov     RSA1H, T1  ; XREF OUT: 0x00000080:MMR_RSA1H
  00020805  C918              mov     AR1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  00020807  4763              || bset FRCT
  00020809  20                nop
  0002080A  20                nop
  0002080B  D36105            mpym    *AR3, T1, AC0
  0002080E  ACB6              mov     @dword_B4+2, AR4  ; XREF OUT: 0x000000B6
  00020810  EC4A8E            amar    AC2H, XAR0  ; XREF OUT: 0x0000004A:MMR_AC2H
  00020813  EC46AE            amar    T3, XAR2  ; XREF OUT: 0x00000046:MMR_T3
  00020816  BC1A              mov     hi(AC0), AC1G  ; XREF OUT: 0x0000001A:MMR_AC1G
  00020818  EC489E            amar    AC2L, XAR1  ; XREF OUT: 0x00000048:MMR_AC2L
  0002081B  EC44BE            amar    T2, XAR3  ; XREF OUT: 0x00000044:MMR_T2
  0002081E  4762              || bclr FRCT
  00020820  A520              mov     AR0, T1  ; XREF OUT: 0x00000020:MMR_AR0
  00020822  2364              || mov T2, T0
  00020824  08FB46            call    sub_2036D  ; XREF OUT: 0x0002036D:sub_2036D
  00020827  A9B4              mov     @dword_B4, AR1  ; XREF OUT: 0x000000B4:dword_B4
  00020829  EC0098            btst    @0, AR1, TC1
  0002082C  6564              bcc     loc_20838, TC1  ; XREF OUT: 0x00020838:loc_20838
  0002082E  A92C              mov     AR6, AR1  ; XREF OUT: 0x0000002C:MMR_AR6
  00020830  C9AC              mov     AR1, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  00020832  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00020834  C934              mov     AR1, BRC0  ; XREF OUT: 0x00000034:MMR_BRC0
  00020836  4A23              b       loc_2085B  ; XREF OUT: 0x0002085B:loc_2085B
loc_20838:
  ; XREF IN: 0x0002082C(Code_Near_Jump)
  00020838  A4AC              mov     @dword_AC, T0  ; XREF OUT: 0x000000AC:dword_AC
  0002083A  A534              mov     BRC0, T1  ; XREF OUT: 0x00000034:MMR_BRC0
  0002083C  A82C              mov     AR6, AR0  ; XREF OUT: 0x0000002C:MMR_AR6
  0002083E  A922              mov     AR1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00020840  EC34AE            amar    BRC0, XAR2  ; XREF OUT: 0x00000034:MMR_BRC0
  00020843  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  00020847  ED9CBF            mov     dbl(SPH), XAR3  ; XREF OUT: 0x0000009C:MMR_SPH
  0002084A  A534              mov     BRC0, T1  ; XREF OUT: 0x00000034:MMR_BRC0
  0002084C  2349              || mov T0, AR1
  0002084E  4275              sub     #7, T1
  00020850  5290              mov     AR1, hi(AC0)
  00020852  C4AC              mov     T0, @dword_AC  ; XREF OUT: 0x000000AC:dword_AC
  00020854  5D05              || sfts AC0, T1
  00020856  BC63              mov     hi(AC0), *AR3+
  00020858  EB9CB5            mov     XAR3, dbl(SPH)  ; XREF OUT: 0x0000009C:MMR_SPH
loc_2085B:
  ; XREF IN: 0x00020836(Code_Near_Jump)
  0002085B  ED9008            mov     dbl(DBIER1), AC0  ; XREF OUT: 0x00000090:MMR_DBIER1
  0002085E  6690              bcc     loc_2086D, AC0 != #0  ; XREF OUT: 0x0002086D:loc_2086D
  00020860  ED8CBF            mov     dbl(IFR1), XAR3  ; XREF OUT: 0x0000008C:MMR_IFR1
  00020863  A522              mov     AR1, T1  ; XREF OUT: 0x00000022:MMR_AR1
  00020865  4255              sub     #5, T1
  00020867  B02C              mov     AR6 << #16, AC0  ; XREF OUT: 0x0000002C:MMR_AR6
  00020869  5C05              sfts    AC0, T1
  0002086B  BC61              mov     hi(AC0), *AR3
loc_2086D:
  ; XREF IN: 0x0002085E(Code_Near_Jump)
  0002086D  A52A              mov     AR5, T1  ; XREF OUT: 0x0000002A:MMR_AR5
  0002086F  A9B6              mov     @dword_B4+2, AR1  ; XREF OUT: 0x000000B6
  00020871  EC31BE100000      amar    *(#100000h), XAR3  ; XREF OUT: 0x00200000
  00020877  42B5              sub     #0Bh, T1
  00020879  5290              mov     AR1, hi(AC0)
  0002087B  EDB008            mov     dbl(@dword_B0), AC0  ; XREF OUT: 0x000000B0:dword_B0
  0002087E  5D45              || sfts AC0, T1, AC1
  00020880  2410              add     AC1, AC0
  00020882  90B1              mov     XAR3, AC1
  00020884  ED70BF            mov     dbl(TRN1), XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  00020887  B463              amar    *AR3+
  00020889  EB70B5            mov     XAR3, dbl(TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  0002088C  ED6CBF            mov     dbl(BSAC), XAR3  ; XREF OUT: 0x0000006C:MMR_BSAC
  0002088F  B463              amar    *AR3+
  00020891  EB6CB5            mov     XAR3, dbl(BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  00020894  ED98BF            mov     dbl(SSP), XAR3  ; XREF OUT: 0x00000098:MMR_SSP
  00020897  B463              amar    *AR3+
  00020899  EB98B5            mov     XAR3, dbl(SSP)  ; XREF OUT: 0x00000098:MMR_SSP
  0002089C  ED94BF            mov     dbl(IVPH), XAR3  ; XREF OUT: 0x00000094:MMR_IVPH
  0002089F  B463              amar    *AR3+
  000208A1  EB94B5            mov     XAR3, dbl(IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  000208A4  EDA4BF            mov     dbl(@dword_A4), XAR3  ; XREF OUT: 0x000000A4:dword_A4
  000208A7  EBB008            mov     AC0, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  000208AA  EDB808            mov     dbl(@dword_B8), AC0  ; XREF OUT: 0x000000B8:dword_B8
  000208AD  F7B40001          add     #1, @dword_B4  ; XREF OUT: 0x000000B4:dword_B4
  000208B1  B463              amar    *AR3+
  000208B3  EBA4B5            mov     XAR3, dbl(@dword_A4)  ; XREF OUT: 0x000000A4:dword_A4
  000208B6  2710              || sub AC1, AC0
  000208B8  BC7A              mov     hi(AC0), RSA0L  ; XREF OUT: 0x0000007A:MMR_RSA0L
  000208BA  3D01              || mov #0, AC1
  000208BC  EDA8BF            mov     dbl(@dword_A8), XAR3  ; XREF OUT: 0x000000A8:dword_A8
  000208BF  7E800011          or      #8000h, AC1, AC1
  000208C3  A9B4              mov     @dword_B4, AR1  ; XREF OUT: 0x000000B4:dword_B4
  000208C5  8E90FD            mov     dbl(DBIER1), AC0  ; XREF OUT: 0x00000090:MMR_DBIER1
  000208C8  1C0802            || aadd #2, AR7
  000208CB  760010A8          mov     #10h, AR2
  000208CF  B463              amar    *AR3+
  000208D1  2510              || add AC1, AC0
  000208D3  EB9008            mov     AC0, dbl(DBIER1)  ; XREF OUT: 0x00000090:MMR_DBIER1
  000208D6  1394A0            || cmp AR1 < AR2, TC1
  000208D9  8EA8DB14B502      mov     XAR3, dbl(@dword_A8)  ; XREF OUT: 0x000000A8:dword_A8
  000208DF  6D64FCF5          bcc     loc_205D8, TC1  ; XREF OUT: 0x000205D8:loc_205D8
  000208E3  EDB008            mov     dbl(@dword_B0), AC0  ; XREF OUT: 0x000000B0:dword_B0
  000208E6  7A07001A          mov     #700h << #16, AC1
  000208EA  ED7CBF            mov     dbl(REA0H), XAR3  ; XREF OUT: 0x0000007C:MMR_REA0H
  000208ED  A836              mov     RSA0L, AR0  ; XREF OUT: 0x00000036
  000208EF  EC1E9E            amar    TRN0, XAR1  ; XREF OUT: 0x0000001E:MMR_TRN0
  000208F2  2510              || add AC1, AC0
  000208F4  EBB008            mov     AC0, dbl(@dword_B0)  ; XREF OUT: 0x000000B0:dword_B0
  000208F7  7ACCCC0A          mov     #-3334h << #16, AC0
  000208FB  A538              mov     REA0L, T1  ; XREF OUT: 0x00000038:dword_38
  000208FD  114700            || sftl AC0, #0, AC1
  00020900  7A9A1C0A          mov     #-65E4h << #16, AC0
  00020904  A43A              mov     PMST, T0  ; XREF OUT: 0x0000003A
  00020906  110700            || sftl AC0, #0
  00020909  D3B000            mpym    @dword_B0, AC0  ; XREF OUT: 0x000000B0:dword_B0
  0002090C  D26101            macm    *AR3, AC1, AC0
  0002090F  BC61              mov     hi(AC0), *AR3
  00020911  B03C              mov     XPC << #16, AC0  ; XREF OUT: 0x0000003C:dword_3C
  00020913  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00020917  ED88BF            mov     dbl(RPTC), XAR3  ; XREF OUT: 0x00000088:MMR_RPTC
  0002091A  A51E              mov     TRN0, T1  ; XREF OUT: 0x0000001E:MMR_TRN0
  0002091C  4225              sub     #2, T1
  0002091E  5240              mov     T0, hi(AC0)
  00020920  4793              || bset SATD
  00020922  5C05              sfts    AC0, T1
  00020924  BC61              mov     hi(AC0), *AR3
  00020926  ED84BF            mov     dbl(REA1H), XAR3  ; XREF OUT: 0x00000084:MMR_REA1H
  00020929  A532              mov     BK03, T1  ; XREF OUT: 0x00000032:MMR_BK03
  0002092B  4792              || bclr SATD
  0002092D  B061              mov     *AR3 << #16, AC0
  0002092F  3D29              || mov #2, AR1
  00020931  79333200          mpyk    #3332h, AC0
  00020935  A844              mov     T2, AR0  ; XREF OUT: 0x00000044:MMR_T2
  00020937  4335              || sub #3, T1
  00020939  129480            cmp     AR1 < AR0, TC1
  0002093C  4693              bset    SATD
  0002093E  A448              mov     AC2L, T0  ; XREF OUT: 0x00000048:MMR_AC2L
  00020940  5D05              || sfts AC0, T1
  00020942  E86105            mov     rnd(hi(saturate(AC0))), *AR3
  00020945  EC489E            amar    AC2L, XAR1  ; XREF OUT: 0x00000048:MMR_AC2L
  00020948  A546              mov     T3, T1  ; XREF OUT: 0x00000046:MMR_T3
  0002094A  3C38              mov     #3, AR0
  0002094C  9EF4              xccpart !TC1
  0002094E  B04A              mov     AC2H << #16, AC0  ; XREF OUT: 0x0000004A:MMR_AC2H
  00020950  4792              || bclr SATD
  00020952  76400058          mov     #4000h, T1
  00020956  9EF4              xccpart !TC1
  00020958  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002095C  ED74BF            mov     dbl(BRS1), XAR3  ; XREF OUT: 0x00000074:MMR_BRS1
  0002095F  C44A              mov     T0, AC2H  ; XREF OUT: 0x0000004A:MMR_AC2H
  00020961  A978              mov     RSA0H, AR1  ; XREF OUT: 0x00000078:MMR_RSA0H
  00020963  A548              mov     AC2L, T1  ; XREF OUT: 0x00000048:MMR_AC2L
  00020965  B04A              mov     AC2H << #16, AC0  ; XREF OUT: 0x0000004A:MMR_AC2H
  00020967  C961              mov     AR1, *AR3
  00020969  4E5E              aadd    #5Eh, SP
  0002096B  50E4              popboth XAR6
  0002096D  4235              sub     #3, T1
  0002096F  51F4              || popboth XAR7
  00020971  50D4              popboth XAR5
  00020973  4793              || bset SATD
  00020975  3A76              pop     T3, T2
  00020977  5D05              || sfts AC0, T1
  00020979  540B              round   AC0
  0002097B  4404              mov     hi(AC0), T0
  0002097D  4692              bclr    SATD
  0002097F  4804              ret
