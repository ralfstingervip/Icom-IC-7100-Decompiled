; ============================================================================
; Function: sub_1180C1B4
; Address:  0x1180C1B4 - 0x1180C208 (size=84 bytes, chunks=1)
; ============================================================================

sub_1180C1B4:
  1180C1B4  78019001                  SPTRUNC .L1    A4, A3
  1180C1B8  2A000202                  MVK     .S2    400h, B4
  1180C1BC  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  1180C1C0  6E4C                      NOP            3
  1180C1C2  A99D                      CMPGT   .L2X   B4, A3, B0
  1180C1C4  A8FF8131            [!B0] MVK     .S1    3FFh, A3
  1180C1C8  283CB002                  MVK     .S1    6078h, A5
  1180C1CC  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816078:unk_11816078
  1180C1D0  06A21402                  LDHU    .D1    *A5(0Ah), B4
  1180C1D4  08D60E02                  EXTU    .S1    A3, 22, 22, A4
  1180C1D8  934A                      MVK     .S2    10, B5
  1180C1DA  D1B2                      ADD     .L2X   B5, A5, B5
  1180C1DC  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  1180C1E0  00000000                  NOP
  1180C1E4  CA091002                  CLR     .S2    B4, 0, 9, B4
  1180C1E8  FA9F1002                  OR      .L2X   B4, A4, B4
  1180C1EC  D6021402                  STH     .D2    B4, *B5
  1180C1F0  04229601                  LDHU    .D1    *A5(22h), A3
  1180C1F4  C27E1402                  ADDAD   .D2    B5, 3, B4
  1180C1F8  00400000                  NOP            3
  1180C1FC  C8098C01                  CLR     .S1    A3, 0, 9, A3
  1180C200  F88F8C01                  OR      .L1    A4, A3, A3
  1180C204  3502                      STH     .D2    A3, *B4
  1180C206  EFA1                      BNOP    .S2    B3, 5
