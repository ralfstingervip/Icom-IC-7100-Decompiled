; ============================================================================
; Function: sub_1180B4B0
; Address:  0x1180B4B0 - 0x1180B534 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x1180E120 (sub_1180DAC0) [Code_Near_Call]
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_1180B4B0:
  ; XREF IN: 0x1180E120(Code_Near_Call)
  1180B4B0  F731                      STW     .D2    B3, *B15--(8)
  1180B4B2  4622                      MV      .L1    A4, A1
  1180B4B4  10060080            [A1]  B       .S1    loc_1180B4D0  ; XREF OUT: 0x1180B4D0:loc_1180B4D0
  1180B4B8  10841490            [!A1] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  1180B4BC  020020E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  1180B4C0  320A                      MVK     .S1    40, A4
  1180B4C2  6E4C                      NOP            3
  1180B4C4  62018201                  ADDKPC  .S2    loc_1180B4C8, B3, 0  ; XREF OUT: 0x1180B4C8:loc_1180B4C8
loc_1180B4C8:
  ; XREF IN: 0x1180B4C4(Code_Near_Jump)
  1180B4C8  D80F9000                  MV      .L1    A4, A1
  1180B4CC  20A13890            [!A1] BNOP    .S1    loc_1180B530, 5  ; XREF OUT: 0x1180B530:loc_1180B530
loc_1180B4D0:
  ; XREF IN: 0x1180B4B4(Code_Near_Jump)
  1180B4D0  90050080            [A1]  B       .S1    loc_1180B4EC  ; XREF OUT: 0x1180B4EC:loc_1180B4EC
  1180B4D4  10801490            [!A1] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  1180B4D8  C600                      MV      .L1    A1, A0
  1180B4DA  320A                      MVK     .S1    40, A4
  1180B4DC  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  1180B4E0  00200000                  NOP            2
  1180B4E4  62018201                  ADDKPC  .S2    loc_1180B4E8, B3, 0  ; XREF OUT: 0x1180B4E8:loc_1180B4E8
loc_1180B4E8:
  ; XREF IN: 0x1180B4E4(Code_Near_Jump)
  1180B4E8  4602                      MV      .L1    A4, A0
  1180B4EA  3AAA                [!A0] BNOP    .S1    loc_1180B530, 5  ; XREF OUT: 0x1180B530:loc_1180B530
loc_1180B4EC:
  ; XREF IN: 0x1180B4D0(Code_Near_Jump)
  1180B4EC  5AA30002                  MVK     .L2    0, B4
  1180B4F0  56020002                  STH     .D1    B4, *A0
  1180B4F4  56C20002                  STH     .D1    B4, *A0(0Ch)
  1180B4F8  58A38001                  MVK     .L1    0, A3
  1180B4FC  008080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  1180B500  88FD8E01                  SET     .S1    A3, 23, 29, A3
  1180B504  74228001                  STW     .D1    A3, *A0(4)
  1180B508  2AA86102                  MVK     .S2    0FFFFC350h, B4
  1180B50C  6B000002                  MVKH    .S2    0, B4
  1180B510  5AA38002          ||      MVK     .L2    0, B5
  1180B514  46630002                  STDW    .D1    B5:B4, *A0(18h)
  1180B518  28B03C02                  MVK     .S1    7960h, A4
  1180B51C  69FF7F02                  MVKH    .S1    0FFFE0000h, A4
  1180B520  58A3FC02          ||      MVK     .L1    -1, A5
  1180B524  44430002                  STDW    .D1    A5:A4, *A0(10h)
  1180B528  D81F9401                  MV      .L1X   B5, A3
  1180B52C  34428001                  STB     .D1    A3, *A0(2)
loc_1180B530:
  ; XREF IN: 0x1180B4CC(Code_Near_Jump), 0x1180B4EA(Code_Near_Jump)
  1180B530  F771                      LDW     .D2    *++B15(8), B3
  1180B532  EFA1                      BNOP    .S2    B3, 5
