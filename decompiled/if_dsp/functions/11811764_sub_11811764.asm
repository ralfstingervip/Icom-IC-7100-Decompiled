; ============================================================================
; Function: sub_11811764
; Address:  0x11811764 - 0x11811850 (size=236 bytes, chunks=1)
; ============================================================================

sub_11811764:
  11811764  4602                      MV      .L1    A4, A0
  11811766  664A                [!A0] MVK     .L1    0, A4
  11811768  20A177D0          ||[!A0] BNOP    .S1    loc_1181184E, 5  ; XREF OUT: 0x1181184E:loc_1181184E
  1181176C  64020003                  LDW     .D1    *A0, A6
  11811770  6E6C                      NOP            4
  11811772  419B                      SUB     .L2X   B4, A6, B4
  11811774  2752                      CMPGT   .L2    0, B4, B0
  11811776  66CA                [!B0] MVK     .L1    0, A4
  11811778  DA001022            [B0]  NEG     .L2    B4, B4
  1181177C  080060E6          .fphead n, l, W, BU, nobr, nosat, 0110011b
  11811780  58A30822            [B0]  MVK     .L1    2, A4
  11811784  64228002                  LDW     .D1    *A0(4), A5
  11811788  280C8B03                  MVK     .S1    1618h, A7
  1181178C  68C18803                  MVKH    .S1    11820000h, A7  ; XREF OUT: 0x11821618:flt_11821618
  11811790  6E2C                      NOP            2
  11811792  DCB7                      LDHU    .D1    *A7[A5], B5
  11811794  2727                      MVK     .L2    1, B6
  11811796  6E2C                      NOP            2
  11811798  670D                      SPLOOPD        3
  1181179A  6FDB              ||      MVC     .S2    B6, ILC
  1181179C  001002EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  118117A0  D92F9001                  OR      .L1    1, A4, A3
  118117A4  FA891400          ||      CMPGTU  .L2    B4, B5, B0
  118117A8  FB801422            [B0]  SUB     .L2    B4, B5, B4
  118117AC  08100E22          ||[B0]  EXTU    .S1    A3, 16, 16, A4
  118117B0  09301202                  EXTU    .S1    A4, 17, 16, A4
  118117B4  4182              ||      ADD     .L2    B4, B4, B4
  118117B6  E61C                      SPKERNEL        0,1
  118117B8  087C9301                  EXTU    .S1    A4, 27, 28, A3
  118117BC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118117C0  08108E01                  EXTU    .S1    A3, 16, 16, A3
  118117C4  58EF0D02                  AND     .L1    15, A3, A4
  118117C8  08181304                  EXTU    .S1    A4, 24, 24, A8
  118117CC  04AA9C04                  LDHU    .D1    *A7[A5], A9
  118117D0  58A30408                  MVK     .L1    1, A16
  118117D4  58EF8C03                  AND     .L1    7, A3, A7
  118117D8  40FAC003                  ADDAH   .D1    A16, A7, A7
  118117DC  00000000                  NOP
  118117E0  802E9D03                  MPYUS   .M1    A9, A7, A7
  118117E4  6E0C                      NOP
  118117E6  F027                      ADD     .L1    1, A7, A7
  118117E8  A0699C03                  SHRU    .S1    A7, 3, A7
  118117EC  5A1F0D00                  AND     .L2X   8, A3, B0
  118117F0  78C09C31            [!B0] ADD     .L1    A6, A7, A3
  118117F4  F8C09C21            [B0]  SUB     .L1    A6, A7, A3
  118117F8  2A004002                  MVK     .S2    0FFFF8000h, B4
  118117FC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11811800  6E0C                      NOP
  11811802  187E                      CMPLT   .L1X   A3, B4, A1
  11811804  2800C081            [A1]  MVK     .S1    0FFFF8000h, A3
  11811808  2706                      MVK     .L2    0, B4
  1181180A  23EA                      SET     .S2    B4, 15, 15, B4
  1181180C  FA980C00                  CMPGT   .L2X   B4, A3, B0
  11811810  A8FFBF31            [!B0] MVK     .S1    7FFFh, A3
  11811814  74028001                  STW     .D1    A3, *A0
  11811818  28649701                  MVK     .S1    2EC8h, A3
  1181181C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11811820  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822EC8:flt_11822EC8
  11811824  246AA001                  LDB     .D1    *A8[A3], A3
  11811828  B0A1                      ADD     .L1    A5, A3, A3
  1181182A  A659                      CMPGT   .L1    0, A3, A1
  1181182C  58A38081            [A1]  MVK     .L1    0, A3
  11811830  2B2C0092            [!A1] MVK     .S2    58h, B4
  11811834  5AA30080          ||[A1]  MVK     .L2    0, B0
  11811838  FA9A0C90            [!A1] CMPLT   .L2X   B4, A3, B0
  1181183C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  11811840  23A10400                  BNOP    .S2    loc_11811848, 5  ; XREF OUT: 0x11811848:loc_11811848
  11811844  282C8021          ||[B0]  MVK     .S1    58h, A3
loc_11811848:
  ; XREF IN: 0x11811840(Code_Near_Jump)
  11811848  74228001                  STW     .D1    A3, *A0(4)
  1181184C  629A                      EXTU    .S1    A4, 24, 24, A4
loc_1181184E:
  ; XREF IN: 0x11811768(Code_Near_Jump)
  1181184E  EFA1                      BNOP    .S2    B3, 5
