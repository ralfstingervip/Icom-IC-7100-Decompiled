; ============================================================================
; Function: sub_11815720
; Address:  0x11815720 - 0x11815800 (size=224 bytes, chunks=1)
; Callers (6):
;   <- 0x11811F6C (dsp_init) [Code_Near_Call]
;   <- 0x11812F80 (sub_11812F24) [Code_Near_Call]
;   <- 0x11812F94 (sub_11812F24) [Code_Near_Call]
;   <- 0x11812FB0 (sub_11812F24) [Code_Near_Call]
;   <- 0x11812FCC (sub_11812F24) [Code_Near_Call]
;   <- 0x11815F60 (sub_11815F60) [Code_Near_Jump]
; ============================================================================

sub_11815720:
  ; XREF IN: 0x11811F6C(Code_Near_Call), 0x11812F80(Code_Near_Call), 0x11812F94(Code_Near_Call), 0x11812FB0(Code_Near_Call), 0x11812FCC(Code_Near_Call), 0x11815F60(Code_Near_Jump)
  11815720  460A                      MV      .L1    A4, A16
  11815722  4E3A              ||      MV      .S1X   B4, A17
  11815724  5623              ||      MV      .D1    A6, A1
  11815726  5626                      MV      .D1    A4, A9
  11815728  F12FC602          ||      PACK2   .S1    A17, A17, A5
  1181572C  D800C001          ||      NEG     .L1    A16, A3
  11815730  A1E78C01                  AND     .S1    7, A3, A3
  11815734  18AD1404          ||      PACKL4  .L1    A5, A5, A8
  11815738  E8CD                      CMPGTU  .L1    A6, A3, A0
  1181573A  0EE4              ||      MV      .S1    A8, A7
  1181573C  0B1060E8          .fphead n, l, W, BU, nobr, nosat, 1000011b
  11815740  C791                      MV      .L2X   A3, B4
  11815742  EE4A              ||[!A0] MVK     .S1    0, A5
  11815744  594F8CC2          ||[A0]  AND     .L1    2, A3, A5
  11815748  C06898C0          ||[A0]  SUB     .D1    A6, A3, A1
  1181574C  5B2F1000                  AND     .L2    1, B4, B0
  11815750  598F0CC1          ||[A0]  AND     .L1    4, A3, A2
  11815754  7649              ||[!A0] MVK     .D1    0, A2
  11815756  0F94              ||      MV      .S2X   A8, B4
  11815758  A0890409          ||      SHRU    .S1    A1, 4, A18
  1181575C  030C20E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  11815760  6748                [!A0] MVK     .L2    0, B0
  11815762  C602              ||      MV      .L1    A5, A0
  11815764  CFF0              ||      MV      .S2X   A1, B7
  11815766  0EA4              ||      MV      .S1    A8, A5
  11815768  F0082003          ||      MV      .D1    A8, A6
  1181576C  59209024            [B0]  ADD     .L1    1, A4, A9
  11815770  3502C028          ||[B0]  STB     .D1    A17, *A16
  11815774  A18C4802          ||      SHL     .S1    A18, 4, A4
  11815778  5AA38093          ||[!A1] MVK     .L2    0, B7
  1181577C  0F0060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11815780  553624C4            [A0]  STH     .D1    A8, *A9++(2)
  11815784  D8EB0500          ||      CMPLTU  .L1    0Fh, A1, A0
  11815788  21410DD0            [!A0] BNOP    .S1    loc_118157B4, 2  ; XREF OUT: 0x118157B4:loc_118157B4
  1181578C  A313C8C6          ||[A0]  MVC     .S2    A18, ILC
  11815790  743624A4          ||[A2]  STW     .D1    A8, *A9++(4)
  11815794  DA1F9CC2            [A0]  MV      .L2X   A7, B5
  11815798  5800A501                  ADD     .L1    8, A9, A3
  1181579C  DA1F24C3            [A0]  MV      .L2X   A9, B6
  118157A0  660C                      SPLOOP         1
  118157A2  71FA              ||      SUB     .L2X   B7, A4, B7
  118157A4  4692              ||      MV      .L1X   B4, A4
  118157A6  453D                      STDW    .D2    B5:B4, *B6++(10h)
  118157A8  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  118157AC  671C                      SPKERNEL        1,0
  118157AE  C6F2                      MV      .L1X   B5, A7
  118157B0  4637                      MV      .L1X   B6, A9
  118157B2  46D2                      MV      .L1X   B4, A6
loc_118157B4:
  ; XREF IN: 0x11815788(Code_Near_Jump)
  118157B4  63030C00                  B       .S2    B3
  118157B8  5A0F1D00          ||      AND     .L2    8, B7, B0
  118157BC  0B0064E3          .fphead n, l, DW/NDW, W, nobr, nosat, 0011011b
  118157C0  5B8F1C00                  AND     .L2    4, B7, B0
  118157C4  5900A524          ||[B0]  ADD     .L1    8, A9, A9
  118157C8  7403A423          ||[B0]  STNDW   .D1    A7:A6, *A9
  118157CC  5B4F1C00                  AND     .L2    2, B7, B0
  118157D0  5980A424          ||[B0]  ADD     .L1    4, A9, A9
  118157D4  54032424          ||[B0]  STNW    .D1    A8, *A9
  118157D8  34022424            [B0]  STB     .D1    A8, *A9
  118157DC  5B2F1C00                  AND     .L2    1, B7, B0
  118157E0  5940A424          ||[B0]  ADD     .L1    2, A9, A9
  118157E4  34222424          ||[B0]  STB     .D1    A8, *A9(1)
  118157E8  3502A428            [B0]  STB     .D1    A17, *A9
  118157EC  D80F4002          ||      MV      .L1    A16, A4
  118157F0  00000000                  NOP
  118157F4  00000000                  NOP
  118157F8  00000000                  NOP
  118157FC  00000000                  NOP
