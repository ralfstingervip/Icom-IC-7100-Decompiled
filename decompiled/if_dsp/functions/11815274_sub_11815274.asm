; ============================================================================
; Function: sub_11815274
; Address:  0x11815274 - 0x11815380 (size=268 bytes, chunks=1)
; Callers (6):
;   <- 0x118011B8 (sub_11801098) [Code_Near_Call]
;   <- 0x11801AC0 (sub_118016EC) [Code_Near_Call]
;   <- 0x1180A6A4 (sub_11809720) [Code_Near_Call]
;   <- 0x1180A708 (sub_11809720) [Code_Near_Call]
;   <- 0x1180ACC4 (sub_11809720) [Code_Near_Call]
;   <- 0x1180AD5C (sub_11809720) [Code_Near_Call]
; ============================================================================

sub_11815274:
  ; XREF IN: 0x118011B8(Code_Near_Call), 0x11801AC0(Code_Near_Call), 0x1180A6A4(Code_Near_Call), 0x1180A708(Code_Near_Call), 0x1180ACC4(Code_Near_Call), 0x1180AD5C(Code_Near_Call)
  11815274  A8C1FC02                  MVK     .S1    0FFFFF983h, A5
  11815278  68519F02                  MVKH    .S1    3EA20000h, A5
  1181527C  5A101002                  MV      .L2X   A4, B4
  11815280  0A211002                  EXTU    .S2    B4, 1, 1, B4
  11815284  029E9402                  MPYSP   .M2X   B4, A5, B5
  11815288  00400000                  NOP            3
  1181528C  5A019402                  SPINT   .L2    B5, B5
  11815290  28008002                  MVK     .S1    0, A5
  11815294  E824A002                  MVKH    .S1    40490000h, A5
  11815298  00000000                  NOP
  1181529C  5A099400                  INTSP   .L2    B5, B1
  118152A0  00400000                  NOP            3
  118152A4  00BE8401                  MPYSP   .M1X   A5, B1, A3
  118152A8  2811D502                  MVK     .S1    0FFFFAA22h, A5
  118152AC  E83E9D02                  MVKH    .S1    3A7D0000h, A5
  118152B0  00000000                  NOP
  118152B4  3B920C02                  SUBSP   .L2X   B4, A3, B4
  118152B8  00BE8403          ||      MPYSP   .M1X   A5, B1, A7
  118152BC  00400000                  NOP            3
  118152C0  B8929C01                  SUBSP   .L1X   B4, A7, A3
  118152C4  00400000                  NOP            3
  118152C8  006E8C03                  MPYSP   .M1    A3, A3, A7
  118152CC  A92DCE02                  MVK     .S1    0FFFF9C5Bh, A5
  118152D0  2A115903          ||      MVK     .S2    0FFFFB222h, B6
  118152D4  69179B02                  MVKH    .S1    362E0000h, A5
  118152D8  EAA75C03          ||      MVKH    .S2    0B94F0000h, B6
  118152DC  00000000                  NOP
  118152E0  00EE1C04                  MPYSP   .M1    A7, A7, A8
  118152E4  00400000                  NOP            3
  118152E8  010E1500                  MPYSP   .M1    A8, A5, A0
  118152EC  02DE2001          ||      MPYSP   .M2X   B6, A8, B2
  118152F0  299FC302                  MVK     .S1    0FFFF873Eh, A5
  118152F4  2A525503          ||      MVK     .S2    0FFFFAAA4h, B6
  118152F8  69049E02                  MVKH    .S1    3C080000h, A5
  118152FC  6A155F03          ||      MVKH    .S2    0BE2A0000h, B6
  11815300  00000000                  NOP
  11815304  19A20000                  ADDSP   .L1    A5, A0, A0
  11815308  1AC20801          ||      ADDSP   .L2    B6, B2, B2
  1181530C  00400000                  NOP            3
  11815310  010E0100                  MPYSP   .M1    A8, A0, A0
  11815314  025E1C01          ||      MPYSP   .M2X   B2, A7, B2
  11815318  00400000                  NOP            3
  1181531C  18120800                  ADDSP   .L1X   A0, B2, A0
  11815320  00200000                  NOP            2
  11815324  A8490001                  MVK     .S1    93h, A2
  11815328  016E0000                  MPYSP   .M1    A3, A0, A0
  1181532C  5B101002          ||      MV      .L2X   A4, B4
  11815330  08389000          ||      EXTU    .S1    A4, 1, 24, A1
  11815334  0B1F1000                  EXTU    .S2    B4, 0, 31, B0
  11815338  A1379400          ||      AND     .S1X   1, B5, A1
  1181533C  F8280801          ||      CMPGT   .L1    A1, A2, A2
  11815340  09388C00                  EXTU    .S1    A3, 1, 24, A1
  11815344  DB2D0080          ||[A1]  XOR     .L2    1, B0, B0
  11815348  AA398000          ||      MVK     .S2    73h, B1
  1181534C  FA388400                  CMPGT   .L2X   B1, A1, B1
  11815350  19620052            [!B1] ADDSP   .L1    A3, A0, A4
  11815354  A1010C42          ||[B1]  MV      .S1    A3, A4
  11815358  62030C00          ||      B       .S2    B3
  1181535C  0AE00300                  EXTU    .S2    B0, 31, 0, B0
  11815360  00200000                  NOP            2
  11815364  F89D0022            [B0]  XOR     .L1X   A4, B0, A4
  11815368  C00800A2            [A2]  ZERO    .D1    A4
  1181536C  00000000                  NOP
  11815370  00000000                  NOP
  11815374  00000000                  NOP
  11815378  00000000                  NOP
  1181537C  00000000                  NOP
