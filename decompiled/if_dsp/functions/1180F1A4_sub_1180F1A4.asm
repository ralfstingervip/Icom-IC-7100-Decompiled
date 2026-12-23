; ============================================================================
; Function: sub_1180F1A4
; Address:  0x1180F1A4 - 0x1180F230 (size=140 bytes, chunks=1)
; ============================================================================

sub_1180F1A4:
  1180F1A4  D80F9001                  MV      .L1    A4, A3
  1180F1A8  64428D02                  LDW     .D1    *A3(28h), A5
  1180F1AC  64020C02                  LDW     .D1    *A3, A4
  1180F1B0  00400000                  NOP            3
  1180F1B4  580F9702                  AND     .L1    -8, A5, A5
  1180F1B8  78A09003                  ADD     .L1    A5, A4, A7
  1180F1BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180F1C0  64420C03                  LDW     .D1    *A3(8), A6
  1180F1C4  66A20C02                  LDW     .D1    *A3(14h), B4
  1180F1C8  00400000                  NOP            3
  1180F1CC  78EA1802                  CMPEQ   .L1    A7, A6, A4
  1180F1D0  A1229002                  XOR     .S1    1, A4, A5
  1180F1D4  78FA1002          ||      CMPEQ   .L1X   A7, B4, A4
  1180F1D8  78AF1000                  AND     .L1    A5, A4, A0
  1180F1DC  281000C2            [A0]  MVK     .S1    20h, A4
  1180F1E0  248B0CC2            [A0]  LDNDW   .D1    *A3[A4], A5:A4
  1180F1E4  74638CC2            [A0]  STNDW   .D1    A5:A4, *A3(18h)
  1180F1E8  64A20CC2            [A0]  LDW     .D1    *A3(14h), A4
  1180F1EC  74420CC2            [A0]  STW     .D1    A4, *A3(8)
  1180F1F0  64420CC3            [A0]  LDW     .D1    *A3(8), A6
  1180F1F4  E8C7                      CMPEQ   .L1    A6, A7, A0
  1180F1F6  664A                [!A0] MVK     .L1    0, A4
  1180F1F8  74828CD3          ||[!A0] STW     .D1    A7, *A3(10h)
  1180F1FC  000810E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  1180F200  64420DC2            [A0]  LDW     .D1    *A3(28h), A4
  1180F204  00600000                  NOP            4
  1180F208  58EF10C2            [A0]  AND     .L1    7, A4, A4
  1180F20C  786010C2            [A0]  ADD     .L1    A3, A4, A4
  1180F210  140213C2            [A0]  LDBU    .D1    *A4(18h), A4
  1180F214  04428CC2            [A0]  LDHU    .D1    *A3(4), A5
  1180F218  6E6C                      NOP            4
  1180F21A  6E48                [!A0] MVK     .S1    0, A0
  1180F21C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F220  D8CB15C0          ||[A0]  CMPLTU  .L1    0Eh, A5, A0
  1180F224  580099C2            [A0]  ADD     .L1    8, A6, A5
  1180F228  74828CC2            [A0]  STW     .D1    A5, *A3(10h)
  1180F22C  CAA1                      BNOP    .S1    loc_1180F22E, 5  ; XREF OUT: 0x1180F22E:loc_1180F22E
loc_1180F22E:
  ; XREF IN: 0x1180F22C(Code_Near_Jump)
  1180F22E  EFA1                      BNOP    .S2    B3, 5
