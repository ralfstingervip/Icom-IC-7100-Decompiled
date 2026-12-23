; ============================================================================
; Function: dsp_main_loop
; Address:  0x118113A8 - 0x11811604 (size=604 bytes, chunks=1)
; Callers (1):
;   <- 0x118145E8 (main) [Code_Near_Call]
; Callees (1):
;   -> 0x11811204 (sub_11811204) [Code_Near_Call]
; ============================================================================

dsp_main_loop:
  ; XREF IN: 0x118145E8(Code_Near_Call)
  118113A8  F736                      STW     .D2    B13, *B15--(8)
  118113AA  7736                      STW     .D2    B12, *B15--(8)
  118113AC  7795                      STDW    .D2    B11:B10, *B15--(8)
  118113AE  F731                      STW     .D2    B3, *B15--(8)
  118113B0  7726                      STW     .D2    A12, *B15--(8)
  118113B2  7785                      STDW    .D2    A11:A10, *B15--(8)
loc_118113B4:
  ; XREF IN: 0x118114E0(Code_Near_Jump), 0x1181150C(Code_Near_Jump), 0x118115EC(Code_Near_Jump), 0x118115F4(Code_Near_Jump), 0x11811600(Code_Near_Jump)
  118113B4  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118113B8  52340802                  ADDK    .S2    4200, B4
  118113BC  0000D0E3          .fphead p, l, W, BU, nobr, nosat, 0011110b
  118113C0  5D10                      LDW     .D2    *B4, B5
  118113C2  6E6C                      NOP            4
  118113C4  0ABF1702                  EXTU    .S2    B5, 29, 31, B4
  118113C8  4A181302                  EXT     .S2    B4, 24, 24, B4
  118113CC  0ADF9702                  EXTU    .S2    B5, 30, 31, B5
  118113D0  FA8F9402                  OR      .L2    B4, B5, B5
  118113D4  5A2A1400                  CMPEQ   .L2    1, B5, B0
  118113D8  11100030            [!B0] B       .S1    loc_11811440  ; XREF OUT: 0x11811440:loc_11811440
  118113DC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118113E0  2B62BD32          ||[!B0] MVK     .S2    7AC4h, B5
  118113E4  6C860035          ||[!B0] LDW     .D2    *B14(218h), A10  ; XREF OUT: 0x1182D720:dword_1182D720
  118113E8  29603D32            [!B0] MVK     .S1    7AC0h, A4
  118113EC  EBC08832          ||[!B0] MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11817AC4:unk_11817AC4
  118113F0  6E858035          ||[!B0] LDW     .D2    *B14(214h), B11  ; XREF OUT: 0x1182D71C:dword_1182D71C
  118113F4  E9C00832            [!B0] MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817AC0:unk_11817AC0
  118113F8  E6021435          ||[!B0] LDW     .D2    *B5, B10
  118113FC  295EBD31            [!B0] MVK     .S1    7ABCh, A3
  11811400  64029035          ||[!B0] LDW     .D1    *A4, A11
  11811404  E8C08831            [!B0] MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11817ABC:unk_11817ABC
  11811408  64020C36            [!B0] LDW     .D1    *A3, A12
  1181140C  90C0FF0F                  B       .S1    sub_11811204  ; XREF OUT: 0x11811204:sub_11811204
  11811410  62618601                  ADDKPC  .S2    loc_11811418, B3, 3  ; XREF OUT: 0x11811418:loc_11811418
  11811414  D81F1002                  MV      .L1X   B4, A4
loc_11811418:
  ; XREF IN: 0x11811410(Code_Near_Jump)
  11811418  285E3D02                  MVK     .S1    7ABCh, A4
  1181141C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817ABC:unk_11817ABC
  11811420  130A                      MVK     .S2    8, B4
  11811422  4192                      ADD     .L2X   B4, A4, B4
  11811424  6D860005          ||      LDW     .D2    *B14(218h), A10  ; XREF OUT: 0x1182D720:dword_1182D720
  11811428  58809001          ||      ADD     .L1    4, A4, A3
  1181142C  E7021005                  LDW     .D2    *B4, B10
  11811430  64028C05          ||      LDW     .D1    *A3, A11
  11811434  65021006                  LDW     .D1    *A4, A12
  11811438  6E858005          ||      LDW     .D2    *B14(214h), B11  ; XREF OUT: 0x1182D71C:dword_1182D71C
  1181143C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
loc_11811440:
  ; XREF IN: 0x118113D8(Code_Near_Jump)
  11811440  00400000                  NOP            3
  11811444  F8782900                  CMPGT   .L1X   A11, B10, A0
  11811448  E74A                [!A0] MVK     .L2    0, B5
  1181144A  6F4A              ||[!A0] MVK     .S2    0, B4
  1181144C  E72A                [A0]  MVK     .L2    1, B5
  1181144E  6F2A              ||[A0]  MVK     .S2    1, B4
  11811450  7990A901                  ADD     .L1X   A12, B10, A3
  11811454  2968BD02          ||      MVK     .S1    7AD0h, A5
  11811458  40200002          ||      MVK     .D1    1, A4
  1181145C  500080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11811460  F9682C00                  CMPGT   .L1    A3, A11, A0
  11811464  E8C08802          ||      MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11817AD0:unk_11817AD0
  11811468  340214C2            [A0]  STB     .D1    A4, *A5
  1181146C  FB5A2DD0            [!A0] CMPLT   .L2X   B10, A11, B0
  11811470  6F08              ||[A0]  MVK     .S2    0, B0
  11811472  668A                [B0]  MVK     .L1    0, A4
  11811474  20811000          ||      BNOP    .S1    loc_11811480, 4  ; XREF OUT: 0x11811480:loc_11811480
  11811478  34021422            [B0]  STB     .D1    A4, *A5
  1181147C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
loc_11811480:
  ; XREF IN: 0x11811474(Code_Near_Jump)
  11811480  5A2A1400                  CMPEQ   .L2    1, B5, B0
  11811484  21812820            [B0]  BNOP    .S1    loc_11811520, 4  ; XREF OUT: 0x11811520:loc_11811520
  11811488  5A309432          ||[!B0] ADD     .L2X   1, A5, B5
  1181148C  B6021432            [!B0] STB     .D2    B4, *B5
  11811490  7A7A2900                  CMPEQ   .L2X   B11, A10, B0
  11811494  910B0020            [B0]  B       .S1    loc_118114DC  ; XREF OUT: 0x118114DC:loc_118114DC
  11811498  6E870026          ||[B0]  LDW     .D2    *B14(21Ch), B12  ; XREF OUT: 0x1182D724:dword_1182D724
  1181149C  6E888026            [B0]  LDW     .D2    *B14(220h), B13  ; XREF OUT: 0x1182D728:dword_1182D728
  118114A0  6E6C                      NOP            4
  118114A2  A79E                      MVK     .L2    28, B5
  118114A4  A2C92E02          ||      SHRU    .S2    B11, 16h, B4
  118114A8  7BAF1002                  AND     .L2    B5, B4, B4
  118114AC  2A4CB402          ||      MVK     .S2    6898h, B5
  118114B0  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816898:off_11816898
  118114B4  41A2                      ADD     .L2    B5, B4, B4
  118114B6  4D10                      LDW     .D2    *B4, B4
  118114B8  8695                      MV      .L1X   B11, A4
  118114BA  6E4C                      NOP            3
  118114BC  020020EC          .fphead n, l, W, BU, nobr, nosat, 1100001b
  118114C0  62031000                  B       .S2    B4
  118114C4  62818201                  ADDKPC  .S2    loc_118114C8, B3, 4  ; XREF OUT: 0x118114C8:loc_118114C8
loc_118114C8:
  ; XREF IN: 0x118114C4(Code_Near_Jump)
  118114C8  6E850002                  LDW     .D2    *B14(214h), B4  ; XREF OUT: 0x1182D71C:dword_1182D71C
  118114CC  6E888006                  LDW     .D2    *B14(220h), B13  ; XREF OUT: 0x1182D728:dword_1182D728
  118114D0  6E870006                  LDW     .D2    *B14(21Ch), B12  ; XREF OUT: 0x1182D724:dword_1182D724
  118114D4  00400000                  NOP            3
  118114D8  7E860002                  STW     .D2    B4, *B14(218h)  ; XREF OUT: 0x1182D720:dword_1182D720
loc_118114DC:
  ; XREF IN: 0x11811494(Code_Near_Jump)
  118114DC  7A8A3500                  CMPEQ   .L2    B12, B13, B0
  118114E0  20A16A2F            [B0]  BNOP    .S1    loc_118113B4, 5  ; XREF OUT: 0x118113B4:loc_118113B4
  118114E4  5BA37002                  MVK     .L2    -4, B4
  118114E8  A2C9B202          ||      SHRU    .S2    B12, 16h, B5
  118114EC  7B8F1402                  AND     .L2    B4, B5, B4
  118114F0  2A4CB402          ||      MVK     .S2    6898h, B5
  118114F4  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816898:off_11816898
  118114F8  41A2                      ADD     .L2    B5, B4, B4
  118114FA  4D10                      LDW     .D2    *B4, B4
  118114FC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11811500  0696                      MV      .L1X   B12, A4
  11811502  6E4C                      NOP            3
  11811504  62031000                  B       .S2    B4
  11811508  62818301                  ADDKPC  .S2    loc_1181150C, B3, 4  ; XREF OUT: 0x1181150C:loc_1181150C
loc_1181150C:
  ; XREF IN: 0x11811508(Code_Near_Jump)
  1181150C  21815A0F                  BNOP    .S1    loc_118113B4, 4  ; XREF OUT: 0x118113B4:loc_118113B4
  11811510  6E870002          ||      LDW     .D2    *B14(21Ch), B4  ; XREF OUT: 0x1182D724:dword_1182D724
  11811514  7F880002                  STW     .D2    B4, *B14(220h)  ; XREF OUT: 0x1182D728:dword_1182D728
  11811518  6E0C              ||      NOP
  1181151A  6E0C              ||      NOP
  1181151C  001020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
loc_11811520:
  ; XREF IN: 0x11811484(Code_Near_Jump)
  11811520  931A                      MVK     .S2    24, B5
  11811522  C19E              ||      ADD     .L2X   -4, A5, B4
  11811524  F8782900          ||      CMPGT   .L1X   A11, B10, A0
  11811528  FBB29402                  SUB     .L2X   A5, B5, B5
  1181152C  4D10              ||      LDW     .D2    *B4, B4
  1181152E  DD10                      LDW     .D2    *B5, B5
  11811530  592094D2            [!A0] ADD     .L1    1, A5, A5
  11811534  280000D2          ||[!A0] MVK     .S1    0, A4
  11811538  340214D2            [!A0] STB     .D1    A4, *A5
  1181153C  030020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11811540  AB68BDC3            [A0]  MVK     .S2    7AD1h, B7
  11811544  5AA304C3          ||[A0]  MVK     .L2    1, B6
  11811548  EAC088C3            [A0]  MVKH    .S2    11810000h, B7  ; XREF OUT: 0x11817AD1:unk_11817AD1
  1181154C  B6021CC3            [A0]  STB     .D2    B6, *B7
  11811550  29683D02                  MVK     .S1    7AD0h, A4
  11811554  F9682C00          ||      CMPGT   .L1    A3, A11, A0
  11811558  40208001          ||      MVK     .D1    1, A3
  1181155C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817AD0:unk_11817AD0
  11811560  340290C1            [A0]  STB     .D1    A3, *A4
  11811564  FB5A2DD0            [!A0] CMPLT   .L2X   B10, A11, B0
  11811568  6F08              ||[A0]  MVK     .S2    0, B0
  1181156A  E689                [B0]  MVK     .L1    0, A3
  1181156C  20810A00          ||      BNOP    .S1    loc_11811574, 4  ; XREF OUT: 0x11811574:loc_11811574
  11811570  34029021            [B0]  STB     .D1    A3, *A4
loc_11811574:
  ; XREF IN: 0x1181156C(Code_Near_Jump)
  11811574  DD94                      LDW     .D2    *B5[B4], B5
  11811576  138B                      MVK     .S2    12, B6
  11811578  5830A801          ||      ADD     .L1X   1, B10, A3
  1181157C  200880E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11811580  FA921803                  SUB     .L2X   A4, B6, B6
  11811584  3501                      STW     .D2    A3, *B6
  11811586  4126                      ADD     .L2    1, B4, B4
  11811588  A2911303          ||      ADD     .S2X   -4, A4, B6
  1181158C  FA9A3000                  CMPLT   .L2X   B4, A12, B0
  11811590  F6021822            [B0]  STW     .D2    B4, *B6
  11811594  F8923032            [!B0] SUB     .L1X   B4, A12, A4
  11811598  D81F9831            [!B0] MV      .L1X   B6, A3
  1181159C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118115A0  74020C32            [!B0] STW     .D1    A4, *A3
  118115A4  A2091702                  SHRU    .S2    B5, 18h, B4
  118115A8  C21D1103                  SUBAW   .D2    B4, 8, B6
  118115AC  27B3                      CMPLTU  .L2    1, B6, B0
  118115AE  33A3              ||      MVK     .S2    37, B6
  118115B0  4F40                      MV      .S2    B0, B2
  118115B2  6987              ||      CMPEQ   .L2    B4, B6, B0
  118115B4  100B0030          ||[!B0] B       .S1    loc_118115F8  ; XREF OUT: 0x118115F8:loc_118115F8
  118115B8  5AA30070            [!B2] MVK     .L2    0, B0
  118115BC  400300E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  118115C0  20611820            [B0]  BNOP    .S1    loc_118115F0, 3  ; XREF OUT: 0x118115F0:loc_118115F0
  118115C4  6E2C                      NOP            2
  118115C6  279E                      MVK     .L2    28, B4
  118115C8  A2C91603          ||      SHRU    .S2    B5, 16h, B6
  118115CC  2B4CB40F                  MVK     .S2    6898h, B31
  118115D0  7A8F1803          ||      AND     .L2    B4, B6, B6
  118115D4  EAC0880F                  MVKH    .S2    11810000h, B31  ; XREF OUT: 0x11816898:off_11816898
  118115D8  7AE01B02                  ADD     .L2    B31, B6, B4
  118115DC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118115E0  4D10                      LDW     .D2    *B4, B4
  118115E2  C692                      MV      .L1X   B5, A4
  118115E4  6E4C                      NOP            3
  118115E6  6F02                      BNOP    .S2    B4, 0
  118115E8  62818301                  ADDKPC  .S2    loc_118115EC, B3, 4  ; XREF OUT: 0x118115EC:loc_118115EC
loc_118115EC:
  ; XREF IN: 0x118115E8(Code_Near_Jump)
  118115EC  20A1EA0E                  BNOP    .S1    loc_118113B4, 5  ; XREF OUT: 0x118113B4:loc_118113B4
loc_118115F0:
  ; XREF IN: 0x118115C0(Code_Near_Jump)
  118115F0  7E878002                  STW     .D2    B5, *B14(21Ch)  ; XREF OUT: 0x1182D724:dword_1182D724
  118115F4  20A1EA0E                  BNOP    .S1    loc_118113B4, 5  ; XREF OUT: 0x118113B4:loc_118113B4
loc_118115F8:
  ; XREF IN: 0x118115B4(Code_Near_Jump)
  118115F8  7E858002                  STW     .D2    B5, *B14(214h)  ; XREF OUT: 0x1182D71C:dword_1182D71C
  118115FC  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11811600  20A1DA0E                  BNOP    .S1    loc_118113B4, 5  ; XREF OUT: 0x118113B4:loc_118113B4
