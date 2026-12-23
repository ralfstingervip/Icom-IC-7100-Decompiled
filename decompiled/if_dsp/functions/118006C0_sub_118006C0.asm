; ============================================================================
; Function: sub_118006C0
; Address:  0x118006C0 - 0x1180082C (size=364 bytes, chunks=1)
; ============================================================================

sub_118006C0:
  118006C0  4663                      MV      .L1    A6, A3
  118006C2  47A2              ||      MV      .L2    B4, B5
  118006C4  46A2                      MV      .L1    A4, A5
  118006C6  271B                      CMPLT   .L2    0, B6, B1
  118006C8  20A1B250            [!B1] BNOP    .S1    loc_11800824, 5  ; XREF OUT: 0x11800824:loc_11800824
  118006CC  4A97                      SHL     .S1X   B6, 4, A4
  118006CE  5703              ||      MV      .D2    B6, B0
  118006D0  A36C980F          ||      SHL     .S2    B6, 3, B31
  118006D4  FA721402          ||      SUB     .L2X   A3, B5, B4
  118006D8  F8B20C03                  SUB     .L1X   B5, A3, A6
  118006DC  C10060E1          .fphead n, l, W, BU, nobr, nosat, 0001011b
  118006E0  FA9A9003                  CMPLT   .L2X   B4, A4, B7
  118006E4  FAF81B02                  CMPGT   .L2X   B31, A6, B4
  118006E8  7AEF9000                  AND     .L2    B7, B4, B1
  118006EC  20A15650            [!B1] BNOP    .S1    loc_1180078C, 5  ; XREF OUT: 0x1180078C:loc_1180078C
  118006F0  01EF                      ADD     .L2    -1, B6, B0
  118006F2  D7D1              ||      MV      .D2X   A3, B6
  118006F4  2624              ||      MVK     .L1    1, A0
  118006F6  CE92              ||      MV      .S1X   B5, A4
  118006F8  00400010          ||      DINT
  118006FC  000F00E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
loc_11800700:
  ; XREF IN: 0x11800738(Code_Near_Jump)
  11800700  18C29403                  ADDSP   .L1    A6, A5, A7
  11800704  00000000                  NOP
  11800708  64200CD3            [!A0] LDW     .D1    *-A3(4), A6
  1180070C  00000000                  NOP
  11800710  18C21C03                  ADDSP   .L1    A6, A7, A6
  11800714  6E2C                      NOP            2
  11800716  4793                      MV      .L2X   A6, B4
  11800718  24378C03          ||      LDNDW   .D1    *A3++(8), A7:A6
  1180071C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11800720  F75618D2            [!A0] STW     .D2    B4, *B6++(8)
  11800724  74600CD3          ||[!A0] STW     .D1    A6, *-A3(0Ch)
  11800728  1BB21802                  ADDSP   .L2X   B5, A6, B4
  1180072C  24579004          ||      LDNDW   .D1    *A4++(10h), A9:A8
  11800730  26219002                  LDNDW   .D1    *-A4(8), B5:B4
  11800734  00000000                  NOP
  11800738  22107F20            [B0]  BDEC    .S2    loc_11800700, B0  ; XREF OUT: 0x11800700:loc_11800700
  1180073C  00000000                  NOP
  11800740  191292D2            [!A0] ADDSP   .L1X   A16, B4, A5
  11800744  00CE2003          ||      MPYSP   .M1    A6, A8, A6
  11800748  039E9802                  MPYSP   .M2X   B4, A6, B5
  1180074C  00EE2403          ||      MPYSP   .M1    A7, A9, A6
  11800750  00FE1408                  MPYSP   .M1X   A7, B5, A16
  11800754  A0E103C0            [A0]  ADD     .S1    -1, A0, A0
  11800758  18C29403                  ADDSP   .L1    A6, A5, A7
  1180075C  00000000                  NOP
  11800760  64200C02                  LDW     .D1    *-A3(4), A4
  11800764  00000000                  NOP
  11800768  18C21C02                  ADDSP   .L1    A6, A7, A4
  1180076C  6E2C                      NOP            2
  1180076E  4792                      MV      .L2X   A4, B4
  11800770  00600010          ||      RINT
  11800774  21816200                  BNOP    .S1    loc_11800824, 4  ; XREF OUT: 0x11800824:loc_11800824
  11800778  1BB21002          ||      ADDSP   .L2X   B5, A4, B4
  1180077C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11800780  75200C02          ||      STW     .D1    A4, *-A3(4)
  11800784  F6561802          ||      STW     .D2    B4, *B6++(8)
  11800788  18129202                  ADDSP   .L1X   A16, B4, A5
loc_1180078C:
  ; XREF IN: 0x118006EC(Code_Near_Jump)
  1180078C  C791                      MV      .L2X   A3, B4
  1180078E  C672              ||      MV      .L1X   B5, A3
  11800790  7778              ||      SUB     .D2    B0, 1, B0
  11800792  1220              ||      MVK     .S1    1, A0
  11800794  01400010          ||      DINT
  11800798  F0081403          ||      MV      .D1    A5, A6
  1180079C  C00300E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
loc_118007A0:
  ; XREF IN: 0x118007D0(Code_Near_Jump)
  118007A0  18829803                  ADDSP   .L1    A4, A6, A7
  118007A4  6E4C                      NOP            3
  118007A6  C7B2                      MV      .L2X   A5, B5
  118007A8  010E1102          ||      MPYSP   .M1    A8, A4, A4
  118007AC  18F29402          ||      ADDSP   .L1X   A7, B5, A5
  118007B0  03BEA402                  MPYSP   .M2X   B5, A9, B5
  118007B4  26578C03          ||      LDNDW   .D1    *A3++(10h), B7:B6
  118007B8  A4379004                  LDNDW   .D2    *B4++(8), A9:A8
  118007BC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118007C0  E6201003                  LDW     .D2    *-B4(4), B6
  118007C4  F56090D2            [!A0] STW     .D2    A5, *-B4(0Ch)
  118007C8  18821402          ||      ADDSP   .L1    A4, A5, A4
  118007CC  00000000                  NOP
  118007D0  22107F20            [B0]  BDEC    .S2    loc_118007A0, B0  ; XREF OUT: 0x118007A0:loc_118007A0
  118007D4  03FEA402                  MPYSP   .M2X   B7, A9, B5
  118007D8  001E1902          ||      MPYSP   .M1X   A8, B6, A4
  118007DC  199214D3            [!A0] ADDSP   .L1X   A4, B5, A6
  118007E0  F6401003          ||      STW     .D2    B6, *-B4(8)
  118007E4  00200000                  NOP            2
  118007E8  A1E103C0            [A0]  ADD     .S1    -1, A0, A0
  118007EC  24218C02          ||      LDNDW   .D1    *-A3(8), A5:A4
  118007F0  18829803                  ADDSP   .L1    A4, A6, A7
  118007F4  00600010                  RINT
  118007F8  00200000                  NOP            2
  118007FC  19F29401                  ADDSP   .L1X   A7, B5, A3
  11800800  000E1102          ||      MPYSP   .M1    A8, A4, A4
  11800804  DA1F9402                  MV      .L2X   A5, B5
  11800808  02BEA402                  MPYSP   .M2X   B5, A9, B5
  1180080C  00000000                  NOP
  11800810  F5209001                  STW     .D2    A3, *-B4(4)
  11800814  18828C01          ||      ADDSP   .L1    A4, A3, A3
  11800818  00400000                  NOP            3
  1180081C  18729401                  ADDSP   .L1X   A3, B5, A3
  11800820  6E4C                      NOP            3
  11800822  C6A1                      MV      .L1    A3, A5
loc_11800824:
  ; XREF IN: 0x118006C8(Code_Near_Jump), 0x11800774(Code_Near_Jump)
  11800824  6E4C                      NOP            3
  11800826  C682                      MV      .L1    A5, A4
  11800828  62A38C00                  BNOP    .S2    B3, 5
