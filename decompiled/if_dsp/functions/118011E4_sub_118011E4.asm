; ============================================================================
; Function: sub_118011E4
; Address:  0x118011E4 - 0x11801494 (size=688 bytes, chunks=1)
; Callees (3):
;   -> 0x11815E40 (sub_11815E40) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x11801098 (sub_11801098) [Code_Near_Call]
; ============================================================================

sub_118011E4:
  ; XREF IN: 0x118072D4(Data_Offset), 0x118072E4(Data_Offset)
  118011E4  F727                      STW     .D2    A15, *B15--(8)
  118011E6  7796                      STDW    .D2    B13:B12, *B15--(8)
  118011E8  7795                      STDW    .D2    B11:B10, *B15--(8)
  118011EA  F731                      STW     .D2    B3, *B15--(8)
  118011EC  7727                      STW     .D2    A14, *B15--(8)
  118011EE  7786                      STDW    .D2    A13:A12, *B15--(8)
  118011F0  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  118011F4  5A00BF07                  SUB     .L2    B15, 8, B15
  118011F8  4776                      MV      .L2X   A4, B11
  118011FA  4603              ||      MV      .L1    A6, A0
  118011FC  0010E0E9          .fphead n, l, W, BU, nobr, nosat, 1001111b
  11801200  104F00D0            [!A0] B       .S1    loc_11801478  ; XREF OUT: 0x11801478:loc_11801478
  11801204  AB66E606                  MVK     .S2    0FFFFCCCDh, B13
  11801208  28644D07          ||      MVK     .S1    0FFFF9AC8h, A14
  1180120C  29701605                  MVK     .S1    2CE0h, A10
  11801210  AB6F6E05          ||      MVK     .S2    0FFFFDCDFh, B10
  11801214  59A38007          ||      MVK     .L1    0, A15
  11801218  5AA30006          ||      MVK     .L2    0, B12
  1180121C  6BC05F06                  MVKH    .S2    0BF800000h, B12
  11801220  88EFBD07          ||      SET     .S1    A15, 15, 15, A15
  11801224  6BE69E06                  MVKH    .S2    3DCC0000h, B13
  11801228  E9C00807          ||      MVKH    .S1    11810000h, A14  ; XREF OUT: 0x11819AC8:unk_11819AC8
  1180122C  2686              ||      MVK     .L1    4, A4
  1180122E  45AC                      STW     .D2    A8, *-B15(4)
  11801230  41008006          ||      MVK     .D1    0, A13
  11801234  69C10805          ||      MVKH    .S1    11820000h, A10  ; XREF OUT: 0x11822CE0:flt_11822CE0
  11801238  EBCF1E05          ||      MVKH    .S2    3D9F0000h, B10
  1180123C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11801240  D80F8005          ||      MV      .L1    A0, A11
loc_11801244:
  ; XREF IN: 0x11801474(Code_Near_Jump)
  11801244  6E270100                  LDW     .D2    *B14(49Ch), B0  ; XREF OUT: 0x1182D9A4:dword_1182D9A4
  11801248  6E6C                      NOP            4
  1180124A  67EA                [!B0] MVK     .L2    1, B4
  1180124C  20812A20          ||[B0]  BNOP    .S1    loc_11801294, 4  ; XREF OUT: 0x11801294:loc_11801294
  11801250  7E270132            [!B0] STW     .D2    B4, *B14(49Ch)  ; XREF OUT: 0x1182D9A4:dword_1182D9A4
  11801254  2858CD01                  MVK     .S1    0FFFF9AB0h, A3
  11801258  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819AB0:unk_11819AB0
  1180125C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11801260  74028C06                  STW     .D1    A13, *A3
  11801264  58808C01                  ADD     .L1    4, A3, A3
  11801268  74028C06                  STW     .D1    A13, *A3
  1180126C  130A                      MVK     .S2    8, B4
  1180126E  C191                      ADD     .L2X   B4, A3, B4
  11801270  F6021006                  STW     .D2    B12, *B4
  11801274  58808C01                  ADD     .L1    4, A3, A3
  11801278  74028C06                  STW     .D1    A13, *A3
  1180127C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11801280  138A                      MVK     .S2    12, B4
  11801282  C191                      ADD     .L2X   B4, A3, B4
  11801284  F6029006                  STW     .D2    B13, *B4
  11801288  10782900                  B       .S1    sub_11815E40  ; XREF OUT: 0x11815E40:sub_11815E40
  1180128C  62618501                  ADDKPC  .S2    loc_11801294, B3, 3  ; XREF OUT: 0x11801294:loc_11801294
  11801290  D80F3802                  MV      .L1    A14, A4
loc_11801294:
  ; XREF IN: 0x1180124C(Code_Near_Jump), 0x1180128C(Code_Near_Jump)
  11801294  2800B001                  MVK     .S1    6000h, A3
  11801298  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180129C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118012A0  64020C02                  LDW     .D1    *A3, A4
  118012A4  00600000                  NOP            4
  118012A8  78EF1100                  AND     .L1    A15, A4, A0
  118012AC  64428DD1            [!A0] LDW     .D1    *A3(28h), A3
  118012B0  00600000                  NOP            4
  118012B4  588F8DD1            [!A0] AND     .L1    12, A3, A3
  118012B8  78408DD1            [!A0] ADD     .L1    A10, A3, A3
  118012BC  64020CD6            [!A0] LDW     .D1    *A3, A12
  118012C0  20A10DD0            [!A0] BNOP    .S1    loc_118012F4, 5  ; XREF OUT: 0x118012F4:loc_118012F4
  118012C4  2814B001                  MVK     .S1    6028h, A3
  118012C8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816028:unk_11816028
  118012CC  64028C01                  LDW     .D1    *A3, A3
  118012D0  286C9702                  MVK     .S1    2ED8h, A5
  118012D4  68C18802                  MVKH    .S1    11820000h, A5  ; XREF OUT: 0x11822ED8:flt_11822ED8
  118012D8  00200000                  NOP            2
  118012DC  588F0D02                  AND     .L1    12, A3, A4
  118012E0  78401102                  ADD     .L1    A10, A4, A4
  118012E4  596F0C02                  AND     .L1    3, A3, A4
  118012E8  3C00              ||      LDW     .D1    *A4, A3
  118012EA  CC84                      LDW     .D1    *A5[A4], A4
  118012EC  00600000                  NOP            4
  118012F0  18820C06                  ADDSP   .L1    A4, A3, A12
loc_118012F4:
  ; XREF IN: 0x118012C0(Code_Near_Jump)
  118012F4  A87BE303                  MVK     .S1    0FFFFC6F7h, A7
  118012F8  58A30003                  MVK     .L1    0, A6
  118012FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11801300  68589F03                  MVKH    .S1    3EB00000h, A7
  11801304  3882B501                  SUBSP   .L1    A12, A13, A3
  11801308  68005003                  MVKH    .S1    0A0000000h, A6
  1180130C  00200000                  NOP            2
  11801310  A0000C02                  SPDP    .S1    A3, A5:A4
  11801314  00000000                  NOP
  11801318  208B1402                  ABSDP   .S1    A5:A4, A5:A4
  1180131C  00000000                  NOP
  11801320  608A1800                  CMPGTDP .S1    A5:A4, A7:A6, A0
  11801324  6E0C                      NOP
  11801326  3AD3                [!A0] BNOP    .S1    loc_118013B8, 5  ; XREF OUT: 0x118013B8:loc_118013B8
  11801328  2A5E4D02                  MVK     .S2    0FFFF9ABCh, B4
  1180132C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819ABC:unk_11819ABC
  11801330  F6021006                  STW     .D2    B12, *B4
  11801334  5A801302                  SUB     .L2    B4, 4, B4
  11801338  F4029006                  STW     .D2    A13, *B4
  1180133C  008040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  11801340  2900C001                  MVK     .S1    0FFFF8000h, A3
  11801344  12542900          ||      B       .S2    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11801348  E81DA301                  MVKH    .S1    463B0000h, A3
  1180134C  38623002                  SUBSP   .L1    A3, A12, A4
  11801350  2A004002                  MVK     .S2    0FFFF8000h, B4
  11801354  EA9D2302                  MVKH    .S2    473B0000h, B4
  11801358  62018701                  ADDKPC  .S2    loc_1180135C, B3, 0  ; XREF OUT: 0x1180135C:loc_1180135C
loc_1180135C:
  ; XREF IN: 0x11801358(Code_Near_Jump)
  1180135C  A0001003                  SPDP    .S1    A4, A7:A6
  11801360  58A30004                  MVK     .L1    0, A8
  11801364  20CB1C03                  ABSDP   .S1    A7:A6, A7:A6
  11801368  00000000                  NOP
  1180136C  A87BE304                  MVK     .S1    0FFFFC6F7h, A9
  11801370  68589F04                  MVKH    .S1    3EB00000h, A9
  11801374  68005004                  MVKH    .S1    0A0000000h, A8
  11801378  A0CA2000                  CMPLTDP .S1    A7:A6, A9:A8, A0
  1180137C  00000000                  NOP
  11801380  2A584DD2            [!A0] MVK     .S2    0FFFF9AB0h, B4
  11801384  EAC008D2            [!A0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819AB0:unk_11819AB0
  11801388  F40210D2            [!A0] STW     .D2    A4, *B4
  1180138C  A866E6D1            [!A0] MVK     .S1    0FFFFCCCDh, A3
  11801390  28624DD2            [!A0] MVK     .S1    0FFFF9AC4h, A4
  11801394  68E6DED1            [!A0] MVKH    .S1    0BDCC0000h, A3
  11801398  E8C008D2            [!A0] MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819AC4:unk_11819AC4
  1180139C  740290D1            [!A0] STW     .D1    A3, *A4
  118013A0  2A604DD2            [!A0] MVK     .S2    0FFFF9AC0h, B4
  118013A4  EAC008D2            [!A0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819AC0:unk_11819AC0
  118013A8  F60210D6            [!A0] STW     .D2    B12, *B4
  118013AC  2A624DC2            [A0]  MVK     .S2    0FFFF9AC4h, B4
  118013B0  EAC008C2            [A0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819AC4:unk_11819AC4
  118013B4  F60290C6            [A0]  STW     .D2    B13, *B4
loc_118013B8:
  ; XREF IN: 0x11801326(Code_Near_Jump)
  118013B8  109FFF0F                  B       .S1    sub_11801098  ; XREF OUT: 0x11801098:sub_11801098
  118013BC  28584D02                  MVK     .S1    0FFFF9AB0h, A4
  118013C0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819AB0:unk_11819AB0
  118013C4  62418201                  ADDKPC  .S2    loc_118013C8, B3, 2  ; XREF OUT: 0x118013C8:loc_118013C8
loc_118013C8:
  ; XREF IN: 0x118013C4(Code_Near_Jump)
  118013C8  74022C02                  STW     .D1    A4, *A11
  118013CC  6EE80002                  LDW     .D2    *B14(3A0h), B4  ; XREF OUT: 0x1182D8A8:dword_1182D8A8
  118013D0  2A40810F                  MVK     .S2    280h, B31
  118013D4  DA0F2C0F                  MV      .L2    B11, B30
  118013D8  00200000                  NOP            2
  118013DC  024E9102                  MPYSP   .M2    B10, B4, B5
  118013E0  7AE02F02                  ADD     .L2    B31, B11, B4
  118013E4  6D10                      LDW     .D2    *B4, B6
  118013E6  6E2C                      NOP            2
  118013E8  009E9401                  MPYSP   .M1X   A4, B5, A3
  118013EC  00400000                  NOP            3
  118013F0  18729801                  ADDSP   .L1X   A3, B6, A3
  118013F4  6E4C                      NOP            3
  118013F6  3500                      STW     .D2    A3, *B4
  118013F8  65022C02                  LDW     .D1    *A11, A4
  118013FC  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11801400  285A8101          ||      MVK     .S1    2B4h, A3
  11801404  A8360E03                  MVK     .S1    1C6Dh, A6
  11801408  7870F802                  ADD     .L1X   A3, B30, A5
  1180140C  E8181E03                  MVKH    .S1    3C310000h, A6
  11801410  64029401                  LDW     .D1    *A5, A3
  11801414  00CE1002                  MPYSP   .M1    A6, A4, A4
  11801418  00400000                  NOP            3
  1180141C  18828C01                  ADDSP   .L1    A4, A3, A3
  11801420  6E4C                      NOP            3
  11801422  B400                      STW     .D1    A3, *A5
  11801424  6EE90002                  LDW     .D2    *B14(3A4h), B4  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  11801428  6402AC01                  LDW     .D1    *A11, A3
  1180142C  AA999902                  MVK     .S2    3333h, B5
  11801430  EAD99F02                  MVKH    .S2    3FB30000h, B5
  11801434  00000000                  NOP
  11801438  02AE1002                  MPYSP   .M2    B5, B4, B4
  1180143C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11801440  00600000                  NOP            4
  11801444  007E9001                  MPYSP   .M1X   A3, B4, A3
  11801448  00400000                  NOP            3
  1180144C  7436AC01                  STW     .D1    A3, *A11++(4)
  11801450  6E258102                  LDW     .D2    *B14(494h), B5  ; XREF OUT: 0x1182D99C:dword_1182D99C
  11801454  2AD84C02                  MVK     .S2    0FFFF99B0h, B4
  11801458  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118199B0:unk_118199B0
  1180145C  00200000                  NOP            2
  11801460  35A4                      STW     .D2    A3, *B4[B5]
  11801462  C126                      ADD     .L2    1, B5, B4
  11801464  0A5A1302                  EXTU    .S2    B4, 26, 26, B4
  11801468  7E250102                  STW     .D2    B4, *B14(494h)  ; XREF OUT: 0x1182D99C:dword_1182D99C
  1180146C  3DAC                      LDW     .D2    *-B15(4), A7
  1180146E  6E6C                      NOP            4
  11801470  80ED                      ADD     .L1    -1, A3, A0
  11801472  05AC                      STW     .D2    A4, *-B15(4)
  11801474  20A1F2CE          ||[A0]  BNOP    .S1    loc_11801244, 5  ; XREF OUT: 0x11801244:loc_11801244
loc_11801478:
  ; XREF IN: 0x11801200(Code_Near_Jump)
  11801478  5A00BD07                  ADD     .L2    8, B15, B15
  1180147C  000220E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  11801480  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11801482  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11801484  7767                      LDW     .D2    *++B15(8), A14
  11801486  F771                      LDW     .D2    *++B15(8), B3
  11801488  6E0C                      NOP
  1180148A  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180148C  77D6                      LDDW    .D2    *++B15(8), B13:B12
  1180148E  F767                      LDW     .D2    *++B15(8), A15
  11801490  62A38C00                  BNOP    .S2    B3, 5
