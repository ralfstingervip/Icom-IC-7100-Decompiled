; ============================================================================
; Function: sub_11806148
; Address:  0x11806148 - 0x11806234 (size=236 bytes, chunks=1)
; Callees (1):
;   -> 0x11806070 (sub_11806070) [Code_Near_Call]
; ============================================================================

sub_11806148:
  ; XREF IN: 0x118169B8(Data_Offset), 0x1182B768(Data_Offset)
  11806148  F654BC01                  STW     .D2    B3, *B15--(8)
  1180614C  281AB001                  MVK     .S1    6034h, A3
  11806150  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816034:unk_11816034
  11806154  64028C02                  LDW     .D1    *A3, A5
  11806158  2A663602                  MVK     .S2    6CCCh, B4
  1180615C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11806160  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CCC:unk_11816CCC
  11806164  6E2C                      NOP            2
  11806166  5500                      STW     .D2    A5, *B4
  11806168  74020C02                  STW     .D1    A4, *A3
  1180616C  09521100                  EXTU    .S1    A4, 10, 18, A0
  11806170  6E658102          ||      LDW     .D2    *B14(594h), B5  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  11806174  2AA9                [A0]  BNOP    .S1    loc_118061A8, 5  ; XREF OUT: 0x118061A8:loc_118061A8
  11806176  2706                      MVK     .L2    0, B4
  11806178  C510                      STW     .D2    B4, *B5
  1180617A  4692                      MV      .L1X   B4, A4
  1180617C  008040EC          .fphead n, l, W, BU, br, nosat, 1100010b
  11806180  D4421402                  STH     .D2    A4, *B5(4)
  11806184  C55A                      STW     .D2    B4, *B5(28h)
  11806186  C552                      STW     .D2    B4, *B5(8)
  11806188  C572                      STW     .D2    B4, *B5(0Ch)
  1180618A  C592                      STW     .D2    B4, *B5(10h)
  1180618C  C5B2                      STW     .D2    B4, *B5(14h)
  1180618E  46A2                      MV      .L1    A4, A5
  11806190  F4639402                  STNDW   .D2    A5:A4, *B5(18h)
  11806194  3302                      MVK     .S2    32, B4
  11806196  D584                      STNDW   .D2    A5:A4, *B5[B4]
  11806198  4792                      MV      .L2X   A4, B4
  1180619A  338B              ||      MVK     .S2    44, B6
  1180619C  0010C4ED          .fphead n, l, DW/NDW, W, nobr, nosat, 1101110b
  118061A0  C5D6                      STB     .D2    B4, *B5[B6]
  118061A2  C5D2                      STB     .D2    B4, *B5(6)
  118061A4  64020C02                  LDW     .D1    *A3, A4
loc_118061A8:
  ; XREF IN: 0x11806174(Code_Near_Jump)
  118061A8  86421400                  LDHU    .D2    *B5(4), B0
  118061AC  00600000                  NOP            4
  118061B0  20A14620            [B0]  BNOP    .S1    loc_1180622C, 5  ; XREF OUT: 0x1180622C:loc_1180622C
  118061B4  1EB10102                  LDBU    .D2    *B14(1B1h), B4  ; XREF OUT: 0x1182D6B9:byte_1182D6B9
  118061B8  08189301                  EXTU    .S1    A4, 24, 24, A3
  118061BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118061C0  08529102                  EXTU    .S1    A4, 10, 18, A5
  118061C4  6E2C                      NOP            2
  118061C6  6876                      CMPEQ   .L1X   A3, B4, A0
  118061C8  3DB181D1            [!A0] STB     .D2    A3, *B14(1B1h)  ; XREF OUT: 0x1182D6B9:byte_1182D6B9
  118061CC  08188FD1          ||[!A0] EXTU    .S1    A3, 24, 24, A3
  118061D0  38098CD1            [!A0] INTSPU  .L1    A3, A3
  118061D4  AA4040D2            [!A0] MVK     .S2    0FFFF8081h, B4
  118061D8  6AC01DD2            [!A0] MVKH    .S2    3B800000h, B4
  118061DC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118061E0  2A3E31D3            [!A0] MVK     .S2    627Ch, B6
  118061E4  EAC008D3            [!A0] MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181627C:unk_1181627C
  118061E8  029E0CD2            [!A0] MPYSP   .M2X   B4, A3, B4
  118061EC  00400000                  NOP            3
  118061F0  F60218D2            [!A0] STW     .D2    B4, *B6
  118061F4  DA1F1402                  MV      .L2X   A5, B4
  118061F8  A0C99201                  SHRU    .S1    A4, 16h, A3
  118061FC  594F0C02                  AND     .L1    2, A3, A4
  11806200  A0278C01          ||      AND     .S1    1, A3, A3
  11806204  E081                      ADD     .L1    A4, A3, A6
  11806206  6E0C                      NOP
  11806208  5A5A1800                  CMPEQ   .L2X   2, A6, B0
  1180620C  58A30C23            [B0]  MVK     .L1    3, A6
  11806210  10CEFF0F                  B       .S1    sub_11806070  ; XREF OUT: 0x11806070:sub_11806070
  11806214  D81F1402                  MV      .L1X   B5, A4
  11806218  62618801                  ADDKPC  .S2    loc_11806220, B3, 3  ; XREF OUT: 0x11806220:loc_11806220
  1180621C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
loc_11806220:
  ; XREF IN: 0x11806218(Code_Near_Jump)
  11806220  6E650102                  LDW     .D2    *B14(594h), B4  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  11806224  338B                      MVK     .S2    44, B6
  11806226  A706                      MVK     .L2    0, B5
  11806228  6E2C                      NOP            2
  1180622A  55D6                      STB     .D2    B5, *B4[B6]
loc_1180622C:
  ; XREF IN: 0x118061B0(Code_Near_Jump)
  1180622C  F771                      LDW     .D2    *++B15(8), B3
  1180622E  6E6C                      NOP            4
  11806230  62A38C00                  BNOP    .S2    B3, 5
