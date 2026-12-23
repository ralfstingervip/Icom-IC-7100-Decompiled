; ============================================================================
; Function: sub_11812658
; Address:  0x11812658 - 0x11812F24 (size=2252 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FC8 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11812658:
  ; XREF IN: 0x11811FC8(Code_Near_Call)
  11812658  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181265C  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11812660  2606                      MVK     .L1    0, A4
  11812662  6E4C                      NOP            3
  11812664  74220E02                  STW     .D1    A4, *A3(44h)
  11812668  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181266C  4792                      MV      .L2X   A4, B4
  1181266E  6E4C                      NOP            3
  11812670  76020F02                  STW     .D1    B4, *A3(60h)
  11812674  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812678  00600000                  NOP            4
  1181267C  000020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11812680  50508001                  ADDK    .S1    160, A3
  11812684  74020C02                  STW     .D1    A4, *A3
  11812688  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181268C  2626                      MVK     .L1    1, A4
  1181268E  6E4C                      NOP            3
  11812690  74220C02                  STW     .D1    A4, *A3(4)
  11812694  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812698  40CE                      ADD     .L1    -2, A4, A4
  1181269A  6E4C                      NOP            3
  1181269C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118126A0  74220F02                  STW     .D1    A4, *A3(64h)
  118126A4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126A8  28784002                  MVK     .S1    0FFFF80F0h, A4
  118126AC  E8000002                  MVKH    .S1    10000h, A4
  118126B0  00200000                  NOP            2
  118126B4  74420F02                  STW     .D1    A4, *A3(68h)
  118126B8  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126BC  AA890002                  MVK     .S2    113h, B4
  118126C0  00400000                  NOP            3
  118126C4  76620F02                  STW     .D1    B4, *A3(6Ch)
  118126C8  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126CC  3326                      MVK     .S2    161, B4
  118126CE  6E4C                      NOP            3
  118126D0  76820F02                  STW     .D1    B4, *A3(70h)
  118126D4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126D8  2706                      MVK     .L2    0, B4
  118126DA  23EA                      SET     .S2    B4, 15, 15, B4
  118126DC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118126E0  00200000                  NOP            2
  118126E4  76A20F02                  STW     .D1    B4, *A3(74h)
  118126E8  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126EC  2766                      MVK     .L2    3, B4
  118126EE  6E4C                      NOP            3
  118126F0  76C20F02                  STW     .D1    B4, *A3(78h)
  118126F4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118126F8  2606                      MVK     .L1    0, A4
  118126FA  6E4C                      NOP            3
  118126FC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11812700  74E20F02                  STW     .D1    A4, *A3(7Ch)
  11812704  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812708  2A040002                  MVK     .S2    8, B4
  1181270C  EA7F0002                  MVKH    .S2    0FF0000h, B4
  11812710  00200000                  NOP            2
  11812714  50448001                  ADDK    .S1    136, A3
  11812718  76020C02                  STW     .D1    B4, *A3
  1181271C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812720  27FE                      MVK     .L2    31, B4
  11812722  6E4C                      NOP            3
  11812724  50528001                  ADDK    .S1    164, A3
  11812728  76020C02                  STW     .D1    B4, *A3
  1181272C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812730  28784002                  MVK     .S1    0FFFF80F0h, A4
  11812734  E8000002                  MVKH    .S1    10000h, A4
  11812738  00200000                  NOP            2
  1181273C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11812740  50548001                  ADDK    .S1    168, A3
  11812744  74020C02                  STW     .D1    A4, *A3
  11812748  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181274C  AA890002                  MVK     .S2    113h, B4
  11812750  00400000                  NOP            3
  11812754  50568001                  ADDK    .S1    172, A3
  11812758  76020C02                  STW     .D1    B4, *A3
  1181275C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812760  3226                      MVK     .S1    161, A4
  11812762  6E4C                      NOP            3
  11812764  50588001                  ADDK    .S1    176, A3
  11812768  74020C02                  STW     .D1    A4, *A3
  1181276C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812770  2706                      MVK     .L2    0, B4
  11812772  23EA                      SET     .S2    B4, 15, 15, B4
  11812774  00200000                  NOP            2
  11812778  505A8001                  ADDK    .S1    180, A3
  1181277C  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11812780  76020C02                  STW     .D1    B4, *A3
  11812784  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812788  2666                      MVK     .L1    3, A4
  1181278A  6E4C                      NOP            3
  1181278C  505C8001                  ADDK    .S1    184, A3
  11812790  74020C02                  STW     .D1    A4, *A3
  11812794  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812798  2606                      MVK     .L1    0, A4
  1181279A  6E4C                      NOP            3
  1181279C  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  118127A0  505E8001                  ADDK    .S1    188, A3
  118127A4  74020C02                  STW     .D1    A4, *A3
  118127A8  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118127AC  28040002                  MVK     .S1    8, A4
  118127B0  E87F0002                  MVKH    .S1    0FF0000h, A4
  118127B4  00200000                  NOP            2
  118127B8  50648001                  ADDK    .S1    200, A3
  118127BC  74020C02                  STW     .D1    A4, *A3
  118127C0  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118127C4  27AE                      MVK     .L2    13, B4
  118127C6  6E4C                      NOP            3
  118127C8  50C08001                  ADDK    .S1    384, A3
  118127CC  76020C02                  STW     .D1    B4, *A3
  118127D0  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118127D4  4692                      MV      .L1X   B4, A4
  118127D6  6E4C                      NOP            3
  118127D8  50C48001                  ADDK    .S1    392, A3
  118127DC  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  118127E0  74020C02                  STW     .D1    A4, *A3
  118127E4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118127E8  26CE                      MVK     .L1    14, A4
  118127EA  6E4C                      NOP            3
  118127EC  50C68001                  ADDK    .S1    396, A3
  118127F0  74020C02                  STW     .D1    A4, *A3
  118127F4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118127F8  4692                      MV      .L1X   B4, A4
  118127FA  6E4C                      NOP            3
  118127FC  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11812800  50C88001                  ADDK    .S1    400, A3
  11812804  74020C02                  STW     .D1    A4, *A3
  11812808  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181280C  A7CE                      MVK     .L2    14, B5
  1181280E  6E4C                      NOP            3
  11812810  52CA0002                  ADDK    .S2    404, B4
  11812814  F6029002                  STW     .D2    B5, *B4
  11812818  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181281C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11812820  2AE00702                  MVK     .S2    0FC0h, B4
  11812824  00400000                  NOP            3
  11812828  76820C02                  STW     .D1    B4, *A3(10h)
  1181282C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812830  AA0A0002                  MVK     .S2    15h, B4
  11812834  6A007E02                  MVKH    .S2    0FC000000h, B4
  11812838  00200000                  NOP            2
  1181283C  76A20C02                  STW     .D1    B4, *A3(14h)
  11812840  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812844  2606                      MVK     .L1    0, A4
  11812846  6E4C                      NOP            3
  11812848  74820E02                  STW     .D1    A4, *A3(50h)
  1181284C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812850  00600000                  NOP            4
  11812854  74620E02                  STW     .D1    A4, *A3(4Ch)
  11812858  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181285C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812860  00600000                  NOP            4
  11812864  74420E02                  STW     .D1    A4, *A3(48h)
  11812868  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181286C  C29E9202                  ADDAD   .D2    B4, 14h, B5
  11812870  CD10                      LDW     .D2    *B5, B4
  11812872  232A                      SET     .S2    B4, 9, 9, B4
  11812874  F6021402                  STW     .D2    B4, *B5
  11812878  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181287C  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11812880  50508001                  ADDK    .S1    160, A3
  11812884  64028C01                  LDW     .D1    *A3, A3
  11812888  82D1                      EXTU    .S1    A3, 22, 31, A0
  1181288A  2AA4                [A0]  BNOP    .S1    loc_118128A0, 5  ; XREF OUT: 0x118128A0:loc_118128A0
loc_1181288C:
  ; XREF IN: 0x11812898(Code_Near_Jump)
  1181288C  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812890  52500002                  ADDK    .S2    160, B4
  11812894  4D10                      LDW     .D2    *B4, B4
  11812896  03D2                      EXTU    .S2    B4, 22, 31, B0
  11812898  20A10630            [!B0] BNOP    .S1    loc_1181288C, 5  ; XREF OUT: 0x1181288C:loc_1181288C
  1181289C  008090E4          .fphead p, l, W, BU, br, nosat, 0100100b
loc_118128A0:
  ; XREF IN: 0x1181288A(Code_Near_Jump)
  118128A0  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118128A4  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  118128A8  E6029002                  LDW     .D2    *B4, B5
  118128AC  DA4F9402                  OR      .L2    2, B5, B5
  118128B0  F6029002                  STW     .D2    B5, *B4
  118128B4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118128B8  64028F01                  LDW     .D1    *A3(60h), A3
  118128BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118128C0  584F0C00                  AND     .L1    2, A3, A0
  118128C4  20A10CC0            [A0]  BNOP    .S1    loc_118128D8, 5  ; XREF OUT: 0x118128D8:loc_118128D8
loc_118128C8:
  ; XREF IN: 0x118128D4(Code_Near_Jump)
  118128C8  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118128CC  E6021302                  LDW     .D2    *B4(60h), B4
  118128D0  5A4F1000                  AND     .L2    2, B4, B0
  118128D4  20A10430            [!B0] BNOP    .S1    loc_118128C8, 5  ; XREF OUT: 0x118128C8:loc_118128C8
loc_118128D8:
  ; XREF IN: 0x118128C4(Code_Near_Jump)
  118128D8  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118128DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118128E0  C29E1202                  ADDAD   .D2    B4, 14h, B4
  118128E4  5D10                      LDW     .D2    *B4, B5
  118128E6  A30A                      SET     .S2    B5, 8, 8, B5
  118128E8  F6029002                  STW     .D2    B5, *B4
  118128EC  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118128F0  50508001                  ADDK    .S1    160, A3
  118128F4  64028C01                  LDW     .D1    *A3, A3
  118128F8  82F1                      EXTU    .S1    A3, 23, 31, A0
  118128FA  2AA6                [A0]  BNOP    .S1    loc_11812910, 5  ; XREF OUT: 0x11812910:loc_11812910
  118128FC  008050E8          .fphead p, l, W, BU, br, nosat, 1000010b
loc_11812900:
  ; XREF IN: 0x1181290C(Code_Near_Jump)
  11812900  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812904  52500002                  ADDK    .S2    160, B4
  11812908  4D10                      LDW     .D2    *B4, B4
  1181290A  03F2                      EXTU    .S2    B4, 23, 31, B0
  1181290C  20A10030            [!B0] BNOP    .S1    loc_11812900, 5  ; XREF OUT: 0x11812900:loc_11812900
loc_11812910:
  ; XREF IN: 0x118128FA(Code_Near_Jump)
  11812910  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812914  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812918  E6029002                  LDW     .D2    *B4, B5
  1181291C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11812920  DA2F9402                  OR      .L2    1, B5, B5
  11812924  F6029002                  STW     .D2    B5, *B4
  11812928  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181292C  64028F01                  LDW     .D1    *A3(60h), A3
  11812930  582F0C00                  AND     .L1    1, A3, A0
  11812934  20A118C0            [A0]  BNOP    .S1    loc_11812950, 5  ; XREF OUT: 0x11812950:loc_11812950
loc_11812938:
  ; XREF IN: 0x1181294C(Code_Near_Jump)
  11812938  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181293C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812940  E6021302                  LDW     .D2    *B4(60h), B4
  11812944  00600000                  NOP            4
  11812948  5A2F1000                  AND     .L2    1, B4, B0
  1181294C  20A1FE3F            [!B0] BNOP    .S1    loc_11812938, 5  ; XREF OUT: 0x11812938:loc_11812938
loc_11812950:
  ; XREF IN: 0x11812934(Code_Near_Jump)
  11812950  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812954  5AA30002                  MVK     .L2    0, B4
  11812958  8A0F1002                  SET     .S2    B4, 0, 15, B4
  1181295C  00200000                  NOP            2
  11812960  50608001                  ADDK    .S1    192, A3
  11812964  76020C02                  STW     .D1    B4, *A3
  11812968  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181296C  4692                      MV      .L1X   B4, A4
  1181296E  6E4C                      NOP            3
  11812970  50408001                  ADDK    .S1    128, A3
  11812974  74020C02                  STW     .D1    A4, *A3
  11812978  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  1181297C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11812980  00600000                  NOP            4
  11812984  C29E1202                  ADDAD   .D2    B4, 14h, B4
  11812988  5D10                      LDW     .D2    *B4, B5
  1181298A  A34A                      SET     .S2    B5, 10, 10, B5
  1181298C  F6029002                  STW     .D2    B5, *B4
  11812990  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812994  50508001                  ADDK    .S1    160, A3
  11812998  64028C01                  LDW     .D1    *A3, A3
  1181299C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  118129A0  82B1                      EXTU    .S1    A3, 21, 31, A0
  118129A2  AAA2                [A0]  BNOP    .S1    loc_118129B4, 5  ; XREF OUT: 0x118129B4:loc_118129B4
loc_118129A4:
  ; XREF IN: 0x118129B0(Code_Near_Jump)
  118129A4  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118129A8  52500002                  ADDK    .S2    160, B4
  118129AC  4D10                      LDW     .D2    *B4, B4
  118129AE  03B2                      EXTU    .S2    B4, 21, 31, B0
  118129B0  20A10230            [!B0] BNOP    .S1    loc_118129A4, 5  ; XREF OUT: 0x118129A4:loc_118129A4
loc_118129B4:
  ; XREF IN: 0x118129A2(Code_Near_Jump)
  118129B4  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118129B8  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  118129BC  008030E1          .fphead p, l, W, BU, br, nosat, 0001001b
  118129C0  E6029002                  LDW     .D2    *B4, B5
  118129C4  DA8F9402                  OR      .L2    4, B5, B5
  118129C8  F6029002                  STW     .D2    B5, *B4
  118129CC  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118129D0  64028F01                  LDW     .D1    *A3(60h), A3
  118129D4  588F0C00                  AND     .L1    4, A3, A0
  118129D8  20A11CC0            [A0]  BNOP    .S1    loc_118129F8, 5  ; XREF OUT: 0x118129F8:loc_118129F8
  118129DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_118129E0:
  ; XREF IN: 0x118129F4(Code_Near_Jump)
  118129E0  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118129E4  00600000                  NOP            4
  118129E8  E6021302                  LDW     .D2    *B4(60h), B4
  118129EC  00600000                  NOP            4
  118129F0  5A8F1000                  AND     .L2    4, B4, B0
  118129F4  20A10030            [!B0] BNOP    .S1    loc_118129E0, 5  ; XREF OUT: 0x118129E0:loc_118129E0
loc_118129F8:
  ; XREF IN: 0x118129D8(Code_Near_Jump)
  118129F8  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  118129FC  58A30002                  MVK     .L1    0, A4
  11812A00  00400000                  NOP            3
  11812A04  50048101                  ADDK    .S1    520, A3
  11812A08  74020C02                  STW     .D1    A4, *A3
  11812A0C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A10  50468101                  ADDK    .S1    652, A3
  11812A14  74020C02                  STW     .D1    A4, *A3
  11812A18  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A1C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812A20  C29E9202                  ADDAD   .D2    B4, 14h, B5
  11812A24  CD10                      LDW     .D2    *B5, B4
  11812A26  236A                      SET     .S2    B4, 11, 11, B4
  11812A28  F6021402                  STW     .D2    B4, *B5
  11812A2C  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A30  50508001                  ADDK    .S1    160, A3
  11812A34  64028C01                  LDW     .D1    *A3, A3
  11812A38  8291                      EXTU    .S1    A3, 20, 31, A0
  11812A3A  2AA6                [A0]  BNOP    .S1    loc_11812A50, 5  ; XREF OUT: 0x11812A50:loc_11812A50
  11812A3C  008050E8          .fphead p, l, W, BU, br, nosat, 1000010b
loc_11812A40:
  ; XREF IN: 0x11812A4C(Code_Near_Jump)
  11812A40  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A44  52500002                  ADDK    .S2    160, B4
  11812A48  4D10                      LDW     .D2    *B4, B4
  11812A4A  0392                      EXTU    .S2    B4, 20, 31, B0
  11812A4C  20A10030            [!B0] BNOP    .S1    loc_11812A40, 5  ; XREF OUT: 0x11812A40:loc_11812A40
loc_11812A50:
  ; XREF IN: 0x11812A3A(Code_Near_Jump)
  11812A50  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A54  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812A58  E6029002                  LDW     .D2    *B4, B5
  11812A5C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11812A60  DA0F9502                  OR      .L2    8, B5, B5
  11812A64  F6029002                  STW     .D2    B5, *B4
  11812A68  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A6C  64028F01                  LDW     .D1    *A3(60h), A3
  11812A70  580F0D00                  AND     .L1    8, A3, A0
  11812A74  20A116C0            [A0]  BNOP    .S1    loc_11812A8C, 5  ; XREF OUT: 0x11812A8C:loc_11812A8C
loc_11812A78:
  ; XREF IN: 0x11812A88(Code_Near_Jump)
  11812A78  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812A80  E6021302                  LDW     .D2    *B4(60h), B4
  11812A84  5A0F1100                  AND     .L2    8, B4, B0
  11812A88  20A1FC3F            [!B0] BNOP    .S1    loc_11812A78, 5  ; XREF OUT: 0x11812A78:loc_11812A78
loc_11812A8C:
  ; XREF IN: 0x11812A74(Code_Near_Jump)
  11812A8C  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812A90  C29E1202                  ADDAD   .D2    B4, 14h, B4
  11812A94  5D10                      LDW     .D2    *B4, B5
  11812A96  A38A                      SET     .S2    B5, 12, 12, B5
  11812A98  F6029002                  STW     .D2    B5, *B4
  11812A9C  000010E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  11812AA0  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812AA4  50508001                  ADDK    .S1    160, A3
  11812AA8  64028C01                  LDW     .D1    *A3, A3
  11812AAC  8271                      EXTU    .S1    A3, 19, 31, A0
  11812AAE  AAA4                [A0]  BNOP    .S1    loc_11812AC4, 5  ; XREF OUT: 0x11812AC4:loc_11812AC4
loc_11812AB0:
  ; XREF IN: 0x11812AC0(Code_Near_Jump)
  11812AB0  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812AB4  52500002                  ADDK    .S2    160, B4
  11812AB8  4D10                      LDW     .D2    *B4, B4
  11812ABA  0372                      EXTU    .S2    B4, 19, 31, B0
  11812ABC  008010E9          .fphead p, l, W, BU, br, nosat, 1001000b
  11812AC0  20A1F83F            [!B0] BNOP    .S1    loc_11812AB0, 5  ; XREF OUT: 0x11812AB0:loc_11812AB0
loc_11812AC4:
  ; XREF IN: 0x11812AAE(Code_Near_Jump)
  11812AC4  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812AC8  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812ACC  5D10                      LDW     .D2    *B4, B5
  11812ACE  A382                      SET     .S2    B5, 4, 4, B5
  11812AD0  F6029002                  STW     .D2    B5, *B4
  11812AD4  6C578101                  LDW     .D2    *B14(55Ch), A3  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812AD8  64028F01                  LDW     .D1    *A3(60h), A3
  11812ADC  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  11812AE0  8279                      EXTU    .S1    A3, 27, 31, A0
  11812AE2  2AA3                [A0]  BNOP    .S1    loc_11812AF8, 5  ; XREF OUT: 0x11812AF8:loc_11812AF8
loc_11812AE4:
  ; XREF IN: 0x11812AF4(Code_Near_Jump)
  11812AE4  6E570102                  LDW     .D2    *B14(55Ch), B4  ; XREF OUT: 0x1182DA64:pMCASP0_REGS
  11812AE8  00600000                  NOP            4
  11812AEC  E6021302                  LDW     .D2    *B4(60h), B4
  11812AF0  6E6C                      NOP            4
  11812AF2  037A                      EXTU    .S2    B4, 27, 31, B0
  11812AF4  20A10230            [!B0] BNOP    .S1    loc_11812AE4, 5  ; XREF OUT: 0x11812AE4:loc_11812AE4
loc_11812AF8:
  ; XREF IN: 0x11812AE2(Code_Near_Jump)
  11812AF8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812AFC  008020E2          .fphead n, l, W, BU, br, nosat, 0010001b
  11812B00  4792                      MV      .L2X   A4, B4
  11812B02  6E4C                      NOP            3
  11812B04  76220E02                  STW     .D1    B4, *A3(44h)
  11812B08  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B0C  76020F02                  STW     .D1    B4, *A3(60h)
  11812B10  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B14  50508001                  ADDK    .S1    160, A3
  11812B18  74020C02                  STW     .D1    A4, *A3
  11812B1C  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11812B20  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B24  2626                      MVK     .L1    1, A4
  11812B26  6E4C                      NOP            3
  11812B28  74220C02                  STW     .D1    A4, *A3(4)
  11812B2C  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B30  40CE                      ADD     .L1    -2, A4, A4
  11812B32  6E4C                      NOP            3
  11812B34  74220F02                  STW     .D1    A4, *A3(64h)
  11812B38  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B3C  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11812B40  2A7C4002                  MVK     .S2    0FFFF80F8h, B4
  11812B44  EA000002                  MVKH    .S2    10000h, B4
  11812B48  00200000                  NOP            2
  11812B4C  76420F02                  STW     .D1    B4, *A3(68h)
  11812B50  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B54  2706                      MVK     .L2    0, B4
  11812B56  6E4C                      NOP            3
  11812B58  76620F02                  STW     .D1    B4, *A3(6Ch)
  11812B5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11812B60  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B64  1206                      MVK     .S1    128, A4
  11812B66  6E4C                      NOP            3
  11812B68  74820F02                  STW     .D1    A4, *A3(70h)
  11812B6C  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B70  4692                      MV      .L1X   B4, A4
  11812B72  6E4C                      NOP            3
  11812B74  74A20F02                  STW     .D1    A4, *A3(74h)
  11812B78  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B7C  000040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11812B80  2626                      MVK     .L1    1, A4
  11812B82  6E4C                      NOP            3
  11812B84  74C20F02                  STW     .D1    A4, *A3(78h)
  11812B88  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B8C  3302                      MVK     .S2    32, B4
  11812B8E  6E4C                      NOP            3
  11812B90  76E20F02                  STW     .D1    B4, *A3(7Ch)
  11812B94  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812B98  2606                      MVK     .L1    0, A4
  11812B9A  6E4C                      NOP            3
  11812B9C  000020E9          .fphead n, l, W, BU, nobr, nosat, 1001001b
  11812BA0  50448001                  ADDK    .S1    136, A3
  11812BA4  74020C02                  STW     .D1    A4, *A3
  11812BA8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812BAC  27FE                      MVK     .L2    31, B4
  11812BAE  6E4C                      NOP            3
  11812BB0  50528001                  ADDK    .S1    164, A3
  11812BB4  76020C02                  STW     .D1    B4, *A3
  11812BB8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812BBC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11812BC0  2A784002                  MVK     .S2    0FFFF80F0h, B4
  11812BC4  EA000002                  MVKH    .S2    10000h, B4
  11812BC8  00200000                  NOP            2
  11812BCC  50548001                  ADDK    .S1    168, A3
  11812BD0  76020C02                  STW     .D1    B4, *A3
  11812BD4  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812BD8  50568001                  ADDK    .S1    172, A3
  11812BDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812BE0  74020C02                  STW     .D1    A4, *A3
  11812BE4  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812BE8  5206                      MVK     .S1    192, A4
  11812BEA  6E4C                      NOP            3
  11812BEC  50588001                  ADDK    .S1    176, A3
  11812BF0  74020C02                  STW     .D1    A4, *A3
  11812BF4  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812BF8  2606                      MVK     .L1    0, A4
  11812BFA  6E4C                      NOP            3
  11812BFC  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11812C00  505A8001                  ADDK    .S1    180, A3
  11812C04  74020C02                  STW     .D1    A4, *A3
  11812C08  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C0C  2726                      MVK     .L2    1, B4
  11812C0E  6E4C                      NOP            3
  11812C10  505C8001                  ADDK    .S1    184, A3
  11812C14  76020C02                  STW     .D1    B4, *A3
  11812C18  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C1C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11812C20  3202                      MVK     .S1    32, A4
  11812C22  6E4C                      NOP            3
  11812C24  505E8001                  ADDK    .S1    188, A3
  11812C28  74020C02                  STW     .D1    A4, *A3
  11812C2C  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C30  2606                      MVK     .L1    0, A4
  11812C32  6E4C                      NOP            3
  11812C34  50648001                  ADDK    .S1    200, A3
  11812C38  74020C02                  STW     .D1    A4, *A3
  11812C3C  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11812C40  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C44  4792                      MV      .L2X   A4, B4
  11812C46  6E4C                      NOP            3
  11812C48  76420E02                  STW     .D1    B4, *A3(48h)
  11812C4C  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C50  A8FC0002                  MVK     .S1    1F9h, A4
  11812C54  00400000                  NOP            3
  11812C58  74820C02                  STW     .D1    A4, *A3(10h)
  11812C5C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812C60  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C64  2646                      MVK     .L1    2, A4
  11812C66  6E4C                      NOP            3
  11812C68  74A20C02                  STW     .D1    A4, *A3(14h)
  11812C6C  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C70  00600000                  NOP            4
  11812C74  50C48001                  ADDK    .S1    392, A3
  11812C78  74020C02                  STW     .D1    A4, *A3
  11812C7C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812C80  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C84  A726                      MVK     .L2    1, B5
  11812C86  6E4C                      NOP            3
  11812C88  52C20002                  ADDK    .S2    388, B4
  11812C8C  F6029002                  STW     .D2    B5, *B4
  11812C90  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812C94  00600000                  NOP            4
  11812C98  C09E8E01                  ADDAD   .D1    A3, 14h, A3
  11812C9C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812CA0  64020C02                  LDW     .D1    *A3, A4
  11812CA4  88291102                  SET     .S1    A4, 9, 9, A4
  11812CA8  74020C02                  STW     .D1    A4, *A3
  11812CAC  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812CB0  52500002                  ADDK    .S2    160, B4
  11812CB4  4D10                      LDW     .D2    *B4, B4
  11812CB6  03D2                      EXTU    .S2    B4, 22, 31, B0
  11812CB8  20A11820            [B0]  BNOP    .S1    loc_11812CD0, 5  ; XREF OUT: 0x11812CD0:loc_11812CD0
  11812CBC  000010E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
loc_11812CC0:
  ; XREF IN: 0x11812CCC(Code_Near_Jump)
  11812CC0  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812CC4  52500002                  ADDK    .S2    160, B4
  11812CC8  4D10                      LDW     .D2    *B4, B4
  11812CCA  03D2                      EXTU    .S2    B4, 22, 31, B0
  11812CCC  20A10030            [!B0] BNOP    .S1    loc_11812CC0, 5  ; XREF OUT: 0x11812CC0:loc_11812CC0
loc_11812CD0:
  ; XREF IN: 0x11812CB8(Code_Near_Jump)
  11812CD0  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812CD4  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812CD8  E6029002                  LDW     .D2    *B4, B5
  11812CDC  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11812CE0  DA4F9402                  OR      .L2    2, B5, B5
  11812CE4  F6029002                  STW     .D2    B5, *B4
  11812CE8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812CEC  64028F01                  LDW     .D1    *A3(60h), A3
  11812CF0  584F0C00                  AND     .L1    2, A3, A0
  11812CF4  20A116C0            [A0]  BNOP    .S1    loc_11812D0C, 5  ; XREF OUT: 0x11812D0C:loc_11812D0C
loc_11812CF8:
  ; XREF IN: 0x11812D08(Code_Near_Jump)
  11812CF8  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812CFC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812D00  E6021302                  LDW     .D2    *B4(60h), B4
  11812D04  5A4F1000                  AND     .L2    2, B4, B0
  11812D08  20A1FC3F            [!B0] BNOP    .S1    loc_11812CF8, 5  ; XREF OUT: 0x11812CF8:loc_11812CF8
loc_11812D0C:
  ; XREF IN: 0x11812CF4(Code_Near_Jump)
  11812D0C  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D10  C29E9202                  ADDAD   .D2    B4, 14h, B5
  11812D14  CD10                      LDW     .D2    *B5, B4
  11812D16  230A                      SET     .S2    B4, 8, 8, B4
  11812D18  F6021402                  STW     .D2    B4, *B5
  11812D1C  000010E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  11812D20  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D24  50508001                  ADDK    .S1    160, A3
  11812D28  64028C01                  LDW     .D1    *A3, A3
  11812D2C  82F1                      EXTU    .S1    A3, 23, 31, A0
  11812D2E  AAA4                [A0]  BNOP    .S1    loc_11812D44, 5  ; XREF OUT: 0x11812D44:loc_11812D44
loc_11812D30:
  ; XREF IN: 0x11812D40(Code_Near_Jump)
  11812D30  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D34  52500002                  ADDK    .S2    160, B4
  11812D38  4D10                      LDW     .D2    *B4, B4
  11812D3A  03F2                      EXTU    .S2    B4, 23, 31, B0
  11812D3C  008010E9          .fphead p, l, W, BU, br, nosat, 1001000b
  11812D40  20A1F83F            [!B0] BNOP    .S1    loc_11812D30, 5  ; XREF OUT: 0x11812D30:loc_11812D30
loc_11812D44:
  ; XREF IN: 0x11812D2E(Code_Near_Jump)
  11812D44  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D48  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812D4C  E6029002                  LDW     .D2    *B4, B5
  11812D50  DA2F9402                  OR      .L2    1, B5, B5
  11812D54  F6029002                  STW     .D2    B5, *B4
  11812D58  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D5C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812D60  64028F01                  LDW     .D1    *A3(60h), A3
  11812D64  582F0C00                  AND     .L1    1, A3, A0
  11812D68  20A110C0            [A0]  BNOP    .S1    loc_11812D80, 5  ; XREF OUT: 0x11812D80:loc_11812D80
loc_11812D6C:
  ; XREF IN: 0x11812D78(Code_Near_Jump)
  11812D6C  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D70  E6021302                  LDW     .D2    *B4(60h), B4
  11812D74  5A2F1000                  AND     .L2    1, B4, B0
  11812D78  20A10630            [!B0] BNOP    .S1    loc_11812D6C, 5  ; XREF OUT: 0x11812D6C:loc_11812D6C
  11812D7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11812D80:
  ; XREF IN: 0x11812D68(Code_Near_Jump)
  11812D80  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D84  5AA30002                  MVK     .L2    0, B4
  11812D88  8A0F1002                  SET     .S2    B4, 0, 15, B4
  11812D8C  00200000                  NOP            2
  11812D90  50408001                  ADDK    .S1    128, A3
  11812D94  76020C02                  STW     .D1    B4, *A3
  11812D98  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812D9C  D81F1002                  MV      .L1X   B4, A4
  11812DA0  00400000                  NOP            3
  11812DA4  50608001                  ADDK    .S1    192, A3
  11812DA8  74020C02                  STW     .D1    A4, *A3
  11812DAC  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812DB0  C29E1202                  ADDAD   .D2    B4, 14h, B4
  11812DB4  5D10                      LDW     .D2    *B4, B5
  11812DB6  A34A                      SET     .S2    B5, 10, 10, B5
  11812DB8  F6029002                  STW     .D2    B5, *B4
  11812DBC  000010E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  11812DC0  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812DC4  50508001                  ADDK    .S1    160, A3
  11812DC8  64028C01                  LDW     .D1    *A3, A3
  11812DCC  82B1                      EXTU    .S1    A3, 21, 31, A0
  11812DCE  AAA4                [A0]  BNOP    .S1    loc_11812DE4, 5  ; XREF OUT: 0x11812DE4:loc_11812DE4
loc_11812DD0:
  ; XREF IN: 0x11812DE0(Code_Near_Jump)
  11812DD0  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812DD4  52500002                  ADDK    .S2    160, B4
  11812DD8  4D10                      LDW     .D2    *B4, B4
  11812DDA  03B2                      EXTU    .S2    B4, 21, 31, B0
  11812DDC  008010E9          .fphead p, l, W, BU, br, nosat, 1001000b
  11812DE0  20A1F83F            [!B0] BNOP    .S1    loc_11812DD0, 5  ; XREF OUT: 0x11812DD0:loc_11812DD0
loc_11812DE4:
  ; XREF IN: 0x11812DCE(Code_Near_Jump)
  11812DE4  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812DE8  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812DEC  E6029002                  LDW     .D2    *B4, B5
  11812DF0  DA8F9402                  OR      .L2    4, B5, B5
  11812DF4  F6029002                  STW     .D2    B5, *B4
  11812DF8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812DFC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812E00  64028F01                  LDW     .D1    *A3(60h), A3
  11812E04  588F0C00                  AND     .L1    4, A3, A0
  11812E08  20A110C0            [A0]  BNOP    .S1    loc_11812E20, 5  ; XREF OUT: 0x11812E20:loc_11812E20
loc_11812E0C:
  ; XREF IN: 0x11812E18(Code_Near_Jump)
  11812E0C  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E10  E6021302                  LDW     .D2    *B4(60h), B4
  11812E14  5A8F1000                  AND     .L2    4, B4, B0
  11812E18  20A10630            [!B0] BNOP    .S1    loc_11812E0C, 5  ; XREF OUT: 0x11812E0C:loc_11812E0C
  11812E1C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11812E20:
  ; XREF IN: 0x11812E08(Code_Near_Jump)
  11812E20  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E24  2606                      MVK     .L1    0, A4
  11812E26  6E4C                      NOP            3
  11812E28  50028101                  ADDK    .S1    516, A3
  11812E2C  74020C02                  STW     .D1    A4, *A3
  11812E30  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E34  00600000                  NOP            4
  11812E38  50448101                  ADDK    .S1    648, A3
  11812E3C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812E40  74020C02                  STW     .D1    A4, *A3
  11812E44  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E48  C29E9202                  ADDAD   .D2    B4, 14h, B5
  11812E4C  CD10                      LDW     .D2    *B5, B4
  11812E4E  236A                      SET     .S2    B4, 11, 11, B4
  11812E50  F6021402                  STW     .D2    B4, *B5
  11812E54  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E58  50508001                  ADDK    .S1    160, A3
  11812E5C  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  11812E60  64028C01                  LDW     .D1    *A3, A3
  11812E64  8291                      EXTU    .S1    A3, 20, 31, A0
  11812E66  2AA3                [A0]  BNOP    .S1    loc_11812E78, 5  ; XREF OUT: 0x11812E78:loc_11812E78
loc_11812E68:
  ; XREF IN: 0x11812E74(Code_Near_Jump)
  11812E68  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E6C  52500002                  ADDK    .S2    160, B4
  11812E70  4D10                      LDW     .D2    *B4, B4
  11812E72  0392                      EXTU    .S2    B4, 20, 31, B0
  11812E74  20A10430            [!B0] BNOP    .S1    loc_11812E68, 5  ; XREF OUT: 0x11812E68:loc_11812E68
loc_11812E78:
  ; XREF IN: 0x11812E66(Code_Near_Jump)
  11812E78  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E7C  008050E2          .fphead p, l, W, BU, br, nosat, 0010010b
  11812E80  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812E84  E6029002                  LDW     .D2    *B4, B5
  11812E88  DA0F9502                  OR      .L2    8, B5, B5
  11812E8C  F6029002                  STW     .D2    B5, *B4
  11812E90  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812E94  64028F01                  LDW     .D1    *A3(60h), A3
  11812E98  580F0D00                  AND     .L1    8, A3, A0
  11812E9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812EA0  20A10AC0            [A0]  BNOP    .S1    loc_11812EB4, 5  ; XREF OUT: 0x11812EB4:loc_11812EB4
loc_11812EA4:
  ; XREF IN: 0x11812EB0(Code_Near_Jump)
  11812EA4  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812EA8  E6021302                  LDW     .D2    *B4(60h), B4
  11812EAC  5A0F1100                  AND     .L2    8, B4, B0
  11812EB0  20A10230            [!B0] BNOP    .S1    loc_11812EA4, 5  ; XREF OUT: 0x11812EA4:loc_11812EA4
loc_11812EB4:
  ; XREF IN: 0x11812EA0(Code_Near_Jump)
  11812EB4  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812EB8  C29E1202                  ADDAD   .D2    B4, 14h, B4
  11812EBC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812EC0  5D10                      LDW     .D2    *B4, B5
  11812EC2  A38A                      SET     .S2    B5, 12, 12, B5
  11812EC4  F6029002                  STW     .D2    B5, *B4
  11812EC8  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812ECC  50508001                  ADDK    .S1    160, A3
  11812ED0  64028C01                  LDW     .D1    *A3, A3
  11812ED4  8271                      EXTU    .S1    A3, 19, 31, A0
  11812ED6  AAA5                [A0]  BNOP    .S1    loc_11812EEC, 5  ; XREF OUT: 0x11812EEC:loc_11812EEC
loc_11812ED8:
  ; XREF IN: 0x11812EE8(Code_Near_Jump)
  11812ED8  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812EDC  008030E4          .fphead p, l, W, BU, br, nosat, 0100001b
  11812EE0  52500002                  ADDK    .S2    160, B4
  11812EE4  4D10                      LDW     .D2    *B4, B4
  11812EE6  0372                      EXTU    .S2    B4, 19, 31, B0
  11812EE8  20A1FC3F            [!B0] BNOP    .S1    loc_11812ED8, 5  ; XREF OUT: 0x11812ED8:loc_11812ED8
loc_11812EEC:
  ; XREF IN: 0x11812ED6(Code_Near_Jump)
  11812EEC  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812EF0  C29E1102                  ADDAD   .D2    B4, 0Ch, B4
  11812EF4  5D10                      LDW     .D2    *B4, B5
  11812EF6  A382                      SET     .S2    B5, 4, 4, B5
  11812EF8  F6029002                  STW     .D2    B5, *B4
  11812EFC  000050E4          .fphead p, l, W, BU, nobr, nosat, 0100010b
  11812F00  6C588101                  LDW     .D2    *B14(560h), A3  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812F04  64028F01                  LDW     .D1    *A3(60h), A3
  11812F08  8279                      EXTU    .S1    A3, 27, 31, A0
  11812F0A  2AA4                [A0]  BNOP    .S1    loc_11812F20, 5  ; XREF OUT: 0x11812F20:loc_11812F20
loc_11812F0C:
  ; XREF IN: 0x11812F18(Code_Near_Jump)
  11812F0C  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11812F10  E6021302                  LDW     .D2    *B4(60h), B4
  11812F14  0A7F1300                  EXTU    .S2    B4, 27, 31, B0
  11812F18  20A10630            [!B0] BNOP    .S1    loc_11812F0C, 5  ; XREF OUT: 0x11812F0C:loc_11812F0C
  11812F1C  008090E0          .fphead p, l, W, BU, br, nosat, 0000100b
loc_11812F20:
  ; XREF IN: 0x11812F0A(Code_Near_Jump)
  11812F20  62A38C00                  BNOP    .S2    B3, 5
