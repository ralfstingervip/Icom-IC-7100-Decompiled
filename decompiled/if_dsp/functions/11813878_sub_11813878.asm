; ============================================================================
; Function: sub_11813878
; Address:  0x11813878 - 0x118138FC (size=132 bytes, chunks=1)
; Callers (2):
;   <- 0x11813120 (sub_11812F24) [Code_Near_Call]
;   <- 0x11813124 (sub_11812F24) [Code_Near_Call]
; ============================================================================

sub_11813878:
  ; XREF IN: 0x11813120(Code_Near_Call), 0x11813124(Code_Near_Call)
  11813878  5A00BF07                  SUB     .L2    B15, 8, B15
  1181387C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11813880  F4223C02                  STW     .D2    A4, *B15(4)
  11813884  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813888  4DBC                      LDW     .D2    *-B15(4), A8
  1181388A  2626                      MVK     .L1    1, A4
  1181388C  00400000                  NOP            3
  11813890  51308801                  ADDK    .S1    4192, A3
  11813894  E29C1002          ||      SHL     .S2X   A4, B4, B4
  11813898  76020C02                  STW     .D1    B4, *A3
  1181389C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118138A0  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118138A4  E622BC02                  LDW     .D2    *B15(4), B5
  118138A8  28A08101                  MVK     .S1    340h, A3
  118138AC  A626                      MVK     .L1    1, A5
  118138AE  6E0C                      NOP
  118138B0  78709001                  ADD     .L1X   A3, B4, A3
  118138B4  64020C02                  LDW     .D1    *A3, A4
  118138B8  E2BC1402                  SHL     .S2X   A5, B5, B4
  118138BC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118138C0  00400000                  NOP            3
  118138C4  989F1002                  ANDN    .L1X   A4, B4, A4
  118138C8  74020C02                  STW     .D1    A4, *A3
  118138CC  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118138D0  2AA48102                  MVK     .S2    348h, B5
  118138D4  6DBC                      LDW     .D2    *-B15(4), A10
  118138D6  C7F2                      MV      .L2X   A5, B7
  118138D8  6E0C                      NOP
  118138DA  41A2                      ADD     .L2    B5, B4, B4
  118138DC  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  118138E0  E6029002                  LDW     .D2    *B4, B5
  118138E4  E2CC1C03                  SHL     .S2    B7, B6, B6
  118138E8  00400000                  NOP            3
  118138EC  FACF9402                  OR      .L2    B6, B5, B5
  118138F0  F6029002                  STW     .D2    B5, *B4
  118138F4  5A00BD07                  ADD     .L2    8, B15, B15
  118138F8  62A38C00                  BNOP    .S2    B3, 5
