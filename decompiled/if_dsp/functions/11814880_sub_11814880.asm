; ============================================================================
; Function: sub_11814880
; Address:  0x11814880 - 0x11814934 (size=180 bytes, chunks=1)
; Callers (2):
;   <- 0x11803928 (sub_11802B88) [Code_Near_Call]
;   <- 0x11814970 (sub_11814934) [Code_Near_Jump]
; Callees (1):
;   -> 0x11814984 (sub_11814934) [Code_Near_Jump]
; ============================================================================

sub_11814880:
  ; XREF IN: 0x11803928(Code_Near_Call)
  11814880  210F9003                  ABSSP   .S1    A4, A7
  11814884  230F9003          ||      ABSSP   .S2    B4, B7
  11814888  F8008002          ||      ZERO    .L1    A5
  1181488C  218E9400                  CMPEQSP .S1    A4, A5, A1
  11814890  239E9400          ||      CMPEQSP .S2X   B4, A5, B1
  11814894  01000000          ||      NOP
  11814898  01000000          ||      NOP
  1181489C  00000000          ||      NOP
  118148A0  FB3F0401                  OR      .L2X   B1, A1, B2
  118148A4  793F8444          ||[B1]  AND     .L1X   A1, B1, A9
  118148A8  29526600          ||      MVK     .S1    0FFFFCCA4h, A0
  118148AC  CA1E1003          ||      CLR     .S2    B4, 0, 30, B6
  118148B0  E9C00800                  MVKH    .S1    11810000h, A0  ; XREF OUT: 0x1181CCA4:dword_1181CCA4
  118148B4  A3FE1C00          ||      CMPLTSP .S2X   B7, A7, B0
  118148B8  01000000          ||      NOP
  118148BC  00000000          ||      NOP
  118148C0  75028044            [B1]  STW     .D1    A9, *A0
  118148C4  C91E1004          ||      CLR     .S1    A4, 0, 30, A8
  118148C8  62030C60          ||[B2]  B       .S2    B3
  118148CC  59109024            [B0]  MV      .L1X   B4, A9
  118148D0  40099034          ||[!B0] MV      .D1    A4, A9
  118148D4  59101032            [!B0] MV      .L1X   B4, A4
  118148D8  AAED0702          ||      MVK     .S2    0FDBh, B4
  118148DC  EAE41F02                  MVKH    .S2    3FC90000h, B4
  118148E0  F91F1142            [B1]  OR      .L1X   A8, B4, A4
  118148E4  A8000001          ||      MVK     .S1    1, A2
  118148E8  F8000082            [A1]  ZERO    .L1    A4
loc_118148EC:
  ; XREF IN: 0x11814970(Code_Near_Jump)
  118148EC  600F9001                  RCPSP   .S1    A4, A3
  118148F0  008E8C02                  MPYSP   .M1    A4, A3, A5
  118148F4  C2088002                  ZERO    .D2    B5
  118148F8  6A00A002                  MVKH    .S2    40000000h, B5
  118148FC  00000000                  NOP
  11814900  3AB29404                  SUBSP   .L2X   B5, A5, B9
  11814904  00400000                  NOP            3
  11814908  007EA401                  MPYSP   .M1X   A3, B9, A3
  1181490C  00400000                  NOP            3
  11814910  008E0C02                  MPYSP   .M1    A4, A3, A4
  11814914  00400000                  NOP            3
  11814918  3BB29002                  SUBSP   .L2X   B5, A4, B5
  1181491C  006EA4A1          ||[A2]  MPYSP   .M1    A3, A9, A3
  11814920  00000000                  NOP
  11814924  920C0000                  B       .S2    loc_11814984  ; XREF OUT: 0x11814984:loc_11814984
  11814928  E0058000                  ZERO    .S1    A1
  1181492C  007E1402                  MPYSP   .M1X   A3, B5, A4
  11814930  00400000                  NOP            3
