; ============================================================================
; Function: sub_11800044
; Address:  0x11800044 - 0x118000C4 (size=128 bytes, chunks=1)
; ============================================================================

sub_11800044:
  11800044  46D2                      MV      .L1X   B4, A6
  11800046  5C60                      LDW     .D1    *A4(0Ch), A5
  11800048  3C40                      LDW     .D1    *A4(8), A3
  1180004A  6E6C                      NOP            4
  1180004C  88AD                      CMPLT   .L1    A5, A3, A0
  1180004E  674A                [!A0] MVK     .L2    0, B4
  11800050  362213D2            [!A0] STB     .D1    B4, *A4(19h)
  11800054  58A384C3            [A0]  MVK     .L1    1, A7
  11800058  342293C3            [A0]  STB     .D1    A7, *A4(19h)
  1180005C  0000C0E1          .fphead n, l, W, BU, nobr, nosat, 0001110b
  11800060  7C20                      LDW     .D1    *A4(4), A7
  11800062  F0A3                      ADD     .L1    A5, A7, A7
  11800064  A8ED                      CMPGT   .L1    A7, A3, A0
  11800066  E629                [A0]  MVK     .L1    1, A3
  11800068  340293C1            [A0]  STB     .D1    A3, *A4(18h)
  1180006C  F9AA0CD0            [!A0] CMPLT   .L1    A5, A3, A0
  11800070  6E08              ||[A0]  MVK     .S1    0, A0
  11800072  E609                [A0]  MVK     .L1    0, A3
  11800074  20811000          ||      BNOP    .S1    loc_11800080, 4  ; XREF OUT: 0x11800080:loc_11800080
  11800078  340293C1            [A0]  STB     .D1    A3, *A4(18h)
  1180007C  000270E2          .fphead p, l, W, BU, nobr, nosat, 0010011b
loc_11800080:
  ; XREF IN: 0x11800074(Code_Near_Jump)
  11800080  3C80                      LDW     .D1    *A4(10h), A3
  11800082  5C00                      LDW     .D1    *A4, A5
  11800084  6E6C                      NOP            4
  11800086  E464                      STW     .D1    A6, *A5[A3]
  11800088  3C80                      LDW     .D1    *A4(10h), A3
  1180008A  6E6C                      NOP            4
  1180008C  B025                      ADD     .L1    1, A3, A3
  1180008E  5C40                      LDW     .D1    *A4(8), A5
  11800090  6E6C                      NOP            4
  11800092  D026                      ADD     .L1    1, A5, A5
  11800094  5440                      STW     .D1    A5, *A4(8)
  11800096  5C20                      LDW     .D1    *A4(4), A5
  11800098  6E6C                      NOP            4
  1180009A  886E                      CMPLT   .L1    A3, A5, A0
  1180009C  0000E0EF          .fphead n, l, W, BU, nobr, nosat, 1111111b
  118000A0  748290C1            [A0]  STW     .D1    A3, *A4(10h)
  118000A4  F86094D1            [!A0] SUB     .L1    A3, A5, A3
  118000A8  748290D1            [!A0] STW     .D1    A3, *A4(10h)
  118000AC  64021002                  LDW     .D1    *A4, A4
  118000B0  A856EF02                  MVK     .S1    0FFFFDEADh, A5
  118000B4  E856EF02                  MVKH    .S1    0DEAD0000h, A5
  118000B8  6E2C                      NOP            2
  118000BA  5464                      STW     .D1    A5, *A4[A3]
  118000BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118000C0  62A38C00                  BNOP    .S2    B3, 5
