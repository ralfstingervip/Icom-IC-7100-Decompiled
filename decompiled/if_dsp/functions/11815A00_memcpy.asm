; ============================================================================
; Function: memcpy
; Address:  0x11815A00 - 0x11815AA0 (size=160 bytes, chunks=1)
; Callers (2):
;   <- 0x118154B0 (_auto_init) [Code_Near_Call]
;   <- 0x118154E8 (_auto_init) [Code_Near_Jump]
; ============================================================================

memcpy:
  ; XREF IN: 0x118154B0(Code_Near_Call), 0x118154E8(Code_Near_Jump)
  11815A00  F1291800                  AND     .D1    1, A6, A0
  11815A04  A1479800          ||      AND     .S1    2, A6, A1
  11815A08  58A30404          ||      MVK     .L1    1, A8
  11815A0C  A53690C1            [A0]  LDB     .D2    *B4++(1), A3
  11815A10  290100C4          ||[A0]  MVK     .S1    2, A8
  11815A14  D81F9004          ||      MV      .L1X   B4, A9
  11815A18  A7569082            [A1]  LDB     .D2    *B4++(2), B5
  11815A1C  250AA584          ||[A1]  LDB     .D1    *A9[A8], A9
  11815A20  A3791800          ||      SHRU    .S2X   A6, 3, B0
  11815A24  A0871801          ||      AND     .S1    4, A6, A2
  11815A28  B53710A8            [A2]  LDNW    .D2    *B4++(4), A16
  11815A2C  56A2              ||      MV      .D1    A4, A5
  11815A2E  4E14              ||      MV      .S1X   B0, A8
  11815A30  5AA38400          ||      MVK     .L2    1, B1
  11815A34  A5379023            [B0]  LDNDW   .D2    *B4++(8), A7:A6
  11815A38  A3E10320          ||[B0]  ADD     .S2    -1, B0, B0
  11815A3C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11815A40  DA680001          ||      CMPGT   .L2    3, B0, B2
  11815A44  63030C60            [B2]  B       .S2    B3
  11815A48  A7379028          ||[B0]  LDNDW   .D2    *B4++(8), B17:B16
  11815A4C  5AE00320          ||[B0]  SUB     .L2    B0, 1, B0
  11815A50  353694C1            [A0]  STB     .D1    A3, *A5++(1)
  11815A54  434080C0          ||[A0]  MVK     .D2    2, B1
  11815A58  C752              ||      MV      .L2X   A5, B2
  11815A5A  6FD8              ||      MVC     .S2    B0, ILC
  11815A5C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11815A60  37569482            [A1]  STB     .D1    B5, *A5++(2)
  11815A64  B42A8884          ||[A1]  STB     .D2    A9, *B2[B1]
  11815A68  553714A8            [A2]  STNW    .D1    A16, *A5++(4)
  11815A6C  D80F2000          ||      MV      .L1    A8, A0
  11815A70  753794C3            [A0]  STNDW   .D1    A7:A6, *A5++(8)
  11815A74  A0E103C0          ||[A0]  ADD     .S1    -1, A0, A0
  11815A78  01808300                  SPLOOP         2
  11815A7C  763794C8          ||[A0]  STNDW   .D1    B17:B16, *A5++(8)
  11815A80  A4379003                  LDNDW   .D2    *B4++(8), A7:A6
  11815A84  00400000                  NOP            3
  11815A88  00000000                  NOP
  11815A8C  01400300                  SPKERNEL        0,0
  11815A90  74379403          ||      STNDW   .D1    A7:A6, *A5++(8)
  11815A94  62A38C00                  BNOP    .S2    B3, 5
  11815A98  00000000                  NOP
  11815A9C  00000000                  NOP
