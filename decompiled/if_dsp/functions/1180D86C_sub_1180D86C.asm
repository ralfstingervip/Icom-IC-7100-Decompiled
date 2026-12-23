; ============================================================================
; Function: sub_1180D86C
; Address:  0x1180D86C - 0x1180D994 (size=296 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DA90 (sub_1180D994) [Code_Near_Call]
; Callees (2):
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_1180D86C:
  ; XREF IN: 0x1180DA90(Code_Near_Call)
  1180D86C  7735                      STW     .D2    B10, *B15--(8)
  1180D86E  F731                      STW     .D2    B3, *B15--(8)
  1180D870  7726                      STW     .D2    A12, *B15--(8)
  1180D872  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180D874  F78C                      SUBAW   .D2    B15, 4, B15
  1180D876  4646                      MV      .L1    A4, A10
  1180D878  E4021006                  LDW     .D2    *B4, A12
  1180D87C  0000C0E7          .fphead n, l, W, BU, nobr, nosat, 0111110b
  1180D880  E6221005                  LDW     .D2    *B4(4), B10
  1180D884  2E820300                  LDB     .D2    *B14(382h), B0  ; XREF OUT: 0x1182D88A:byte_1182D88A
  1180D888  283CC505                  MVK     .S1    0FFFF8A78h, A11
  1180D88C  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11818A78:unk_11818A78
  1180D890  00200000                  NOP            2
  1180D894  21A10E30            [!B0] BNOP    .S1    loc_1180D8B8, 5  ; XREF OUT: 0x1180D8B8:loc_1180D8B8
  1180D898  66022C33          ||[!B0] LDW     .D1    *A11, B6
  1180D89C  10E01000                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  1180D8A0  62618201                  ADDKPC  .S2    loc_1180D8A8, B3, 3  ; XREF OUT: 0x1180D8A8:loc_1180D8A8
  1180D8A4  28100002                  MVK     .S1    20h, A4
loc_1180D8A8:
  ; XREF IN: 0x1180D8A0(Code_Near_Jump)
  1180D8A8  47D2                      MV      .L2X   A4, B6
  1180D8AA  8665              ||      MV      .L1    A11, A3
  1180D8AC  76020C03                  STW     .D1    B6, *A3
  1180D8B0  5AA30002                  MVK     .L2    0, B4
  1180D8B4  3E820302                  STB     .D2    B4, *B14(382h)  ; XREF OUT: 0x1182D88A:byte_1182D88A
loc_1180D8B8:
  ; XREF IN: 0x1180D894(Code_Near_Jump)
  1180D8B8  2A0C0002                  MVK     .S2    18h, B4
  1180D8BC  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180D8C0  FA491100                  CMPGTU  .L2    B10, B4, B0
  1180D8C4  5AA30025            [B0]  MVK     .L2    0, B10
  1180D8C8  F8991100                  CMPGTU  .L1X   A12, B4, A0
  1180D8CC  58A300C6            [A0]  MVK     .L1    0, A12
  1180D8D0  C13E2C02                  ADDAD   .D1    A11, 1, A4
  1180D8D4  2647              ||      MVK     .L1    2, A6
  1180D8D6  6402                      STH     .D1    A6, *A4
  1180D8D8  2B8C0F02                  MVK     .S2    1F18h, B4
  1180D8DC  000002E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180D8E0  28C08F01          ||      MVK     .S1    1F80h, A3
  1180D8E4  6BC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11821F18:flt_11821F18
  1180D8E8  68C18801          ||      MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11821F80:flt_11821F80
  1180D8EC  435C9103                  ADDAW   .D2    B4, B10, B7
  1180D8F0  409C8D03          ||      ADDAW   .D1    A3, A12, A7
  1180D8F4  BC01                      LDW     .D1    *A7, A3
  1180D8F6  CD11              ||      LDW     .D2    *B7, B4
  1180D8F8  408E                      ADD     .L1    -4, A4, A4
  1180D8FA  6E4C                      NOP            3
  1180D8FC  000400EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180D900  007E9001                  MPYSP   .M1X   A3, B4, A3
  1180D904  6E4C                      NOP            3
  1180D906  3402                      STW     .D1    A3, *A4
  1180D908  28308701                  MVK     .S1    0E60h, A3
  1180D90C  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11820E60:flt_11820E60
  1180D910  A29C3004                  SHL     .S2X   A12, 4, B8
  1180D914  7A100D02                  ADD     .L2X   B8, A3, B4
  1180D918  4D10                      LDDW    .D2    *B4, B5:B4
  1180D91A  C625                      MV      .L1    A3, A9
  1180D91C  000044E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000010b
  1180D920  6E4C                      NOP            3
  1180D922  5511                      STNDW   .D2    B5:B4, *B6
  1180D924  2A680602                  MVK     .S2    0CD0h, B4
  1180D928  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11820CD0:flt_11820CD0
  1180D92C  A09C2804                  SHL     .S1X   B10, 4, A8
  1180D930  78109101                  ADD     .L1X   A8, B4, A3
  1180D934  64030C02                  LDDW    .D1    *A3, A5:A4
  1180D938  F4439802                  STNDW   .D2    A5:A4, *B6(10h)
  1180D93C  000034E0          .fphead p, l, DW/NDW, W, nobr, nosat, 0000001b
  1180D940  7830A101                  ADD     .L1X   A9, B8, A3
  1180D944  64230C02                  LDDW    .D1    *A3(8), A5:A4
  1180D948  6E6C                      NOP            4
  1180D94A  5509                      STNDW   .D2    A5:A4, *B6(10h)
  1180D94C  7A902002                  ADD     .L2X   B4, A8, B4
  1180D950  4D30                      LDDW    .D2    *B4(8), B5:B4
  1180D952  6E6C                      NOP            4
  1180D954  F6639802                  STNDW   .D2    B5:B4, *B6(18h)
  1180D958  65BC                      STW     .D2    A10, *-B15(4)
  1180D95A  CD13                      LDW     .D2    *B7, B4
  1180D95C  002084EA          .fphead n, l, DW/NDW, W, nobr, nosat, 1010100b
  1180D960  BC01              ||      LDW     .D1    *A7, A3
  1180D962  6E6C                      NOP            4
  1180D964  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180D968  6E4C                      NOP            3
  1180D96A  45DC                      STW     .D2    A8, *-B15(8)
  1180D96C  D4C23C03                  STH     .D2    A6, *B15(0Ch)
  1180D970  106FE50F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180D974  5A803C02                  ADD     .L2    4, B15, B4
  1180D978  D80F2802                  MV      .L1    A10, A4
  1180D97C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180D980  62418101                  ADDKPC  .S2    loc_1180D984, B3, 2  ; XREF OUT: 0x1180D984:loc_1180D984
loc_1180D984:
  ; XREF IN: 0x1180D980(Code_Near_Jump)
  1180D984  52088007                  ADDK    .S2    16, B15
  1180D988  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180D98A  7766                      LDW     .D2    *++B15(8), A12
  1180D98C  F771                      LDW     .D2    *++B15(8), B3
  1180D98E  6E4C                      NOP            3
  1180D990  7775                      LDW     .D2    *++B15(8), B10
  1180D992  EFA1                      BNOP    .S2    B3, 5
