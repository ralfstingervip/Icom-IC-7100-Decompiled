; ============================================================================
; Function: sub_11806070
; Address:  0x11806070 - 0x11806148 (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0x11806210 (sub_11806148) [Code_Near_Call]
; Callees (1):
;   -> 0x11813D00 (sub_11813D00) [Code_Near_Call]
; ============================================================================

sub_11806070:
  ; XREF IN: 0x11806210(Code_Near_Call)
  11806070  F694BC01                  STW     .D2    B3, *B15--(10h)
  11806074  F4623C05                  STW     .D2    A10, *B15(0Ch)
  11806078  4646                      MV      .L1    A4, A10
  1180607A  4E72              ||      MV      .S1X   B4, A3
  1180607C  0410E5E8          .fphead n, l, DW/NDW, NW, nobr, nosat, 1000111b
  11806080  24C22800                  LDB     .D1    *A10(6), A0
  11806084  6E6C                      NOP            4
  11806086  3AA4                [!A0] BNOP    .S1    loc_118060A0, 5  ; XREF OUT: 0x118060A0:loc_118060A0
  11806088  4790              ||      MV      .L2X   A0, B4
  1180608A  6628              ||[A0]  MVK     .L1    1, A0
  1180608C  00E003C0            [A0]  SPLOOPW        1
  11806090  6E2C                      NOP            2
  11806092  2722                      CMPEQ   .L2    1, B4, B0
  11806094  66C8                [!B0] MVK     .L1    0, A0
  11806096  6E2C                      NOP            2
  11806098  6E0C                      NOP
  1180609A  661C                      SPKERNEL        0,0
  1180609C  1880C0EE          .fphead n, l, W, BU, br, nosat, 1110110b
loc_118060A0:
  ; XREF IN: 0x11806086(Code_Near_Jump)
  118060A0  590A0C02                  CMPEQ   .L1    0, A3, A4
  118060A4  285F8002          ||      MVK     .S1    0BEh, A5
  118060A8  F96B1402                  CMPLTU  .L1    A3, A5, A4
  118060AC  A0229002          ||      XOR     .S1    1, A4, A5
  118060B0  8886                      AND     .L1    A4, A5, A0
  118060B2  3AD3                [!A0] BNOP    .S1    loc_11806138, 5  ; XREF OUT: 0x11806138:loc_11806138
  118060B4  5AA30402                  MVK     .L2    1, B4
  118060B8  36C22802                  STB     .D1    B4, *A10(6)
  118060BC  008000E2          .fphead n, l, W, BU, br, nosat, 0010000b
  118060C0  11881B00                  B       .S1    sub_11813D00  ; XREF OUT: 0x11813D00:sub_11813D00
  118060C4  2606              ||      MVK     .L1    0, A4
  118060C6  F61A              ||      MVK     .D1    0, A5
  118060C8  5A803C02          ||      ADD     .L2    4, B15, B4
  118060CC  881D1002                  SET     .S1    A4, 0, 29, A4
  118060D0  B081                      ADD     .L1    A4, A3, A3
  118060D2  A252              ||      SET     .S1    A5, 18, 18, A5
  118060D4  586F980F                  AND     .L1    3, A6, A31
  118060D8  407CFC01                  ADDAW   .D1    A31, A3, A3
  118060DC  0C0140E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  118060E0  417E1402                  ADDAD   .D1    A5, A3, A4
  118060E4  63018301          ||      ADDKPC  .S2    loc_118060EC, B3, 0  ; XREF OUT: 0x118060EC:loc_118060EC
  118060E8  58A32003          ||      MVK     .L1    8, A6
loc_118060EC:
  ; XREF IN: 0x118060E4(Code_Near_Jump)
  118060EC  E6223C02                  LDW     .D2    *B15(4), B4
  118060F0  76022802                  STW     .D1    B4, *A10
  118060F4  4DDC                      LDW     .D2    *-B15(8), A8
  118060F6  0346                      SHL     .S2    B4, 2, B4
  118060F8  56422802                  STH     .D1    B4, *A10(4)
  118060FC  000010E4          .fphead p, l, W, BU, nobr, nosat, 0100000b
  11806100  5AA38002                  MVK     .L2    0, B5
  11806104  7682A802                  STW     .D1    B5, *A10(10h)
  11806108  2A2C4502                  MVK     .S2    0FFFF8A58h, B4
  1180610C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818A58:unk_11818A58
  11806110  5510                      STW     .D2    B5, *B4
  11806112  4186                      ADD     .L2    4, B4, B4
  11806114  5510                      STW     .D2    B5, *B4
  11806116  A6DD                      MVK     .L1    30, A3
  11806118  7442A901                  STW     .D1    A3, *A10(28h)
  1180611C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11806120  7642A802                  STW     .D1    B5, *A10(8)
  11806124  7662A802                  STW     .D1    B5, *A10(0Ch)
  11806128  C6B2                      MV      .L1X   B5, A5
  1180612A  C692                      MV      .L1X   B5, A4
  1180612C  7463A802                  STNDW   .D1    A5:A4, *A10(18h)
  11806130  28108001                  MVK     .S1    20h, A3
  11806134  746B2802                  STNDW   .D1    A5:A4, *A10[A3]
loc_11806138:
  ; XREF IN: 0x118060B2(Code_Near_Jump)
  11806138  E4623C05                  LDW     .D2    *B15(0Ch), A10
  1180613C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11806140  E692BC01                  LDW     .D2    *++B15(10h), B3
  11806144  6E6C                      NOP            4
  11806146  EFA1                      BNOP    .S2    B3, 5
