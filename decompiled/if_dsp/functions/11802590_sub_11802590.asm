; ============================================================================
; Function: sub_11802590
; Address:  0x11802590 - 0x11802890 (size=768 bytes, chunks=1)
; Callees (4):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11815BE0 (sub_11815BE0) [Code_Near_Call]
; ============================================================================

sub_11802590:
  ; XREF IN: 0x11807038(Data_Offset)
  11802590  F727                      STW     .D2    A15, *B15--(8)
  11802592  7735                      STW     .D2    B10, *B15--(8)
  11802594  F731                      STW     .D2    B3, *B15--(8)
  11802596  7727                      STW     .D2    A14, *B15--(8)
  11802598  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180259A  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180259C  0000C0EE          .fphead n, l, W, BU, nobr, nosat, 1110110b
  118025A0  52E4FF07                  ADDK    .S2    -56, B15
  118025A4  D81F1005                  MV      .L1X   B4, A10
  118025A8  2AFC1603                  MVK     .S2    2DF8h, B6
  118025AC  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822DF8:flt_11822DF8
  118025B0  4D31                      LDDW    .D2    *B6(8), B5:B4
  118025B2  6D11                      LDDW    .D2    *B6, B7:B6
  118025B4  5810BD01                  ADD     .L1X   8, B15, A3
  118025B8  00200000                  NOP            2
  118025BC  000004E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010000b
  118025C0  46230C02                  STDW    .D1    B5:B4, *A3(8)
  118025C4  46030C03                  STDW    .D1    B7:B6, *A3
  118025C8  28149701                  MVK     .S1    2E28h, A3
  118025CC  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822E28:flt_11822E28
  118025D0  64230C02                  LDDW    .D1    *A3(8), A5:A4
  118025D4  64030C03                  LDDW    .D1    *A3, A7:A6
  118025D8  37C6                      ADDAW   .D2    B15, 6, B4
  118025DA  6E2C                      NOP            2
  118025DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118025E0  4520                      STDW    .D2    A5:A4, *B4(8)
  118025E2  6500                      STDW    .D2    A7:A6, *B4
  118025E4  6EAA0000                  LDW     .D2    *B14(2A8h), B0  ; XREF OUT: 0x1182D7B0:dword_1182D7B0
  118025E8  6E6C                      NOP            4
  118025EA  67EA                [!B0] MVK     .L2    1, B4
  118025EC  10070020          ||[B0]  B       .S1    loc_11802618  ; XREF OUT: 0x11802618:loc_11802618
  118025F0  7EAA0032            [!B0] STW     .D2    B4, *B14(2A8h)  ; XREF OUT: 0x1182D7B0:dword_1182D7B0
  118025F4  6EAB0020            [B0]  LDW     .D2    *B14(2ACh), B0  ; XREF OUT: 0x1182D7B4:dword_1182D7B4
  118025F8  00400000                  NOP            3
  118025FC  2000A4E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000101b
  11802600  10B8FB0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802604  286C4202                  MVK     .S1    0FFFF84D8h, A4
  11802608  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118184D8:unk_118184D8
  1180260C  62418401                  ADDKPC  .S2    loc_11802610, B3, 2  ; XREF OUT: 0x11802610:loc_11802610
loc_11802610:
  ; XREF IN: 0x1180260C(Code_Near_Jump)
  11802610  6EAB0000                  LDW     .D2    *B14(2ACh), B0  ; XREF OUT: 0x1182D7B4:dword_1182D7B4
  11802614  00400000                  NOP            3
loc_11802618:
  ; XREF IN: 0x118025EC(Code_Near_Jump)
  11802618  6E0C                      NOP
  1180261A  67EA                [!B0] MVK     .L2    1, B4
  1180261C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802620  10050020          ||[B0]  B       .S1    loc_11802648  ; XREF OUT: 0x11802648:loc_11802648
  11802624  7EAB0032            [!B0] STW     .D2    B4, *B14(2ACh)  ; XREF OUT: 0x1182D7B4:dword_1182D7B4
  11802628  6EAC0020            [B0]  LDW     .D2    *B14(2B0h), B0  ; XREF OUT: 0x1182D7B8:dword_1182D7B8
  1180262C  00400000                  NOP            3
  11802630  10B4FB0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802634  28804202                  MVK     .S1    0FFFF8500h, A4
  11802638  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818500:unk_11818500
  1180263C  62418801                  ADDKPC  .S2    loc_11802640, B3, 2  ; XREF OUT: 0x11802640:loc_11802640
loc_11802640:
  ; XREF IN: 0x1180263C(Code_Near_Jump)
  11802640  6EAC0000                  LDW     .D2    *B14(2B0h), B0  ; XREF OUT: 0x1182D7B8:dword_1182D7B8
  11802644  00400000                  NOP            3
loc_11802648:
  ; XREF IN: 0x11802620(Code_Near_Jump)
  11802648  6E0C                      NOP
  1180264A  67EA                [!B0] MVK     .L2    1, B4
  1180264C  10070020          ||[B0]  B       .S1    loc_11802678  ; XREF OUT: 0x11802678:loc_11802678
  11802650  7EAC0032            [!B0] STW     .D2    B4, *B14(2B0h)  ; XREF OUT: 0x1182D7B8:dword_1182D7B8
  11802654  6EAD0020            [B0]  LDW     .D2    *B14(2B4h), B0  ; XREF OUT: 0x1182D7BC:dword_1182D7BC
  11802658  00400000                  NOP            3
  1180265C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11802660  10ACFB0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802664  28944202                  MVK     .S1    0FFFF8528h, A4
  11802668  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818528:unk_11818528
  1180266C  62418401                  ADDKPC  .S2    loc_11802670, B3, 2  ; XREF OUT: 0x11802670:loc_11802670
loc_11802670:
  ; XREF IN: 0x1180266C(Code_Near_Jump)
  11802670  6EAD0000                  LDW     .D2    *B14(2B4h), B0  ; XREF OUT: 0x1182D7BC:dword_1182D7BC
  11802674  00400000                  NOP            3
loc_11802678:
  ; XREF IN: 0x1180264C(Code_Near_Jump)
  11802678  6E0C                      NOP
  1180267A  67EA                [!B0] MVK     .L2    1, B4
  1180267C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802680  2B804222          ||[B0]  MVK     .S2    0FFFF8500h, B4
  11802684  90130020          ||[B0]  B       .S1    loc_1180271C  ; XREF OUT: 0x1180271C:loc_1180271C
  11802688  EBC00822            [B0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818500:unk_11818500
  1180268C  2994C227          ||[B0]  MVK     .S1    0FFFF8528h, A15
  11802690  7EAD0032          ||[!B0] STW     .D2    B4, *B14(2B4h)  ; XREF OUT: 0x1182D7BC:dword_1182D7BC
  11802694  286CC226            [B0]  MVK     .S1    0FFFF84D8h, A13
  11802698  E8C08827            [B0]  MVKH    .S1    11810000h, A15  ; XREF OUT: 0x11818528:unk_11818528
  1180269C  D81F1027            [B0]  MV      .L1X   B4, A14
  118026A0  E8C08826            [B0]  MVKH    .S1    11810000h, A13  ; XREF OUT: 0x118184D8:unk_118184D8
  118026A4  29A8C201                  MVK     .S1    0FFFF8550h, A3
  118026A8  5AA38002          ||      MVK     .L2    0, B5
  118026AC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818550:unk_11818550
  118026B0  56028C02                  STH     .D1    B5, *A3
  118026B4  138A                      MVK     .S2    12, B4
  118026B6  C191                      ADD     .L2X   B4, A3, B4
  118026B8  5512                      STH     .D2    B5, *B4
  118026BA  A706                      MVK     .L2    0, B5
  118026BC  002002EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  118026C0  58800C03          ||      ADD     .L1    4, A3, A6
  118026C4  8AFD9602                  SET     .S2    B5, 23, 29, B5
  118026C8  5411                      STW     .D1    B5, *A6
  118026CA  A606                      MVK     .L1    0, A5
  118026CC  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  118026D0  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  118026D4  68000002                  MVKH    .S1    0, A4
  118026D8  44030C02                  STDW    .D1    A5:A4, *A3
  118026DC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118026E0  2BB03C03                  MVK     .S2    7960h, B6
  118026E4  43E08303          ||      MVK     .D2    -1, B7
  118026E8  5A801002          ||      ADD     .L2    4, B4, B4
  118026EC  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  118026F0  C6031003                  STDW    .D2    B7:B6, *B4
  118026F4  30CF                      ADD     .L1    -2, A6, A3
  118026F6  D682              ||      MV      .D1    A5, A4
  118026F8  2B804202          ||      MVK     .S2    0FFFF8500h, B4
  118026FC  000C00E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11802700  286CC206          ||      MVK     .S1    0FFFF84D8h, A13
  11802704  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818500:unk_11818500
  11802708  2994C207          ||      MVK     .S1    0FFFF8528h, A15
  1180270C  34020C02          ||      STB     .D1    A4, *A3
  11802710  E8C08806                  MVKH    .S1    11810000h, A13  ; XREF OUT: 0x118184D8:unk_118184D8
  11802714  D91F1007                  MV      .L1X   B4, A14
  11802718  E8C08807          ||      MVKH    .S1    11810000h, A15  ; XREF OUT: 0x11818528:unk_11818528
loc_1180271C:
  ; XREF IN: 0x11802684(Code_Near_Jump)
  1180271C  2EB80200                  LDB     .D2    *B14(2B8h), B0  ; XREF OUT: 0x1182D7C0:byte_1182D7C0
  11802720  6E6C                      NOP            4
  11802722  BB8C                [!B0] BNOP    .S2    loc_11802784, 4  ; XREF OUT: 0x11802784:loc_11802784
  11802724  A8666636          ||[!B0] MVK     .S1    0FFFFCCCDh, A12
  11802728  68261F36            [!B0] MVKH    .S1    3E4C0000h, A12
  1180272C  10B7FB0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11802730  2858C205                  MVK     .S1    0FFFF84B0h, A11
  11802734  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x118184B0:off_118184B0
  11802738  62018901                  ADDKPC  .S2    loc_11802744, B3, 0  ; XREF OUT: 0x11802744:loc_11802744
  1180273C  028020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  11802740  8795                      MV      .L2X   A11, B4
  11802742  8686                      MV      .L1    A13, A4
loc_11802744:
  ; XREF IN: 0x11802738(Code_Near_Jump)
  11802744  13B3FB1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802748  0687              ||      MV      .L1    A14, A4
  1180274A  8795              ||      MV      .L2X   A11, B4
  1180274C  2A5E4202                  MVK     .S2    0FFFF84BCh, B4
  11802750  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118184BC:off_118184BC
  11802754  13B3FB1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802758  D80F3C02          ||      MV      .L1    A15, A4
  1180275C  1000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11802760  2A644202                  MVK     .S2    0FFFF84C8h, B4
  11802764  29A84202                  MVK     .S1    0FFFF8550h, A4
  11802768  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118184C8:off_118184C8
  1180276C  13AFFB1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11802770  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818550:unk_11818550
  11802774  A9666606                  MVK     .S1    0FFFFCCCDh, A12
  11802778  5AA30002          ||      MVK     .L2    0, B4
  1180277C  69261F06                  MVKH    .S1    3E4C0000h, A12
  11802780  3EB80202          ||      STB     .D2    B4, *B14(2B8h)  ; XREF OUT: 0x1182D7C0:byte_1182D7C0
loc_11802784:
  ; XREF IN: 0x11802722(Code_Near_Jump)
  11802784  FD0A8015                  ADDAW   .D1X   B15, 0Ah, A11
  11802788  5AA31005          ||      MVK     .L2    4, B10
loc_1180278C:
  ; XREF IN: 0x11802850(Code_Near_Jump)
  1180278C  6FAF0002                  LDW     .D2    *B14(2BCh), B4  ; XREF OUT: 0x1182D7C4:dword_1182D7C4
  11802790  64362802          ||      LDW     .D1    *A10++(4), A4
  11802794  58A38001                  MVK     .L1    0, A3
  11802798  68409F01                  MVKH    .S1    3E800000h, A3
  1180279C  00200000                  NOP            2
  118027A0  439CBC02                  ADDAW   .D2    B15, B4, B5
  118027A4  006E9001          ||      MPYSP   .M1    A3, A4, A3
  118027A8  DDD0                      LDW     .D2    *B5(18h), B5
  118027AA  6E6C                      NOP            4
  118027AC  02BE8C03                  MPYSP   .M2X   B5, A3, B7
  118027B0  429C3C02                  ADDAW   .D2    B15, B4, B4
  118027B4  4D50                      LDW     .D2    *B4(8), B4
  118027B6  8686                      MV      .L1    A13, A4
  118027B8  00000000                  NOP
  118027BC  000080E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  118027C0  900DFC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118027C4  62018401                  ADDKPC  .S2    loc_118027D0, B3, 0  ; XREF OUT: 0x118027D0:loc_118027D0
  118027C8  029E0C02                  MPYSP   .M2X   B4, A3, B4
  118027CC  00400000                  NOP            3
loc_118027D0:
  ; XREF IN: 0x118027C4(Code_Near_Jump)
  118027D0  930DFC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118027D4  C783              ||      MV      .L2    B7, B4
  118027D6  462A              ||      MV      .L1    A4, A17
  118027D8  0E87              ||      MV      .S1    A14, A4
  118027DA  47B2                      MV      .L2X   A4, B5
  118027DC  000C00EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  118027E0  6EAF0002                  LDW     .D2    *B14(2BCh), B4  ; XREF OUT: 0x1182D7C4:dword_1182D7C4
  118027E4  6E6C                      NOP            4
  118027E6  4126                      ADD     .L2    1, B4, B4
  118027E8  5A6F1002                  AND     .L2    3, B4, B4
  118027EC  7EAF0002                  STW     .D2    B4, *B14(2BCh)  ; XREF OUT: 0x1182D7C4:dword_1182D7C4
  118027F0  02AE1402                  MPYSP   .M2    B5, B5, B4
  118027F4  002EC601                  MPYSP   .M1    A17, A17, A3
  118027F8  00400000                  NOP            3
  118027FC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11802800  137C2610                  CALLP   .S2    sub_11815BE0, B3  ; XREF OUT: 0x11815BE0:sub_11815BE0
  11802804  18721002          ||      ADDSP   .L1X   A3, B4, A4
  11802808  2833B301                  MVK     .S1    6666h, A3
  1180280C  68B39F01                  MVKH    .S1    3F660000h, A3
  11802810  006E9001                  MPYSP   .M1    A3, A4, A3
  11802814  8687                      MV      .L1    A15, A4
  11802816  6E4C                      NOP            3
  11802818  9305FC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180281C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11802820  DA1F0C02          ||      MV      .L2X   A3, B4
  11802824  2800B001                  MVK     .S1    6000h, A3
  11802828  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180282C  64028C02                  LDW     .D1    *A3, A5
  11802830  608EB00F                  CMPGTSP .S1    A4, A12, A31
  11802834  6E4C                      NOP            3
  11802836  C20E                      SHRU    .S1    A5, 8, A5
  11802838  78AF7C00                  AND     .L1    A5, A31, A0
  1180283C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11802840  D80F30C2            [A0]  MV      .L1    A12, A4
  11802844  59F02B00                  SUB     .L1X   A10, 1, A0
  11802848  75362C02          ||      STW     .D1    A4, *A11++(4)
  1180284C  5AE02B05          ||      SUB     .L2    B10, 1, B10
  11802850  20A1D3CF            [A0]  BNOP    .S1    loc_1180278C, 5  ; XREF OUT: 0x1180278C:loc_1180278C
  11802854  E6423D02                  LDW     .D2    *B15(28h), B4
  11802858  90FDFB0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180285C  28A84202                  MVK     .S1    0FFFF8550h, A4
  11802860  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818550:unk_11818550
  11802864  62418201                  ADDKPC  .S2    loc_11802868, B3, 2  ; XREF OUT: 0x11802868:loc_11802868
loc_11802868:
  ; XREF IN: 0x11802864(Code_Near_Jump)
  11802868  AA741302                  MVK     .S2    26E9h, B4
  1180286C  EAE81F02                  MVKH    .S2    3FD10000h, B4
  11802870  00000000                  NOP
  11802874  009E1002                  MPYSP   .M1X   A4, B4, A4
  11802878  521C8007                  ADDK    .S2    56, B15
  1180287C  E4333C05                  LDDW    .D2    *++B15(8), A11:A10
  11802880  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11802882  7767                      LDW     .D2    *++B15(8), A14
  11802884  F771                      LDW     .D2    *++B15(8), B3
  11802886  6E2C                      NOP            2
  11802888  7775                      LDW     .D2    *++B15(8), B10
  1180288A  F767                      LDW     .D2    *++B15(8), A15
  1180288C  62A38C00                  BNOP    .S2    B3, 5
