; ============================================================================
; Function: sub_1180B534
; Address:  0x1180B534 - 0x1180B664 (size=304 bytes, chunks=1)
; Callers (1):
;   <- 0x1180B6B8 (sub_1180B664) [Code_Near_Call]
; Callees (2):
;   -> 0x11815F80 (sub_11815F80) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_1180B534:
  ; XREF IN: 0x1180B6B8(Code_Near_Call)
  1180B534  7735                      STW     .D2    B10, *B15--(8)
  1180B536  F731                      STW     .D2    B3, *B15--(8)
  1180B538  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180B53A  F78C                      SUBAW   .D2    B15, 4, B15
  1180B53C  000010EE          .fphead p, l, W, BU, nobr, nosat, 1110000b
  1180B540  4646                      MV      .L1    A4, A10
  1180B542  4E76              ||      MV      .S1X   B4, A11
  1180B544  2E810300                  LDB     .D2    *B14(381h), B0  ; XREF OUT: 0x1182D889:byte_1182D889
  1180B548  2A364505                  MVK     .S2    0FFFF8A6Ch, B10
  1180B54C  EAC00805                  MVKH    .S2    11810000h, B10  ; XREF OUT: 0x11818A6C:unk_11818A6C
  1180B550  00200000                  NOP            2
  1180B554  21A11C30            [!B0] BNOP    .S1    loc_1180B578, 5  ; XREF OUT: 0x1180B578:loc_1180B578
  1180B558  E402A831          ||[!B0] LDW     .D2    *B10, A3
  1180B55C  010020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180B560  10441500                  B       .S1    sub_11815F80  ; XREF OUT: 0x11815F80:sub_11815F80
  1180B564  62618301                  ADDKPC  .S2    loc_1180B56C, B3, 3  ; XREF OUT: 0x1180B56C:loc_1180B56C
  1180B568  28100002                  MVK     .S1    20h, A4
loc_1180B56C:
  ; XREF IN: 0x1180B564(Code_Near_Jump)
  1180B56C  4662                      MV      .L1    A4, A3
  1180B56E  0785              ||      MV      .L2    B10, B4
  1180B570  3500                      STW     .D2    A3, *B4
  1180B572  2706                      MVK     .L2    0, B4
  1180B574  3E810302                  STB     .D2    B4, *B14(381h)  ; XREF OUT: 0x1182D889:byte_1182D889
loc_1180B578:
  ; XREF IN: 0x1180B554(Code_Near_Jump)
  1180B578  64022C02                  LDW     .D1    *A11, A4
  1180B57C  400010E3          .fphead p, l, W, BU, nobr, nosat, 0011000b
  1180B580  D84B1100                  CMPLTU  .L1    0Ah, A4, A0
  1180B584  58A314C2            [A0]  MVK     .L1    5, A4
  1180B588  66222C02                  LDW     .D1    *A11(4), B4
  1180B58C  DA4B1100                  CMPLTU  .L2    0Ah, B4, B0
  1180B590  5AA31422            [B0]  MVK     .L2    5, B4
  1180B594  2B849402                  MVK     .S2    2908h, B5
  1180B598  28549402          ||      MVK     .S1    28A8h, A5
  1180B59C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180B5A0  6BC18802                  MVKH    .S2    11820000h, B5  ; XREF OUT: 0x11822908:flt_11822908
  1180B5A4  68C18802          ||      MVKH    .S1    11820000h, A5  ; XREF OUT: 0x118228A8:flt_118228A8
  1180B5A8  419C9403                  ADDAW   .D1    A5, A4, A7
  1180B5AC  429C9404          ||      ADDAW   .D2    B5, B4, B9
  1180B5B0  E702A402                  LDW     .D2    *B9, B5
  1180B5B4  DC01              ||      LDW     .D1    *A7, A5
  1180B5B6  6E6C                      NOP            4
  1180B5B8  00BE9402                  MPYSP   .M1X   A5, B5, A5
  1180B5BC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180B5C0  5A80A802                  ADD     .L2    4, B10, B5
  1180B5C4  6E2C                      NOP            2
  1180B5C6  D500                      STW     .D2    A5, *B5
  1180B5C8  2B010004                  MVK     .S2    2, B8
  1180B5CC  5A809402          ||      ADD     .L2    4, B5, B5
  1180B5D0  D6021404                  STH     .D2    B8, *B5
  1180B5D4  A18C1004                  SHL     .S1    A4, 4, A8
  1180B5D8  2A680B08          ||      MVK     .S2    16D0h, B16
  1180B5DC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180B5E0  6AC10808                  MVKH    .S2    11820000h, B16  ; XREF OUT: 0x118216D0:flt_118216D0
  1180B5E4  7A10A202                  ADD     .L2X   B16, A8, B5
  1180B5E8  ED10                      LDDW    .D2    *B5, B7:B6
  1180B5EA  6E6C                      NOP            4
  1180B5EC  77038C03                  STNDW   .D1    B7:B6, *A3
  1180B5F0  07C8              ||      MV      .L2    B16, B6
  1180B5F2  0386                      SHL     .S2    B4, 4, B4
  1180B5F4  28180C03          ||      MVK     .S1    1830h, A6
  1180B5F8  68C10803                  MVKH    .S1    11820000h, A6  ; XREF OUT: 0x11821830:flt_11821830
  1180B5FC  000284E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010100b
  1180B600  40D2                      ADD     .L1X   A6, B4, A4
  1180B602  4C00                      LDDW    .D1    *A4, A5:A4
  1180B604  47B3                      MV      .L2X   A6, B5
  1180B606  6E4C                      NOP            3
  1180B608  74438C02                  STNDW   .D1    A5:A4, *A3(10h)
  1180B60C  78101902                  ADD     .L1X   A8, B6, A4
  1180B610  4C20                      LDDW    .D1    *A4(8), A5:A4
  1180B612  6E6C                      NOP            4
  1180B614  74238C02                  STNDW   .D1    A5:A4, *A3(8)
  1180B618  41A2                      ADD     .L2    B5, B4, B4
  1180B61A  4D30                      LDDW    .D2    *B4(8), B5:B4
  1180B61C  000064EA          .fphead n, l, DW/NDW, W, nobr, nosat, 1010011b
  1180B620  00600000                  NOP            4
  1180B624  76638C02                  STNDW   .D1    B5:B4, *A3(18h)
  1180B628  35AC                      STW     .D2    A7, *-B15(4)
  1180B62A  BC01                      LDW     .D1    *A7, A3
  1180B62C  E6022402          ||      LDW     .D2    *B9, B4
  1180B630  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180B634  6E4C                      NOP            3
  1180B636  45DC                      STW     .D2    A8, *-B15(8)
  1180B638  D6C23C04                  STH     .D2    B8, *B15(0Ch)
  1180B63C  200090E4          .fphead p, l, W, BU, nobr, nosat, 0100100b
  1180B640  10D3E90F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180B644  5A803C02                  ADD     .L2    4, B15, B4
  1180B648  D80F2802                  MV      .L1    A10, A4
  1180B64C  62418401                  ADDKPC  .S2    loc_1180B650, B3, 2  ; XREF OUT: 0x1180B650:loc_1180B650
loc_1180B650:
  ; XREF IN: 0x1180B64C(Code_Near_Jump)
  1180B650  52088007                  ADDK    .S2    16, B15
  1180B654  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180B656  F771                      LDW     .D2    *++B15(8), B3
  1180B658  6E4C                      NOP            3
  1180B65A  7775                      LDW     .D2    *++B15(8), B10
  1180B65C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180B660  62A38C00                  BNOP    .S2    B3, 5
