; ============================================================================
; Function: sub_118016EC
; Address:  0x118016EC - 0x11801B14 (size=1064 bytes, chunks=1)
; Callees (4):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11815274 (sub_11815274) [Code_Near_Call]
; ============================================================================

sub_118016EC:
  ; XREF IN: 0x11807284(Data_Offset), 0x11807294(Data_Offset), 0x118072A4(Data_Offset), 0x118072B4(Data_Offset)
  118016EC  F727                      STW     .D2    A15, *B15--(8)
  118016EE  7796                      STDW    .D2    B13:B12, *B15--(8)
  118016F0  7795                      STDW    .D2    B11:B10, *B15--(8)
  118016F2  F731                      STW     .D2    B3, *B15--(8)
  118016F4  7727                      STW     .D2    A14, *B15--(8)
  118016F6  7786                      STDW    .D2    A13:A12, *B15--(8)
  118016F8  7785                      STDW    .D2    A11:A10, *B15--(8)
  118016FA  F7CC                      SUBAW   .D2    B15, 6, B15
  118016FC  0000C0EF          .fphead n, l, W, BU, nobr, nosat, 1111110b
  11801700  6E210100                  LDW     .D2    *B14(484h), B0  ; XREF OUT: 0x1182D98C:dword_1182D98C
  11801704  4646                      MV      .L1    A4, A10
  11801706  4777                      MV      .L2X   A6, B11
  11801708  4676                      MV      .L1X   B4, A11
  1180170A  6E0C                      NOP
  1180170C  21813A20            [B0]  BNOP    .S1    loc_11801774, 4  ; XREF OUT: 0x11801774:loc_11801774
  11801710  5AA30432          ||[!B0] MVK     .L2    1, B4
  11801714  7E210132            [!B0] STW     .D2    B4, *B14(484h)  ; XREF OUT: 0x1182D98C:dword_1182D98C
  11801718  2930CC01                  MVK     .S1    0FFFF9860h, A3
  1180171C  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11801720  5AA38002          ||      MVK     .L2    0, B5
  11801724  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819860:unk_11819860
  11801728  56028C02                  STH     .D1    B5, *A3
  1180172C  138A                      MVK     .S2    12, B4
  1180172E  C191                      ADD     .L2X   B4, A3, B4
  11801730  D6029002                  STH     .D2    B5, *B4
  11801734  A706                      MVK     .L2    0, B5
  11801736  E085              ||      ADD     .L1    4, A3, A6
  11801738  8AFD9602                  SET     .S2    B5, 23, 29, B5
  1180173C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11801740  5411                      STW     .D1    B5, *A6
  11801742  A606                      MVK     .L1    0, A5
  11801744  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  11801748  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180174C  68000002                  MVKH    .S1    0, A4
  11801750  44030C02                  STDW    .D1    A5:A4, *A3
  11801754  2BB03C03                  MVK     .S2    7960h, B6
  11801758  43E08303          ||      MVK     .D2    -1, B7
  1180175C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11801760  5A801002          ||      ADD     .L2    4, B4, B4
  11801764  6AFF7F03                  MVKH    .S2    0FFFE0000h, B6
  11801768  C6031003                  STDW    .D2    B7:B6, *B4
  1180176C  30CF                      ADD     .L1    -2, A6, A3
  1180176E  CE82              ||      MV      .S1    A5, A4
  11801770  34020C02                  STB     .D1    A4, *A3
loc_11801774:
  ; XREF IN: 0x1180170C(Code_Near_Jump)
  11801774  6E220100                  LDW     .D2    *B14(488h), B0  ; XREF OUT: 0x1182D990:dword_1182D990
  11801778  6E6C                      NOP            4
  1180177A  67EA                [!B0] MVK     .L2    1, B4
  1180177C  402000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11801780  20813220          ||[B0]  BNOP    .S1    loc_118017E4, 4  ; XREF OUT: 0x118017E4:loc_118017E4
  11801784  7E220132            [!B0] STW     .D2    B4, *B14(488h)  ; XREF OUT: 0x1182D990:dword_1182D990
  11801788  2944CC01                  MVK     .S1    0FFFF9888h, A3
  1180178C  5AA30002          ||      MVK     .L2    0, B4
  11801790  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819888:unk_11819888
  11801794  56020C02                  STH     .D1    B4, *A3
  11801798  938A                      MVK     .S2    12, B5
  1180179A  D1B1                      ADD     .L2X   B5, A3, B5
  1180179C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118017A0  D6021402                  STH     .D2    B4, *B5
  118017A4  2706                      MVK     .L2    0, B4
  118017A6  B085              ||      ADD     .L1    4, A3, A3
  118017A8  8AFD1202                  SET     .S2    B4, 23, 29, B4
  118017AC  76020C02                  STW     .D1    B4, *A3
  118017B0  29A86102                  MVK     .S1    0FFFFC350h, A4
  118017B4  41BD0C03          ||      ADDAW   .D1    A3, 5, A6
  118017B8  58A38002          ||      MVK     .L1    0, A5
  118017BC  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118017C0  68000002                  MVKH    .S1    0, A4
  118017C4  4401                      STDW    .D1    A5:A4, *A6
  118017C6  E186                      ADD     .L2    4, B5, B6
  118017C8  2BB03C02          ||      MVK     .S2    7960h, B4
  118017CC  42E08302          ||      MVK     .D2    -1, B5
  118017D0  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  118017D4  4511                      STDW    .D2    B5:B4, *B6
  118017D6  B0CD                      ADD     .L1    -2, A3, A3
  118017D8  A0061402          ||      MV      .S1    A5, A4
  118017DC  080844E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100010b
  118017E0  34020C02                  STB     .D1    A4, *A3
loc_118017E4:
  ; XREF IN: 0x11801780(Code_Near_Jump)
  118017E4  8605                      MV      .L1    A11, A0
  118017E6  8705              ||      MV      .L2    B11, B0
  118017E8  9201              ||      MVK     .S1    0, A3
  118017EA  761A              ||      MVK     .D1    0, A4
  118017EC  E6E9                [!B0] MVK     .L1    1, A3
  118017EE  6E6A              ||[!A0] MVK     .S1    1, A4
  118017F0  F86F1000                  OR      .L1    A3, A4, A0
  118017F4  20A18EC1            [A0]  BNOP    .S1    loc_11801AFC, 5  ; XREF OUT: 0x11801AFC:loc_11801AFC
  118017F8  2E900400                  LDB     .D2    *B14(490h), B0  ; XREF OUT: 0x1182D998:byte_1182D998
  118017FC  5C00D0E1          .fphead p, l, W, BU, nobr, nosat, 0001110b
  11801800  20A11C30            [!B0] BNOP    .S1    loc_11801870, 5  ; XREF OUT: 0x11801870:loc_11801870
  11801804  5AA30002                  MVK     .L2    0, B4
  11801808  3E900402                  STB     .D2    B4, *B14(490h)  ; XREF OUT: 0x1182D998:byte_1182D998
  1180180C  109BFD0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11801810  2A244C02                  MVK     .S2    0FFFF9848h, B4
  11801814  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819848:off_11819848
  11801818  28304C02                  MVK     .S1    0FFFF9860h, A4
  1180181C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819860:unk_11819860
  11801820  62018101                  ADDKPC  .S2    loc_11801824, B3, 0  ; XREF OUT: 0x11801824:loc_11801824
loc_11801824:
  ; XREF IN: 0x11801820(Code_Near_Jump)
  11801824  2A2A4C02                  MVK     .S2    0FFFF9854h, B4
  11801828  29444C02                  MVK     .S1    0FFFF9888h, A4
  1180182C  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819854:off_11819854
  11801830  1397FD1F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  11801834  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819888:unk_11819888
  11801838  A706                      MVK     .L2    0, B5
  1180183A  1302              ||      MVK     .S2    0, B4
  1180183C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11801840  2A088003                  MVK     .S2    10h, B7
  11801844  2A584C03                  MVK     .S2    0FFFF98B0h, B6
  11801848  D91F9402                  MV      .L1X   B5, A5
  1180184C  5B809F03          ||      SUB     .L2    B7, 4, B7
  11801850  EAC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118198B0:unk_118198B0
  11801854  A3039C06                  MVC     .S2    B7, ILC
  11801858  D91F1002          ||      MV      .L1X   B4, A4
  1180185C  00000000          ||      NOP
  11801860  670C                      SPLOOPD        1
  11801862  3017              ||      ADD     .L1X   8, B6, A3
  11801864  C7571802                  STDW    .D2    B5:B4, *B6++(10h)
  11801868  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  1180186C  00400308                  SPKERNEL        1,0
loc_11801870:
  ; XREF IN: 0x11801800(Code_Near_Jump)
  11801870  28083006                  MVK     .S1    6010h, A12
  11801874  E8C00806                  MVKH    .S1    11810000h, A12  ; XREF OUT: 0x11816010:unk_11816010
  11801878  6402B001                  LDW     .D1    *A12, A3
  1180187C  010030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11801880  08188D01                  EXTU    .S1    A3, 8, 24, A3
  11801884  58AA0D00                  CMPEQ   .L1    13, A3, A0
  11801888  3AA8                [!A0] BNOP    .S1    loc_118018C0, 5  ; XREF OUT: 0x118018C0:loc_118018C0
  1180188A  8795                      MV      .L2X   A11, B4
  1180188C  5D00                      LDNDW   .D2    *B4, A5:A4
  1180188E  7D18                      LDNDW   .D2    *B4(10h), B7:B6
  11801890  2A675504                  MVK     .S2    0FFFFAACEh, B8
  11801894  EA8F1F04                  MVKH    .S2    3F1F0000h, B8
  11801898  00000000                  NOP
  1180189C  008084E1          .fphead n, l, DW/NDW, W, br, nosat, 0001100b
  118018A0  009E2002                  MPYSP   .M1X   A4, B8, A4
  118018A4  911D0000                  B       .S1    loc_1180198C  ; XREF OUT: 0x1180198C:loc_1180198C
  118018A8  030E1902          ||      MPYSP   .M2    B8, B6, B4
  118018AC  00BEA002          ||      MPYSP   .M1X   A5, B8, A5
  118018B0  020E9D02                  MPYSP   .M2    B8, B7, B5
  118018B4  00200000                  NOP            2
  118018B8  C4233C02                  STDW    .D2    A5:A4, *B15(8)
  118018BC  C6433C02                  STDW    .D2    B5:B4, *B15(10h)
loc_118018C0:
  ; XREF IN: 0x11801888(Code_Near_Jump)
  118018C0  2BCD4C02                  MVK     .S2    0FFFF999Ah, B4
  118018C4  29CD4C02          ||      MVK     .S1    0FFFF999Ah, A4
  118018C8  596A0D00          ||      CMPEQ   .L1    11, A3, A0
  118018CC  C089AC05          ||      SUB     .D1    A11, 4, A11
  118018D0  EA352102                  MVKH    .S2    426B0000h, B4
  118018D4  E8752102                  MVKH    .S1    42EB0000h, A4
  118018D8  D81F1007                  MV      .L1X   B4, A14
  118018DC  D80F10D7            [!A0] MV      .L1    A4, A14
  118018E0  2B82F306                  MVK     .S2    0FFFFE704h, B13
  118018E4  5BA31005          ||      MVK     .L2    4, B10
  118018E8  5810BD06          ||      ADD     .L1X   8, B15, A13
  118018EC  2A584C06                  MVK     .S2    0FFFF98B0h, B12
  118018F0  6AC69D06                  MVKH    .S2    3B8C0000h, B13
  118018F4  EAC00806                  MVKH    .S2    11810000h, B12  ; XREF OUT: 0x118198B0:unk_118198B0
loc_118018F8:
  ; XREF IN: 0x11801980(Code_Near_Jump)
  118018F8  1F918402                  LDBU    .D2    *B14(491h), B5  ; XREF OUT: 0x1182D999:byte_1182D999
  118018FC  6432AC07          ||      LDW     .D1    *++A11(4), A15
  11801900  6E6C                      NOP            4
  11801902  C126                      ADD     .L2    1, B5, B4
  11801904  200FBC01          ||      ABSSP   .S1    A15, A3
  11801908  0B5A1302                  EXTU    .S2    B4, 26, 26, B4
  1180190C  F4AAB001          ||      STW     .D2    A3, *B12[B5]
  11801910  3E910402                  STB     .D2    B4, *B14(491h)  ; XREF OUT: 0x1182D999:byte_1182D999
  11801914  8786                      MV      .L2    B13, B4
  11801916  06B6                      MV      .L1X   B12, A5
  11801918  D302                      MVK     .S2    64, B5
  1180191A  D1CE                      ADD     .L2    -2, B5, B5
  1180191C  022020EC          .fphead n, l, W, BU, nobr, nosat, 1100001b
  11801920  A2031407          ||      MVC     .S2    B5, RILC
  11801924  E70C                      SPLOOPD        2
  11801926  EFDA              ||      MVC     .S2    B5, ILC
  11801928  BC0C                      LDW     .D1    *A5++(4), A3
  1180192A  6E4C                      NOP            3
  1180192C  672C                      SPMASK         1
  1180192E  4692              ||      MV      .L1X   B4, A4
  11801930  606E1000                  CMPGTSP .S1    A3, A4, A0
  11801934  01404304                  SPKERNEL        2,1
  11801938  D80F0CC2          ||[A0]  MV      .L1    A3, A4
  1180193C  4400C0E1          .fphead n, l, W, BU, nobr, nosat, 0001110b
  11801940  6E0C                      NOP
  11801942  4792                      MV      .L2X   A4, B4
  11801944  A88B5B02                  MVK     .S1    0FFFFB717h, A4
  11801948  13942810                  CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180194C  E8681D02          ||      MVKH    .S1    3AD10000h, A4
  11801950  00CEBD01                  MPYSP   .M1    A14, A15, A3
  11801954  00400000                  NOP            3
  11801958  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180195C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11801960  28444C02                  MVK     .S1    0FFFF9888h, A4
  11801964  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819888:unk_11819888
  11801968  6E2C                      NOP            2
  1180196A  C791                      MV      .L2X   A3, B4
  1180196C  92D9FD1F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11801970  74363402                  STW     .D1    A4, *A13++(4)
  11801974  59F02B00                  SUB     .L1X   A10, 1, A0
  11801978  5AE02B05          ||      SUB     .L2    B10, 1, B10
  1180197C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11801980  2181BCCF            [A0]  BNOP    .S1    loc_118018F8, 4  ; XREF OUT: 0x118018F8:loc_118018F8
  11801984  6402B0D1          ||[!A0] LDW     .D1    *A12, A3
  11801988  08188DD1            [!A0] EXTU    .S1    A3, 8, 24, A3
loc_1180198C:
  ; XREF IN: 0x118018A4(Code_Near_Jump)
  1180198C  1212                      MVK     .S1    16, A4
  1180198E  6866                      CMPEQ   .L1    A3, A4, A0
  11801990  111E00D0            [!A0] B       .S1    loc_11801A70  ; XREF OUT: 0x11801A70:loc_11801A70
  11801994  2BE200C2          ||[A0]  MVK     .S2    1C4h, B4
  11801998  5BA300D5          ||[!A0] MVK     .L2    0, B10
  1180199C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118019A0  59A300D6          ||[!A0] MVK     .L1    0, A12
  118019A4  F018ACD5          ||[!A0] MV      .D1X   B11, A11
  118019A8  891D33D6            [!A0] SET     .S1    A12, 24, 29, A12
  118019AC  C09E29CC          ||[A0]  ADDAD   .D1    A10, 0Ch, A24
  118019B0  8ADE2BD5            [!A0] SET     .S2    B10, 30, 30, B10
  118019B4  5A8093C2            [A0]  SUB     .L2    B4, 4, B5
  118019B8  785091CA            [A0]  ADD     .L1X   A10, B4, A21
  118019BC  785015CA            [A0]  ADD     .L1X   A10, B5, A20
  118019C0  2BFF7F02                  MVK     .S2    0FFFFFFFEh, B4
  118019C4  A706              ||      MVK     .L2    0, B5
  118019C6  B747              ||      ADDAW   .D2    B15, 2, B7
  118019C8  59A30009          ||      MVK     .L1    0, A18
  118019CC  A802E20B          ||      MVK     .S1    0FFFFC405h, A23
  118019D0  EB7F2502                  MVKH    .S2    4AFF0000h, B4
  118019D4  2930CC09          ||      MVK     .S1    0FFFF9860h, A19
  118019D8  5AA39000          ||      MVK     .L2    4, B1
  118019DC  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118019E0  8B9D9702                  SET     .S2    B5, 28, 29, B5
  118019E4  68B29E0B          ||      MVKH    .S1    3D640000h, A23
  118019E8  69402009                  MVKH    .S1    40800000h, A18
  118019EC  463A              ||      MV      .L1X   B4, A17
  118019EE  C6DA                      MV      .L1X   B5, A22
  118019F0  E8C08809          ||      MVKH    .S1    11810000h, A19  ; XREF OUT: 0x11819860:unk_11819860
loc_118019F4:
  ; XREF IN: 0x11801A54(Code_Near_Jump)
  118019F4  90C9FD0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118019F8  E6021C02                  LDW     .D2    *B7, B4
  118019FC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11801A00  62418201                  ADDKPC  .S2    loc_11801A08, B3, 2  ; XREF OUT: 0x11801A08:loc_11801A08
  11801A04  D80F4C02                  MV      .L1    A19, A4
loc_11801A08:
  ; XREF IN: 0x11801A00(Code_Near_Jump)
  11801A08  002E9201                  MPYSP   .M1    A17, A4, A3
  11801A0C  00400000                  NOP            3
  11801A10  004E8E01                  MPYSP   .M1    A18, A3, A3
  11801A14  00400000                  NOP            3
  11801A18  78018C01                  SPTRUNC .L1    A3, A3
  11801A1C  00400000                  NOP            3
  11801A20  A00C8D01                  SHL     .S1    A3, 8, A3
  11801A24  7402D001                  STW     .D1    A3, *A20
  11801A28  6456D001                  LDW     .D1    *A20++(8), A3
  11801A2C  7456D401                  STW     .D1    A3, *A21++(8)
  11801A30  6456E001                  LDW     .D1    *A24++(8), A3
  11801A34  58098C01                  INTSP   .L1    A3, A3
  11801A38  00400000                  NOP            3
  11801A3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11801A40  00CE8E01                  MPYSP   .M1    A22, A3, A3
  11801A44  00400000                  NOP            3
  11801A48  00EE8E01                  MPYSP   .M1    A23, A3, A3
  11801A4C  6E4C                      NOP            3
  11801A4E  B50D                      STW     .D2    A3, *B7++(4)
  11801A50  5AE08700                  SUB     .L2    B1, 1, B1
  11801A54  2161DA4F            [B1]  BNOP    .S1    loc_118019F4, 3  ; XREF OUT: 0x118019F4:loc_118019F4
  11801A58  5BA30055          ||[!B1] MVK     .L2    0, B10
  11801A5C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11801A60  59A30056          ||[!B1] MVK     .L1    0, A12
  11801A64  F018AC55          ||[!B1] MV      .D1X   B11, A11
  11801A68  881D3356            [!B1] SET     .S1    A12, 24, 29, A12
  11801A6C  8ADE2B55            [!B1] SET     .S2    B10, 30, 30, B10
loc_11801A70:
  ; XREF IN: 0x11801990(Code_Near_Jump)
  11801A70  A9ED8707                  MVK     .S1    0FDBh, A15
  11801A74  AB999905          ||      MVK     .S2    3333h, B11
  11801A78  59A31005          ||      MVK     .L1    4, A10
  11801A7C  F01ABD06          ||      ADD     .D1X   8, B15, A13
  11801A80  29CD4C07                  MVK     .S1    0FFFF999Ah, A14
  11801A84  EAD99F05          ||      MVKH    .S2    3FB30000h, B11
  11801A88  E824A007                  MVKH    .S1    40490000h, A15
  11801A8C  E8AC1F07                  MVKH    .S1    3F590000h, A14
loc_11801A90:
  ; XREF IN: 0x11801AF8(Code_Near_Jump)
  11801A90  6436B401                  LDW     .D1    *A13++(4), A3
  11801A94  6E230102                  LDW     .D2    *B14(48Ch), B4  ; XREF OUT: 0x1182D994:dword_1182D994
  11801A98  00400000                  NOP            3
  11801A9C  18828D01                  ADDSP   .L1    A12, A3, A3
  11801AA0  00600000                  NOP            4
  11801AA4  1A920C02                  ADDSP   .L2X   B4, A3, B4
  11801AA8  00400000                  NOP            3
  11801AAC  A28E2800                  CMPLTSP .S2    B4, B10, B0
  11801AB0  7E230122            [B0]  STW     .D2    B4, *B14(48Ch)  ; XREF OUT: 0x1182D994:dword_1182D994
  11801AB4  3A822832            [!B0] SUBSP   .L2    B4, B10, B4
  11801AB8  00400000                  NOP            3
  11801ABC  7E230132            [!B0] STW     .D2    B4, *B14(48Ch)  ; XREF OUT: 0x1182D994:dword_1182D994
  11801AC0  90F62600                  B       .S1    sub_11815274  ; XREF OUT: 0x11815274:sub_11815274
  11801AC4  00FE1102                  MPYSP   .M1X   A15, B4, A4
  11801AC8  62618301                  ADDKPC  .S2    loc_11801ACC, B3, 3  ; XREF OUT: 0x11801ACC:loc_11801ACC
loc_11801ACC:
  ; XREF IN: 0x11801AC8(Code_Near_Jump)
  11801ACC  6EE90002                  LDW     .D2    *B14(3A4h), B4  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  11801AD0  026E1102                  MPYSP   .M2    B11, B4, B4
  11801AD4  00600000                  NOP            4
  11801AD8  009E9001                  MPYSP   .M1X   A4, B4, A3
  11801ADC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11801AE0  00400000                  NOP            3
  11801AE4  00CE8D01                  MPYSP   .M1    A14, A3, A3
  11801AE8  00400000                  NOP            3
  11801AEC  7436AC01                  STW     .D1    A3, *A11++(4)
  11801AF0  59E02B00                  SUB     .L1    A10, 1, A0
  11801AF4  A0E12B05          ||      ADD     .S1    -1, A10, A10
  11801AF8  20A1ECCF            [A0]  BNOP    .S1    loc_11801A90, 5  ; XREF OUT: 0x11801A90:loc_11801A90
loc_11801AFC:
  ; XREF IN: 0x118017F4(Code_Near_Jump)
  11801AFC  520C8007                  ADDK    .S2    24, B15
  11801B00  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11801B02  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11801B04  7767                      LDW     .D2    *++B15(8), A14
  11801B06  F771                      LDW     .D2    *++B15(8), B3
  11801B08  6E0C                      NOP
  11801B0A  77D5                      LDDW    .D2    *++B15(8), B11:B10
  11801B0C  77D6                      LDDW    .D2    *++B15(8), B13:B12
  11801B0E  F767                      LDW     .D2    *++B15(8), A15
  11801B10  62A38C00                  BNOP    .S2    B3, 5
