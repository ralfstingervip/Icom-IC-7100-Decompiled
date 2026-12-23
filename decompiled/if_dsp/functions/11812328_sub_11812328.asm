; ============================================================================
; Function: sub_11812328
; Address:  0x11812328 - 0x11812658 (size=816 bytes, chunks=1)
; Callers (1):
;   <- 0x11811F90 (dsp_init) [Code_Near_Call]
; ============================================================================

sub_11812328:
  ; XREF IN: 0x11811F90(Code_Near_Call)
  11812328  52ECFF07                  ADDK    .S2    -40, B15
  1181232C  2706                      MVK     .L2    0, B4
  1181232E  45BC                      STW     .D2    A8, *-B15(4)
  11812330  4672                      MV      .L1X   B4, A3
  11812332  35CC                      STW     .D2    A7, *-B15(8)
  11812334  92B9                      MVK     .S1    29, A3
  11812336  35EC                      STW     .D2    A7, *-B15(0Ch)
  11812338  4672                      MV      .L1X   B4, A3
  1181233A  B58C                      STW     .D2    A7, *-B15(10h)
  1181233C  000000EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  11812340  2726                      MVK     .L2    1, B4
  11812342  C5BC                      STW     .D2    A8, *-B15(14h)
  11812344  2746                      MVK     .L2    2, B4
  11812346  C5DC                      STW     .D2    A8, *-B15(18h)
  11812348  A665                      MVK     .L1    3, A3
  1181234A  B5EC                      STW     .D2    A7, *-B15(1Ch)
  1181234C  A6A5                      MVK     .L1    5, A3
  1181234E  358D                      STW     .D2    A7, *-B15(20h)
  11812350  A6E5                      MVK     .L1    7, A3
  11812352  35AD                      STW     .D2    A7, *-B15(24h)
  11812354  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812358  2A808002                  MVK     .S2    100h, B5
  1181235C  0000E0E3          .fphead n, l, W, BU, nobr, nosat, 0011111b
  11812360  6E4C                      NOP            3
  11812362  41A2                      ADD     .L2    B5, B4, B4
  11812364  5D10                      LDW     .D2    *B4, B5
  11812366  6E6C                      NOP            4
  11812368  5ACF9702                  AND     .L2    -2, B5, B5
  1181236C  5510                      STW     .D2    B5, *B4
  1181236E  2706                      MVK     .L2    0, B4
  11812370  F6223C02                  STW     .D2    B4, *B15(4)
  11812374  DA881000                  CMPGT   .L2    4, B4, B0
  11812378  20A11630            [!B0] BNOP    .S1    loc_1181238C, 5  ; XREF OUT: 0x1181238C:loc_1181238C
  1181237C  000060E1          .fphead n, l, W, BU, nobr, nosat, 0001011b
loc_11812380:
  ; XREF IN: 0x11812388(Code_Near_Jump)
  11812380  4126                      ADD     .L2    1, B4, B4
  11812382  45BC                      STW     .D2    A8, *-B15(4)
  11812384  DA881000                  CMPGT   .L2    4, B4, B0
  11812388  20A10020            [B0]  BNOP    .S1    loc_11812380, 5  ; XREF OUT: 0x11812380:loc_11812380
loc_1181238C:
  ; XREF IN: 0x11812378(Code_Near_Jump)
  1181238C  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812390  28808001                  MVK     .S1    100h, A3
  11812394  6E4C                      NOP            3
  11812396  3072                      ADD     .L1X   A3, B4, A3
  11812398  64020C02                  LDW     .D1    *A3, A4
  1181239C  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  118123A0  6E6C                      NOP            4
  118123A2  420A                      CLR     .S1    A4, 8, 8, A4
  118123A4  74020C02                  STW     .D1    A4, *A3
  118123A8  6E5C8102                  LDW     .D2    *B14(570h), B5  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118123AC  E6423C02                  LDW     .D2    *B15(8), B4
  118123B0  28808001                  MVK     .S1    100h, A3
  118123B4  6E2C                      NOP            2
  118123B6  B072                      ADD     .L1X   A3, B5, A3
  118123B8  64020C02                  LDW     .D1    *A3, A4
  118123BC  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  118123C0  030E                      SHL     .S2    B4, 8, B4
  118123C2  6E4C                      NOP            3
  118123C4  F89F1002                  OR      .L1X   A4, B4, A4
  118123C8  74020C02                  STW     .D1    A4, *A3
  118123CC  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118123D0  28808001                  MVK     .S1    100h, A3
  118123D4  6E4C                      NOP            3
  118123D6  3072                      ADD     .L1X   A3, B4, A3
  118123D8  64020C02                  LDW     .D1    *A3, A4
  118123DC  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  118123E0  6E6C                      NOP            4
  118123E2  42A2                      CLR     .S1    A4, 5, 5, A4
  118123E4  74020C02                  STW     .D1    A4, *A3
  118123E8  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118123EC  28808001                  MVK     .S1    100h, A3
  118123F0  6E4C                      NOP            3
  118123F2  4072                      ADD     .L1X   A3, B4, A4
  118123F4  3C00                      LDW     .D1    *A4, A3
  118123F6  6E6C                      NOP            4
  118123F8  C229                      CLR     .S1    A3, 9, 9, A3
  118123FA  3400                      STW     .D1    A3, *A4
  118123FC  000020EE          .fphead n, l, W, BU, nobr, nosat, 1110001b
  11812400  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812404  28808001                  MVK     .S1    100h, A3
  11812408  6E4C                      NOP            3
  1181240A  3072                      ADD     .L1X   A3, B4, A3
  1181240C  64020C02                  LDW     .D1    *A3, A4
  11812410  00600000                  NOP            4
  11812414  58EF1202                  AND     .L1    -9, A4, A4
  11812418  74020C02                  STW     .D1    A4, *A3
  1181241C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11812420  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812424  28808001                  MVK     .S1    100h, A3
  11812428  6E4C                      NOP            3
  1181242A  3072                      ADD     .L1X   A3, B4, A3
  1181242C  64020C02                  LDW     .D1    *A3, A4
  11812430  6E6C                      NOP            4
  11812432  2282                      SET     .S1    A4, 4, 4, A4
  11812434  74020C02                  STW     .D1    A4, *A3
  11812438  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  1181243C  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11812440  28808001                  MVK     .S1    100h, A3
  11812444  6E4C                      NOP            3
  11812446  3072                      ADD     .L1X   A3, B4, A3
  11812448  64020C02                  LDW     .D1    *A3, A4
  1181244C  00600000                  NOP            4
  11812450  58AF1302                  AND     .L1    -3, A4, A4
  11812454  74020C02                  STW     .D1    A4, *A3
  11812458  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  1181245C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812460  2A808002                  MVK     .S2    100h, B5
  11812464  6E4C                      NOP            3
  11812466  41A2                      ADD     .L2    B5, B4, B4
  11812468  5D10                      LDW     .D2    *B4, B5
  1181246A  6E6C                      NOP            4
  1181246C  C382                      CLR     .S2    B5, 4, 4, B5
  1181246E  5510                      STW     .D2    B5, *B4
  11812470  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812474  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11812476  6E4C                      NOP            3
  11812478  50888001                  ADDK    .S1    272, A3
  1181247C  0000C0E5          .fphead n, l, W, BU, nobr, nosat, 0101110b
  11812480  76020C02                  STW     .D1    B4, *A3
  11812484  E6823C02                  LDW     .D2    *B15(10h), B4
  11812488  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  1181248C  6E6C                      NOP            4
  1181248E  23EA                      SET     .S2    B4, 15, 15, B4
  11812490  50948001          ||      ADDK    .S1    296, A3
  11812494  76020C02                  STW     .D1    B4, *A3
  11812498  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  1181249C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118124A0  00600000                  NOP            4
  118124A4  509E8001                  ADDK    .S1    316, A3
  118124A8  64028C01                  LDW     .D1    *A3, A3
  118124AC  582F0C00                  AND     .L1    1, A3, A0
  118124B0  20A116D0            [!A0] BNOP    .S1    loc_118124CC, 5  ; XREF OUT: 0x118124CC:loc_118124CC
loc_118124B4:
  ; XREF IN: 0x118124C8(Code_Near_Jump)
  118124B4  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118124B8  529E0002                  ADDK    .S2    316, B4
  118124BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118124C0  4D10                      LDW     .D2    *B4, B4
  118124C2  6E6C                      NOP            4
  118124C4  5A2F1000                  AND     .L2    1, B4, B0
  118124C8  20A1FA2F            [B0]  BNOP    .S1    loc_118124B4, 5  ; XREF OUT: 0x118124B4:loc_118124B4
loc_118124CC:
  ; XREF IN: 0x118124B0(Code_Near_Jump)
  118124CC  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118124D0  CDBC                      LDW     .D2    *-B15(14h), A8
  118124D2  6E6C                      NOP            4
  118124D4  518E8001                  ADDK    .S1    284, A3
  118124D8  8AEF1102          ||      SET     .S2    B4, 15, 15, B4
  118124DC  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  118124E0  76020C02                  STW     .D1    B4, *A3
  118124E4  E6C23C02                  LDW     .D2    *B15(18h), B4
  118124E8  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118124EC  6E6C                      NOP            4
  118124EE  23EA                      SET     .S2    B4, 15, 15, B4
  118124F0  50908001          ||      ADDK    .S1    288, A3
  118124F4  76020C02                  STW     .D1    B4, *A3
  118124F8  E6E23C02                  LDW     .D2    *B15(1Ch), B4
  118124FC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11812500  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812504  6E6C                      NOP            4
  11812506  23EA                      SET     .S2    B4, 15, 15, B4
  11812508  50B08001          ||      ADDK    .S1    352, A3
  1181250C  76020C02                  STW     .D1    B4, *A3
  11812510  E6023D02                  LDW     .D2    *B15(20h), B4
  11812514  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812518  6E6C                      NOP            4
  1181251A  23EA                      SET     .S2    B4, 15, 15, B4
  1181251C  082040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11812520  50B28001          ||      ADDK    .S1    356, A3
  11812524  76020C02                  STW     .D1    B4, *A3
  11812528  E6223D02                  LDW     .D2    *B15(24h), B4
  1181252C  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812530  6E6C                      NOP            4
  11812532  23EA                      SET     .S2    B4, 15, 15, B4
  11812534  50B68001          ||      ADDK    .S1    364, A3
  11812538  76020C02                  STW     .D1    B4, *A3
  1181253C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11812540  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812544  2A9C8002                  MVK     .S2    138h, B5
  11812548  6E4C                      NOP            3
  1181254A  51A2                      ADD     .L2    B5, B4, B5
  1181254C  CD10                      LDW     .D2    *B5, B4
  1181254E  6E6C                      NOP            4
  11812550  DA2F1002                  OR      .L2    1, B4, B4
  11812554  F6021402                  STW     .D2    B4, *B5
  11812558  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  1181255C  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11812560  00600000                  NOP            4
  11812564  509E8001                  ADDK    .S1    316, A3
  11812568  64028C01                  LDW     .D1    *A3, A3
  1181256C  582F0C00                  AND     .L1    1, A3, A0
  11812570  20A116D0            [!A0] BNOP    .S1    loc_1181258C, 5  ; XREF OUT: 0x1181258C:loc_1181258C
loc_11812574:
  ; XREF IN: 0x11812588(Code_Near_Jump)
  11812574  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812578  529E0002                  ADDK    .S2    316, B4
  1181257C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11812580  4D10                      LDW     .D2    *B4, B4
  11812582  6E6C                      NOP            4
  11812584  5A2F1000                  AND     .L2    1, B4, B0
  11812588  20A1FA2F            [B0]  BNOP    .S1    loc_11812574, 5  ; XREF OUT: 0x11812574:loc_11812574
loc_1181258C:
  ; XREF IN: 0x11812570(Code_Near_Jump)
  1181258C  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  11812590  2A808002                  MVK     .S2    100h, B5
  11812594  6E4C                      NOP            3
  11812596  51A2                      ADD     .L2    B5, B4, B5
  11812598  CD10                      LDW     .D2    *B5, B4
  1181259A  6E6C                      NOP            4
  1181259C  000020EC          .fphead n, l, W, BU, nobr, nosat, 1100001b
  118125A0  DA0F1102                  OR      .L2    8, B4, B4
  118125A4  C510                      STW     .D2    B4, *B5
  118125A6  2706                      MVK     .L2    0, B4
  118125A8  F6223C02                  STW     .D2    B4, *B15(4)
  118125AC  28B08401                  MVK     .S1    960h, A3
  118125B0  287E                      CMPGT   .L1X   A3, B4, A0
  118125B2  BAA4                [!A0] BNOP    .S1    loc_118125C4, 5  ; XREF OUT: 0x118125C4:loc_118125C4
loc_118125B4:
  ; XREF IN: 0x118125C0(Code_Near_Jump)
  118125B4  4126                      ADD     .L2    1, B4, B4
  118125B6  45BC                      STW     .D2    A8, *-B15(4)
  118125B8  FA9A0C00                  CMPLT   .L2X   B4, A3, B0
  118125BC  008040E6          .fphead n, l, W, BU, br, nosat, 0110010b
  118125C0  20A1FA2F            [B0]  BNOP    .S1    loc_118125B4, 5  ; XREF OUT: 0x118125B4:loc_118125B4
loc_118125C4:
  ; XREF IN: 0x118125B2(Code_Near_Jump)
  118125C4  6E5C0102                  LDW     .D2    *B14(570h), B4  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118125C8  28808001                  MVK     .S1    100h, A3
  118125CC  6E4C                      NOP            3
  118125CE  3072                      ADD     .L1X   A3, B4, A3
  118125D0  64020C02                  LDW     .D1    *A3, A4
  118125D4  00600000                  NOP            4
  118125D8  D82F1002                  OR      .L1    1, A4, A4
  118125DC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118125E0  74020C02                  STW     .D1    A4, *A3
  118125E4  6C5C8101                  LDW     .D2    *B14(570h), A3  ; XREF OUT: 0x1182DA78:pPLLC0_REGS
  118125E8  2606                      MVK     .L1    0, A4
  118125EA  6E4C                      NOP            3
  118125EC  50F88001                  ADDK    .S1    496, A3
  118125F0  74020C02                  STW     .D1    A4, *A3
  118125F4  6E530102                  LDW     .D2    *B14(54Ch), B4  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  118125F8  A8898501                  MVK     .S1    0B13h, A3
  118125FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11812600  E8F3C101                  MVKH    .S1    83E70000h, A3
  11812604  6E2C                      NOP            2
  11812606  35C8                      STW     .D2    A3, *B4(38h)
  11812608  6E538102                  LDW     .D2    *B14(54Ch), B5  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  1181260C  2AF07802                  MVK     .S2    0FFFFF1E0h, B4
  11812610  6AD24A02                  MVKH    .S2    95A40000h, B4
  11812614  6E2C                      NOP            2
  11812616  C5F8                      STW     .D2    B4, *B5(3Ch)
  11812618  6E530102                  LDW     .D2    *B14(54Ch), B4  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  1181261C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11812620  28C48001                  MVK     .S1    188h, A3
  11812624  6E4C                      NOP            3
  11812626  4072                      ADD     .L1X   A3, B4, A4
  11812628  3C00                      LDW     .D1    *A4, A3
  1181262A  6E6C                      NOP            4
  1181262C  D88F8C01                  OR      .L1    4, A3, A3
  11812630  74029001                  STW     .D1    A3, *A4
  11812634  6E530102                  LDW     .D2    *B14(54Ch), B4  ; XREF OUT: 0x1182DA54:pSYSCFG0_REGS
  11812638  2AC48002                  MVK     .S2    188h, B5
  1181263C  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11812640  6E4C                      NOP            3
  11812642  41A2                      ADD     .L2    B5, B4, B4
  11812644  5D10                      LDW     .D2    *B4, B5
  11812646  6E6C                      NOP            4
  11812648  DA2F9402                  OR      .L2    1, B5, B5
  1181264C  F6029002                  STW     .D2    B5, *B4
  11812650  52148007                  ADDK    .S2    40, B15
  11812654  62A38C00                  BNOP    .S2    B3, 5
