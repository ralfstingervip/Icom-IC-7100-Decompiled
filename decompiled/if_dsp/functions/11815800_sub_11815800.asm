; ============================================================================
; Function: sub_11815800
; Address:  0x11815800 - 0x11815878 (size=120 bytes, chunks=1)
; Callers (2):
;   <- 0x1180FCC8 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180FF4C (sub_1180F498) [Code_Near_Call]
; ============================================================================

sub_11815800:
  ; XREF IN: 0x1180FCC8(Code_Near_Call), 0x1180FF4C(Code_Near_Call)
  11815800  A1E99300                  SHRU    .S1    A4, 1Fh, A1
  11815804  A3E99300          ||      SHRU    .S2    B4, 1Fh, B1
  11815808  56A2              ||      MV      .D1    A4, A5
  1181580A  4746              ||      MV      .L2    B4, B10
  1181580C  F6543C05          ||      STW     .D2    B10, *B15--(8)
  11815810  D9001082            [A1]  NEG     .L1    A4, A4
  11815814  DB001042          ||[B1]  NEG     .L2    B4, B4
  11815818  130D0000          ||      B       .S2    loc_11815868  ; XREF OUT: 0x11815868:loc_11815868
  1181581C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11815820  F5223C05          ||      STW     .D2    A10, *B15(4)
  11815824  28000005          ||      MVK     .S1    0, A10
  11815828  790C1001                  NORM    .L1    A4, A2
  1181582C  7B0C1001          ||      NORM    .L2    B4, B2
  11815830  D6C0              ||      MV      .D1    A1, A6
  11815832  0A09              ||      BNOP    .S1    loc_11815868, 0  ; XREF OUT: 0x11815868:loc_11815868
  11815834  589E                      CMPLTU  .L1X   A4, B4, A1
  11815836  0159              ||      SUB     .L2X   B2, A2, B0
  11815838  13090000          ||      B       .S2    loc_11815868  ; XREF OUT: 0x11815868:loc_11815868
  1181583C  008D00E6          .fphead n, l, W, BU, br, nosat, 0110000b
  11815840  68004005          ||      MVKH    .S1    80000000h, A10
  11815844  E30C1002                  SHL     .S2    B4, B0, B4
  11815848  DBC80001          ||      CMPGT   .L2    6, B0, B2
  1181584C  C3C98000          ||      SUB     .D2    B0, 6, B1
  11815850  11050000          ||      B       .S1    loc_11815868  ; XREF OUT: 0x11815868:loc_11815868
  11815854  78AA2805          ||      CMPEQ   .L1    A5, A10, A10
  11815858  5BA38060            [B2]  MVK     .L2    0, B1
  1181585C  79991002          ||      SUBC    .L1X   A4, B4, A4
  11815860  43290001          ||      ADD     .D2    B0, 1, B2
  11815864  12010000          ||      B       .S2    loc_11815868  ; XREF OUT: 0x11815868:loc_11815868
loc_11815868:
  ; XREF IN: 0x11815818(Code_Near_Jump), 0x11815832(Code_Near_Jump), 0x11815838(Code_Near_Jump), 0x11815850(Code_Near_Jump), 0x11815864(Code_Near_Jump), 0x11815874(Code_Near_Jump)
  11815868  79991022            [B0]  SUBC    .L1X   A4, B4, A4
  1181586C  5BE00320          ||[B0]  SUB     .L2    B0, 1, B0
  11815870  C3298440          ||[B1]  SUB     .D2    B1, 1, B1
  11815874  10010040          ||[B1]  B       .S1    loc_11815868  ; XREF OUT: 0x11815868:loc_11815868
