; ============================================================================
; Function: sub_11815960
; Address:  0x11815960 - 0x118159D4 (size=116 bytes, chunks=1)
; Callers (13):
;   <- 0x11800230 (sub_1180020C) [Code_Near_Call]
;   <- 0x11800244 (sub_1180020C) [Code_Near_Call]
;   <- 0x11805E24 (sub_11805CC8) [Code_Near_Call]
;   <- 0x11805E40 (sub_11805CC8) [Code_Near_Call]
;   <- 0x11805E5C (sub_11805CC8) [Code_Near_Call]
;   <- 0x11805FF4 (sub_11805E74) [Code_Near_Call]
;   <- 0x11806010 (sub_11805E74) [Code_Near_Call]
;   <- 0x1180602C (sub_11805E74) [Code_Near_Call]
;   <- 0x1180A304 (sub_11809720) [Code_Near_Call]
;   <- 0x1180A320 (sub_11809720) [Code_Near_Call]
;   <- 0x1180ABEC (sub_11809720) [Code_Near_Call]
;   <- 0x1180D578 (sub_1180D1D0) [Code_Near_Call]
;   <- 0x1180E578 (sub_1180DAC0) [Code_Near_Call]
; ============================================================================

sub_11815960:
  ; XREF IN: 0x11800230(Code_Near_Call), 0x11800244(Code_Near_Call), 0x11805E24(Code_Near_Call), 0x11805E40(Code_Near_Call), 0x11805E5C(Code_Near_Call), 0x11805FF4(Code_Near_Call), 0x11806010(Code_Near_Call), 0x1180602C(Code_Near_Call), ... (+5)
  11815960  5B3D9000                  LMBD    .L2X   1, A4, B1
  11815964  583D9000          ||      LMBD    .L1X   1, B4, A1
  11815968  F99B9000                  CMPLTU  .L1X   A4, B4, A1
  1181596C  733D0400          ||      SUB     .S2X   B1, A1, B0
  11815970  56A2              ||      MV      .D1    A4, A5
  11815972  6306                      SHL     .S2    B4, B0, B4
  11815974  42290040          ||[B1]  ADD     .D2    B0, 1, B0
  11815978  FB991001                  CMPGTU  .L2X   B4, A4, B2
  1181597C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11815980  92080000          ||      B       .S2    loc_118159C4  ; XREF OUT: 0x118159C4:loc_118159C4
  11815984  5BA30041            [B1]  MVK     .L2    0, B2
  11815988  F3088860          ||[B2]  MV      .D2    B2, B1
  1181598C  56F0              ||      MV      .D1X   B0, A7
  1181598E  8B08              ||      BNOP    .S2    loc_118159C4, 0  ; XREF OUT: 0x118159C4:loc_118159C4
  11815990  A3291062            [B2]  SHRU    .S2    B4, 1, B4
  11815994  319B1052          ||[!B1] SUB     .D1X   A4, B4, A4
  11815998  90080000          ||      B       .S1    loc_118159C4  ; XREF OUT: 0x118159C4:loc_118159C4
  1181599C  408000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  118159A0  A3291052            [!B1] SHRU    .S2    B4, 1, B4
  118159A4  319B1062          ||[B2]  SUB     .D1X   A4, B4, A4
  118159A8  DBE80001          ||      CMPGT   .L2    7, B0, B2
  118159AC  C3E98000          ||      SUB     .D2    B0, 7, B1
  118159B0  90040000          ||      B       .S1    loc_118159C4  ; XREF OUT: 0x118159C4:loc_118159C4
  118159B4  5BA38060            [B2]  MVK     .L2    0, B1
  118159B8  79991022          ||[B0]  SUBC    .L1X   A4, B4, A4
  118159BC  C3290020          ||[B0]  SUB     .D2    B0, 1, B0
  118159C0  92000000          ||      B       .S2    loc_118159C4  ; XREF OUT: 0x118159C4:loc_118159C4
loc_118159C4:
  ; XREF IN: 0x11815980(Code_Near_Jump), 0x1181598E(Code_Near_Jump), 0x11815998(Code_Near_Jump), 0x118159B0(Code_Near_Jump), 0x118159C0(Code_Near_Jump), 0x118159D0(Code_Near_Jump)
  118159C4  79991022            [B0]  SUBC    .L1X   A4, B4, A4
  118159C8  C3290020          ||[B0]  SUB     .D2    B0, 1, B0
  118159CC  5BE08740          ||[B1]  SUB     .L2    B1, 1, B1
  118159D0  92000040          ||[B1]  B       .S2    loc_118159C4  ; XREF OUT: 0x118159C4:loc_118159C4
