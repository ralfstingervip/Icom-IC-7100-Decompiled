; ============================================================================
; Function: sub_11815560
; Address:  0x11815560 - 0x118155FC (size=156 bytes, chunks=1)
; Callers (2):
;   <- 0x118078FC (sub_11807338) [Code_Near_Call]
;   <- 0x11807BA4 (sub_11807338) [Code_Near_Call]
; ============================================================================

sub_11815560:
  ; XREF IN: 0x118078FC(Code_Near_Call), 0x11807BA4(Code_Near_Call)
  11815560  A3059002                  NEG     .S2    B4, B5
  11815564  F5543C05          ||      STW     .D2    A10, *B15--(8)
  11815568  59A30005          ||      MVK     .L1    0, A10
  1181556C  5A2D9000          ||      LMBD    .L2    1, B4, B1
  11815570  7B8F1401                  AND     .L2    B4, B5, B2
  11815574  F522BC05          ||      STW     .D2    A11, *B15(4)
  11815578  D90F9005          ||      MV      .L1    A4, A11
  1181557C  A22C9050          ||[!B1] SHL     .S2    B4, 1, B1
  11815580  69A5                      CMPEQ   .L2    B5, B2, B0
  11815582  D7A0              ||      MV      .D2    B1, B5
  11815584  A1E99300          ||      SHRU    .S1    A4, 1Fh, A1
  11815588  A2E99300          ||      SHRU    .S2    B4, 1Fh, B1
  1181558C  41292825            [B0]  ADD     .D1    A10, 1, A10
  11815590  F3081400          ||      MV      .D2    B5, B0
  11815594  7B8A0801          ||      CMPEQ   .L2    B4, B2, B2
  11815598  D9001082          ||[A1]  NEG     .L1    A4, A4
  1181559C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118155A0  A3051042          ||[B1]  NEG     .S2    B4, B4
  118155A4  90090000          ||      B       .S1    loc_118155EC  ; XREF OUT: 0x118155EC:loc_118155EC
  118155A8  A9FF7F65            [B2]  MVK     .S1    0FFFFFFFFh, A10
  118155AC  790C1001          ||      NORM    .L1    A4, A2
  118155B0  7B0C1001          ||      NORM    .L2    B4, B2
  118155B4  D6C0              ||      MV      .D1    A1, A6
  118155B6  D7A0              ||      MV      .D2    B1, B5
  118155B8  8B09              ||      BNOP    .S2    loc_118155EC, 0  ; XREF OUT: 0x118155EC:loc_118155EC
  118155BA  589E                      CMPLTU  .L1X   A4, B4, A1
  118155BC  00AC00EC          .fphead n, l, W, BU, br, nosat, 1100000b
  118155C0  0159              ||      SUB     .L2X   B2, A2, B0
  118155C2  12F8              ||      MVK     .S1    31, A0
  118155C4  93050000          ||      B       .S2    loc_118155EC  ; XREF OUT: 0x118155EC:loc_118155EC
  118155C8  40000035          ||[!B0] MVK     .D1    0, A10
  118155CC  E30C1002                  SHL     .S2    B4, B0, B4
  118155D0  DBC80001          ||      CMPGT   .L2    6, B0, B2
  118155D4  C3C98000          ||      SUB     .D2    B0, 6, B1
  118155D8  0018              ||      SUB     .L1X   A0, B0, A0
  118155DA  8A05              ||      BNOP    .S1    loc_118155EC, 0  ; XREF OUT: 0x118155EC:loc_118155EC
  118155DC  039020E8          .fphead n, l, W, BU, br, nosat, 1000001b
  118155E0  43008060            [B2]  MVK     .D2    0, B1
  118155E4  79991002          ||      SUBC    .L1X   A4, B4, A4
  118155E8  92010000          ||      B       .S2    loc_118155EC  ; XREF OUT: 0x118155EC:loc_118155EC
loc_118155EC:
  ; XREF IN: 0x118155A4(Code_Near_Jump), 0x118155B8(Code_Near_Jump), 0x118155C4(Code_Near_Jump), 0x118155DA(Code_Near_Jump), 0x118155E8(Code_Near_Jump), 0x118155F8(Code_Near_Jump)
  118155EC  79991022            [B0]  SUBC    .L1X   A4, B4, A4
  118155F0  5BE00320          ||[B0]  SUB     .L2    B0, 1, B0
  118155F4  C3298440          ||[B1]  SUB     .D2    B1, 1, B1
  118155F8  90010040          ||[B1]  B       .S1    loc_118155EC  ; XREF OUT: 0x118155EC:loc_118155EC
