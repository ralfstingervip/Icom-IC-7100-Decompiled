; ============================================================================
; Function: sub_118000C4
; Address:  0x118000C4 - 0x1180020C (size=328 bytes, chunks=1)
; ============================================================================

sub_118000C4:
  118000C4  58A38001                  MVK     .L1    0, A3
  118000C8  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  118000CC  DA1F8CC2            [A0]  MV      .L2X   A3, B5
  118000D0  8AFF97C2            [A0]  SET     .S2    B5, 31, 31, B5
  118000D4  00000000                  NOP
  118000D8  F89D14C2            [A0]  XOR     .L1X   A4, B5, A4
  118000DC  2ACDCC02                  MVK     .S2    0FFFF999Ah, B5
  118000E0  EA4C9F02                  MVKH    .S2    3E990000h, B5
  118000E4  02AE1002                  MPYSP   .M2    B5, B4, B4
  118000E8  C7D1                      MV      .L2X   A3, B6
  118000EA  6E2C                      NOP            2
  118000EC  DA0F9002                  MV      .L2    B4, B5
  118000F0  A2AE1800                  CMPLTSP .S2    B5, B6, B0
  118000F4  88FF8F21            [B0]  SET     .S1    A3, 31, 31, A3
  118000F8  00000000                  NOP
  118000FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11800100  FABD0C22            [B0]  XOR     .L2X   B5, A3, B4
  11800104  6E420100                  LDW     .D2    *B14(508h), B0  ; XREF OUT: 0x1182DA10:dword_1182DA10
  11800108  283C3003                  MVK     .S1    6078h, A6
  1180010C  6E3F8102                  LDW     .D2    *B14(4FCh), B5  ; XREF OUT: 0x1182DA04:dword_1182DA04
  11800110  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11816078:unk_11816078
  11800114  14029802                  LDBU    .D1    *A6, A5
  11800118  20813A20            [B0]  BNOP    .S1    loc_118001E8, 4  ; XREF OUT: 0x118001E8:loc_118001E8
  1180011C  D80F9401                  MV      .L1    A5, A3
  11800120  2A300002                  MVK     .S2    60h, B4
  11800124  7E420102                  STW     .D2    B4, *B14(508h)  ; XREF OUT: 0x1182DA10:dword_1182DA10
  11800128  AB999903                  MVK     .S2    3333h, B7
  1180012C  6E410102          ||      LDW     .D2    *B14(504h), B4  ; XREF OUT: 0x1182DA0C:dword_1182DA0C
  11800130  A8666602                  MVK     .S1    0FFFFCCCDh, A4
  11800134  68A61E02                  MVKH    .S1    3D4C0000h, A4
  11800138  EAB99F03                  MVKH    .S2    3F730000h, B7
  1180013C  02BE9002                  MPYSP   .M2X   B5, A4, B5
  11800140  02EE1002                  MPYSP   .M2    B7, B4, B4
  11800144  00400000                  NOP            3
  11800148  1AA21002                  ADDSP   .L2    B5, B4, B4
  1180014C  00400000                  NOP            3
  11800150  7E410102                  STW     .D2    B4, *B14(504h)  ; XREF OUT: 0x1182DA0C:dword_1182DA0C
  11800154  6F398102                  LDW     .D2    *B14(4E4h), B5  ; XREF OUT: 0x1182D9EC:dword_1182D9EC
  11800158  085F1700          ||      EXTU    .S1    A5, 26, 31, A0
  1180015C  6C3701D2            [!A0] LDW     .D2    *B14(4DCh), A4  ; XREF OUT: 0x1182D9E4:dword_1182D9E4
  11800160  00600000                  NOP            4
  11800164  A09E90D0            [!A0] CMPLTSP .S1X   A4, B4, A1
  11800168  D81F98C0            [A0]  MV      .L1X   B6, A1
  1180016C  88A51482            [A1]  SET     .S1    A5, 5, 5, A4
  11800170  08189381            [A1]  EXTU    .S1    A4, 24, 24, A3
  11800174  A28E14C0            [A0]  CMPLTSP .S2    B4, B5, B0
  11800178  DA0F18D0            [!A0] MV      .L2    B6, B0
  1180017C  AA6F0022            [B0]  MVK     .S2    0DFh, B4
  11800180  00000000                  NOP
  11800184  787F9021            [B0]  AND     .L1X   A3, B4, A3
  11800188  2EE80400                  LDB     .D2    *B14(4E8h), B0  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  1180018C  53FE                      MVK     .S2    223, B4
  1180018E  6E4C                      NOP            3
  11800190  787F9021            [B0]  AND     .L1X   A3, B4, A3
  11800194  6E408102                  LDW     .D2    *B14(500h), B5  ; XREF OUT: 0x1182DA08:dword_1182DA08
  11800198  6E380102                  LDW     .D2    *B14(4E0h), B4  ; XREF OUT: 0x1182D9E8:dword_1182D9E8
  1180019C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118001A0  00600000                  NOP            4
  118001A4  62AE1000                  CMPGTSP .S2    B5, B4, B0
  118001A8  20A11630            [!B0] BNOP    .S1    loc_118001CC, 5  ; XREF OUT: 0x118001CC:loc_118001CC
  118001AC  A281                      SET     .S1    A3, 4, 4, A3
  118001AE  E279                      EXTU    .S1    A3, 24, 24, A3
  118001B0  2EE90400                  LDB     .D2    *B14(4E9h), B0  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  118001B4  34029831            [!B0] STB     .D1    A3, *A6
  118001B8  23811C00                  BNOP    .S2    loc_118001D8, 4  ; XREF OUT: 0x118001D8:loc_118001D8
  118001BC  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  118001C0  C9A58C21          ||[B0]  CLR     .S1    A3, 5, 5, A3
  118001C4  D80F1822          ||[B0]  MV      .L1    A6, A4
  118001C8  34029021            [B0]  STB     .D1    A3, *A4
loc_118001CC:
  ; XREF IN: 0x118001A8(Code_Near_Jump)
  118001CC  72EE                      MVK     .S1    239, A4
  118001CE  46EF              ||      MV      .L1    A6, A31
  118001D0  788F0C02                  AND     .L1    A4, A3, A4
  118001D4  34027C02                  STB     .D1    A4, *A31
loc_118001D8:
  ; XREF IN: 0x118001B8(Code_Near_Jump)
  118001D8  7E3F0103                  STW     .D2    B6, *B14(4FCh)  ; XREF OUT: 0x1182DA04:dword_1182DA04
  118001DC  400000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118001E0  21A11400                  BNOP    .S1    loc_11800208, 5  ; XREF OUT: 0x11800208:loc_11800208
  118001E4  7E400103          ||      STW     .D2    B6, *B14(500h)  ; XREF OUT: 0x1182DA08:dword_1182DA08
loc_118001E8:
  ; XREF IN: 0x11800118(Code_Near_Jump)
  118001E8  609E1400                  CMPGTSP .S1X   A4, B5, A0
  118001EC  7C3F01C2            [A0]  STW     .D2    A4, *B14(4FCh)  ; XREF OUT: 0x1182DA04:dword_1182DA04
  118001F0  6E408102                  LDW     .D2    *B14(500h), B5  ; XREF OUT: 0x1182DA08:dword_1182DA08
  118001F4  628E9400                  CMPGTSP .S2    B4, B5, B1
  118001F8  7E400142            [B1]  STW     .D2    B4, *B14(500h)  ; XREF OUT: 0x1182DA08:dword_1182DA08
  118001FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11800200  5AE00302                  SUB     .L2    B0, 1, B4
  11800204  7E420102                  STW     .D2    B4, *B14(508h)  ; XREF OUT: 0x1182DA10:dword_1182DA10
loc_11800208:
  ; XREF IN: 0x118001E0(Code_Near_Jump)
  11800208  62A38C00                  BNOP    .S2    B3, 5
