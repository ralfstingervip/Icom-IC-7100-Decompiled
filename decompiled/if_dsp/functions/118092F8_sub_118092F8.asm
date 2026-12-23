; ============================================================================
; Function: sub_118092F8
; Address:  0x118092F8 - 0x11809374 (size=124 bytes, chunks=1)
; Callees (1):
;   -> 0x11807F8C (sub_11807F8C) [Code_Near_Call]
; ============================================================================

sub_118092F8:
  ; XREF IN: 0x11816918(Data_Offset), 0x1182B6C8(Data_Offset)
  118092F8  F731                      STW     .D2    B3, *B15--(8)
  118092FA  7785                      STDW    .D2    A11:A10, *B15--(8)
  118092FC  010020EE          .fphead n, l, W, BU, nobr, nosat, 1110001b
  11809300  D80F9002                  MV      .L1    A4, A5
  11809304  2804B005                  MVK     .S1    6008h, A11
  11809308  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11816008:unk_11816008
  1180930C  6402AC01                  LDW     .D1    *A11, A3
  11809310  2A503602                  MVK     .S2    6CA0h, B4
  11809314  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CA0:unk_11816CA0
  11809318  6E2C                      NOP            2
  1180931A  3500                      STW     .D2    A3, *B4
  1180931C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11809320  7402AC02                  STW     .D1    A5, *A11
  11809324  E8A5                      CMPEQ   .L1    A5, A3, A0
  11809326  AAA9                [A0]  BNOP    .S1    loc_1180936C, 5  ; XREF OUT: 0x1180936C:loc_1180936C
  11809328  58A37C05                  MVK     .L1    -1, A10
  1180932C  093F0D02                  EXTU    .S1    A3, 9, 31, A4
  11809330  26FF              ||      MVK     .L1    31, A6
  11809332  6867                      CMPEQ   .L1    A3, A6, A0
  11809334  083F950F          ||      EXTU    .S1    A5, 9, 31, A31
  11809338  23411EC0            [A0]  BNOP    .S2    loc_1180935C, 2  ; XREF OUT: 0x1180935C:loc_1180935C
  1180933C  008240E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11809340  091F8DD1          ||[!A0] EXTU    .S1    A3, 8, 31, A3
  11809344  79EA9300          ||      CMPEQ   .L1    A31, A4, A1
  11809348  40200002          ||      MVK     .D1    1, A4
  1180934C  081F95D2            [!A0] EXTU    .S1    A5, 8, 31, A5
  11809350  78AA0CD0            [!A0] CMPEQ   .L1    A5, A3, A0
  11809354  58A30090            [!A1] MVK     .L1    0, A0
  11809358  58A300C2            [A0]  MVK     .L1    0, A4
loc_1180935C:
  ; XREF IN: 0x11809338(Code_Near_Jump)
  1180935C  9089FD0F                  B       .S1    sub_11807F8C  ; XREF OUT: 0x11807F8C:sub_11807F8C
  11809360  62818101                  ADDKPC  .S2    loc_11809364, B3, 4  ; XREF OUT: 0x11809364:loc_11809364
loc_11809364:
  ; XREF IN: 0x11809360(Code_Near_Jump)
  11809364  5880AC01                  ADD     .L1    4, A11, A3
  11809368  74020C05                  STW     .D1    A10, *A3
loc_1180936C:
  ; XREF IN: 0x11809326(Code_Near_Jump)
  1180936C  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180936E  F771                      LDW     .D2    *++B15(8), B3
  11809370  6E6C                      NOP            4
  11809372  EFA1                      BNOP    .S2    B3, 5
