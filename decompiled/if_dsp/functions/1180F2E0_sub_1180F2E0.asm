; ============================================================================
; Function: sub_1180F2E0
; Address:  0x1180F2E0 - 0x1180F498 (size=440 bytes, chunks=1)
; ============================================================================

sub_1180F2E0:
  1180F2E0  D80F9001                  MV      .L1    A4, A3
  1180F2E4  06420C00                  LDHU    .D1    *A3(4), B0
  1180F2E8  6E6C                      NOP            4
  1180F2EA  67CA                [!B0] MVK     .L2    0, B4
  1180F2EC  56420C32            [!B0] STH     .D1    B4, *A3(4)
  1180F2F0  2B2C4532            [!B0] MVK     .S2    0FFFF8A58h, B4
  1180F2F4  58A38032          ||[!B0] MVK     .L1    0, A5
  1180F2F8  EAC00832            [!B0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818A58:unk_11818A58
  1180F2FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180F300  F4029032            [!B0] STW     .D2    A5, *B4
  1180F304  282E4533            [!B0] MVK     .S1    0FFFF8A5Ch, A6
  1180F308  E8C00833            [!B0] MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818A5C:unk_11818A5C
  1180F30C  74029832            [!B0] STW     .D1    A5, *A6
  1180F310  21A1CB30            [!B0] BNOP    .S1    loc_1180F496, 5  ; XREF OUT: 0x1180F496:loc_1180F496
  1180F314  58A30032          ||[!B0] MVK     .L1    0, A4
  1180F318  64428D02                  LDW     .D1    *A3(28h), A5
  1180F31C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180F320  D8081400                  CMPGT   .L1    0, A5, A0
  1180F324  582014C3            [A0]  ADD     .L1    1, A5, A6
  1180F328  74420DC3            [A0]  STW     .D1    A6, *A3(28h)
  1180F32C  EAEE                [A0]  BNOP    .S1    loc_1180F496, 5  ; XREF OUT: 0x1180F496:loc_1180F496
  1180F32E  660A              ||[A0]  MVK     .L1    0, A4
  1180F330  64020C02                  LDW     .D1    *A3, A4
  1180F334  580F9702                  AND     .L1    -8, A5, A5
  1180F338  6E4C                      NOP            3
  1180F33A  50A2                      ADD     .L1    A5, A4, A5
  1180F33C  408000E9          .fphead n, l, W, BU, br, nosat, 1001000b
  1180F340  64420C02                  LDW     .D1    *A3(8), A4
  1180F344  66A20C02                  LDW     .D1    *A3(14h), B4
  1180F348  00400000                  NOP            3
  1180F34C  78AA1003                  CMPEQ   .L1    A5, A4, A6
  1180F350  79BA9003                  CMPEQ   .L1X   A5, B4, A7
  1180F354  6EFB              ||      XOR     .S1    A6, 1, A6
  1180F356  88C7                      AND     .L1    A6, A7, A0
  1180F358  281000C3            [A0]  MVK     .S1    20h, A6
  1180F35C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180F360  24CB0CC3            [A0]  LDNDW   .D1    *A3[A6], A7:A6
  1180F364  00600000                  NOP            4
  1180F368  74638CC3            [A0]  STNDW   .D1    A7:A6, *A3(18h)
  1180F36C  64A20CC3            [A0]  LDW     .D1    *A3(14h), A6
  1180F370  06420CC0            [A0]  LDHU    .D1    *A3(4), B0
  1180F374  00400000                  NOP            3
  1180F378  74420CC3            [A0]  STW     .D1    A6, *A3(8)
  1180F37C  64420CC2            [A0]  LDW     .D1    *A3(8), A4
  1180F380  6E6C                      NOP            4
  1180F382  E886                      CMPEQ   .L1    A4, A5, A0
  1180F384  75828CD2            [!A0] STW     .D1    A5, *A3(10h)
  1180F388  5AA300D2          ||[!A0] MVK     .L2    0, B4
  1180F38C  64428DC2            [A0]  LDW     .D1    *A3(28h), A5
  1180F390  00600000                  NOP            4
  1180F394  58EF94C2            [A0]  AND     .L1    7, A5, A5
  1180F398  786094C2            [A0]  ADD     .L1    A3, A5, A5
  1180F39C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180F3A0  160217C2            [A0]  LDBU    .D1    *A5(18h), B4
  1180F3A4  DBCB81C0            [A0]  CMPLTU  .L2    0Eh, B0, B1
  1180F3A8  EF48              ||[!A0] MVK     .S2    0, B1
  1180F3AA  8A82                      BNOP    .S1    loc_1180F3B4, 4  ; XREF OUT: 0x1180F3B4:loc_1180F3B4
  1180F3AC  58001142          ||[B1]  ADD     .L1    8, A4, A4
  1180F3B0  74820C42            [B1]  STW     .D1    A4, *A3(10h)
loc_1180F3B4:
  ; XREF IN: 0x1180F3AA(Code_Near_Jump)
  1180F3B4  5A2F0000                  AND     .L2    1, B0, B0
  1180F3B8  5AEF1132            [!B0] AND     .L2    15, B4, B4
  1180F3BC  208080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  1180F3C0  0A181332            [!B0] EXTU    .S2    B4, 24, 24, B4
  1180F3C4  0A981222            [B0]  EXTU    .S2    B4, 20, 24, B4
  1180F3C8  64420D22            [B0]  LDW     .D1    *A3(28h), A4
  1180F3CC  58201022            [B0]  ADD     .L1    1, A4, A4
  1180F3D0  74420D22            [B0]  STW     .D1    A4, *A3(28h)
  1180F3D4  04420C02                  LDHU    .D1    *A3(4), A4
  1180F3D8  58E01302                  SUB     .L1    A4, 1, A4
  1180F3DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180F3E0  54420C02                  STH     .D1    A4, *A3(4)
  1180F3E4  5AEF9102                  AND     .L2    15, B4, B5
  1180F3E8  0A189702                  EXTU    .S2    B5, 24, 24, B5
  1180F3EC  282E4503                  MVK     .S1    0FFFF8A5Ch, A6
  1180F3F0  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818A5C:unk_11818A5C
  1180F3F4  64021802                  LDW     .D1    *A6, A4
  1180F3F8  280C8B01                  MVK     .S1    1618h, A3
  1180F3FC  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11821618:flt_11821618
  1180F400  5AA38403                  MVK     .L2    1, B7
  1180F404  5AEF1003                  AND     .L2    7, B4, B6
  1180F408  048A8C01                  LDHU    .D1    *A3[A4], A3
  1180F40C  42DA1C03                  ADDAH   .D2    B7, B6, B6
  1180F410  00400000                  NOP            3
  1180F414  807E9801                  MPYUS   .M1X   A3, B6, A3
  1180F418  6E0C                      NOP
  1180F41A  B025                      ADD     .L1    1, A3, A3
  1180F41C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F420  A0698C01                  SHRU    .S1    A3, 3, A3
  1180F424  581F1100                  AND     .L1X   8, B4, A0
  1180F428  58809BD2            [!A0] SUB     .L1    A6, 4, A5
  1180F42C  640294D2            [!A0] LDW     .D1    *A5, A5
  1180F430  786094D1            [!A0] ADD     .L1    A3, A5, A3
  1180F434  5A901BC2            [A0]  SUB     .L2X   B6, 4, B4
  1180F438  E60210C2            [A0]  LDW     .D2    *B4, B4
  1180F43C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180F440  F8928CC1            [A0]  SUB     .L1X   B4, A3, A3
  1180F444  2A004002                  MVK     .S2    0FFFF8000h, B4
  1180F448  6E0C                      NOP
  1180F44A  087E                      CMPLT   .L1X   A3, B4, A0
  1180F44C  2800C0C1            [A0]  MVK     .S1    0FFFF8000h, A3
  1180F450  2706                      MVK     .L2    0, B4
  1180F452  23EA                      SET     .S2    B4, 15, 15, B4
  1180F454  FA980C00                  CMPGT   .L2X   B4, A3, B0
  1180F458  A8FFBF31            [!B0] MVK     .S1    7FFFh, A3
  1180F45C  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  1180F460  508F                      ADD     .L1    -4, A6, A5
  1180F462  B400                      STW     .D1    A3, *A5
  1180F464  2A641702                  MVK     .S2    2EC8h, B4
  1180F468  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822EC8:flt_11822EC8
  1180F46C  CD96                      LDB     .D2    *B5[B4], B4
  1180F46E  6E6C                      NOP            4
  1180F470  4092                      ADD     .L1X   A4, B4, A4
  1180F472  6E0C                      NOP
  1180F474  DA181000                  CMPGT   .L2X   0, A4, B0
  1180F478  668A                [B0]  MVK     .L1    0, A4
  1180F47A  6688                [B0]  MVK     .L1    0, A0
  1180F47C  002021EB          .fphead n, l, W, HU, nobr, nosat, 1011001b
  1180F480  282C8032          ||[!B0] MVK     .S1    58h, A5
  1180F484  F8881430            [!B0] CMPGT   .L1    A4, A5, A0
  1180F488  23A10800                  BNOP    .S2    loc_1180F490, 5  ; XREF OUT: 0x1180F490:loc_1180F490
  1180F48C  282C00C2          ||[A0]  MVK     .S1    58h, A4
loc_1180F490:
  ; XREF IN: 0x1180F488(Code_Near_Jump)
  1180F490  46A3                      MV      .L1    A6, A5
  1180F492  C400                      STW     .D1    A4, *A5
  1180F494  E281                      EXT     .S1    A3, 16, 16, A3
loc_1180F496:
  ; XREF IN: 0x1180F310(Code_Near_Jump), 0x1180F32C(Code_Near_Jump)
  1180F496  EFA1                      BNOP    .S2    B3, 5
