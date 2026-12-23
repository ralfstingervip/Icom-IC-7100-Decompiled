; ============================================================================
; Function: sub_1180D994
; Address:  0x1180D994 - 0x1180DAC0 (size=300 bytes, chunks=1)
; Callers (1):
;   <- 0x1180E880 (sub_1180DAC0) [Code_Near_Call]
; Callees (3):
;   -> 0x11800AEC (sub_11800AEC) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x1180D86C (sub_1180D86C) [Code_Near_Call]
; ============================================================================

sub_1180D994:
  ; XREF IN: 0x1180E880(Code_Near_Call)
  1180D994  7735                      STW     .D2    B10, *B15--(8)
  1180D996  F731                      STW     .D2    B3, *B15--(8)
  1180D998  7725                      STW     .D2    A10, *B15--(8)
  1180D99A  4746                      MV      .L2    B4, B10
  1180D99C  002080EF          .fphead n, l, W, BU, nobr, nosat, 1111100b
  1180D9A0  D80F1005          ||      MV      .L1    A4, A10
  1180D9A4  28003002                  MVK     .S1    6000h, A4
  1180D9A8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816000:unk_11816000
  1180D9AC  64229001                  LDW     .D1    *A4(4), A3
  1180D9B0  2A48C502                  MVK     .S2    0FFFF8A90h, B5
  1180D9B4  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11818A90:unk_11818A90
  1180D9B8  CD10                      LDW     .D2    *B5, B4
  1180D9BA  6E0C                      NOP
  1180D9BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180D9C0  580F0D00                  AND     .L1    8, A3, A0
  1180D9C4  2AD3                [A0]  BNOP    .S1    loc_1180DA58, 5  ; XREF OUT: 0x1180DA58:loc_1180DA58
  1180D9C6  4C28                      LDW     .D1    *A4(24h), A4
  1180D9C8  28424503          ||      MVK     .S1    0FFFF8A84h, A6
  1180D9CC  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818A84:unk_11818A84
  1180D9D0  64029801                  LDW     .D1    *A6, A3
  1180D9D4  5880980F                  ADD     .L1    4, A6, A31
  1180D9D8  00200000                  NOP            2
  1180D9DC  088040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  1180D9E0  081C9302                  EXTU    .S1    A4, 24, 28, A5
  1180D9E4  786A1400                  CMPEQ   .L1    A3, A5, A0
  1180D9E8  6402FCC3            [A0]  LDW     .D1    *A31, A7
  1180D9EC  58EF9101                  AND     .L1    15, A4, A3
  1180D9F0  6E4C                      NOP            3
  1180D9F2  7648                [!A0] MVK     .D1    0, A0
  1180D9F4  79EA0CC0          ||[A0]  CMPEQ   .L1    A7, A3, A0
  1180D9F8  A0E791D1          ||[!A0] AND     .S1    15, A4, A3
  1180D9FC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180DA00  20A10AC0            [A0]  BNOP    .S1    loc_1180DA14, 5  ; XREF OUT: 0x1180DA14:loc_1180DA14
  1180DA04  5401                      STW     .D1    A5, *A6
  1180DA06  3421                      STW     .D1    A3, *A6(4)
  1180DA08  901DE60F                  B       .S1    sub_11800AEC  ; XREF OUT: 0x11800AEC:sub_11800AEC
  1180DA0C  62618501                  ADDKPC  .S2    loc_1180DA14, B3, 3  ; XREF OUT: 0x1180DA14:loc_1180DA14
  1180DA10  4793                      MV      .L2X   A6, B4
  1180DA12  0685              ||      MV      .L1    A10, A4
loc_1180DA14:
  ; XREF IN: 0x1180DA00(Code_Near_Jump), 0x1180DA0C(Code_Near_Jump)
  1180DA14  6422A901                  LDW     .D1    *A10(24h), A3
  1180DA18  58A30002                  MVK     .L1    0, A4
  1180DA1C  000140E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  1180DA20  68642102                  MVKH    .S1    42C80000h, A4
  1180DA24  6E2C                      NOP            2
  1180DA26  B005                      ADD     .L1    8, A3, A3
  1180DA28  64028C02                  LDW     .D1    *A3, A5
  1180DA2C  60AE1000                  CMPGTSP .S1    A5, A4, A0
  1180DA30  58A300C2            [A0]  MVK     .L1    0, A4
  1180DA34  74020CC2            [A0]  STW     .D1    A4, *A3
  1180DA38  6422A9C1            [A0]  LDW     .D1    *A10(24h), A3
  1180DA3C  000050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  1180DA40  74620CC2            [A0]  STW     .D1    A4, *A3(0Ch)
  1180DA44  90BDE50F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180DA48  D80F2802                  MV      .L1    A10, A4
  1180DA4C  62418501                  ADDKPC  .S2    loc_1180DA54, B3, 2  ; XREF OUT: 0x1180DA54:loc_1180DA54
  1180DA50  DA0F2802                  MV      .L2    B10, B4
loc_1180DA54:
  ; XREF IN: 0x1180DA4C(Code_Near_Jump)
  1180DA54  20A11C00                  BNOP    .S1    loc_1180DAB0, 5  ; XREF OUT: 0x1180DAB0:loc_1180DAB0
loc_1180DA58:
  ; XREF IN: 0x1180D9C4(Code_Near_Jump)
  1180DA58  C05E9101                  ADDAD   .D1    A4, 0Ah, A3
  1180DA5C  64020C02                  LDW     .D1    *A3, A4
  1180DA60  00600000                  NOP            4
  1180DA64  08DB9202                  EXTU    .S1    A4, 22, 27, A5
  1180DA68  087B9301                  EXTU    .S1    A4, 27, 27, A3
  1180DA6C  A3811702                  ADD     .S2    -4, B5, B4
  1180DA70  7A9A1400          ||      CMPEQ   .L2X   B4, A5, B0
  1180DA74  E6029022            [B0]  LDW     .D2    *B4, B5
  1180DA78  6E6C                      NOP            4
  1180DA7A  6FC8                [!B0] MVK     .S2    0, B0
  1180DA7C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180DA80  7BBA0C20          ||[B0]  CMPEQ   .L2X   B5, A3, B0
  1180DA84  087B9331          ||[!B0] EXTU    .S1    A4, 27, 27, A3
  1180DA88  20A11020            [B0]  BNOP    .S1    loc_1180DAA0, 5  ; XREF OUT: 0x1180DAA0:loc_1180DAA0
  1180DA8C  5520                      STW     .D2    A5, *B4(4)
  1180DA8E  3500                      STW     .D2    A3, *B4
  1180DA90  90BDFF0F                  B       .S1    sub_1180D86C  ; XREF OUT: 0x1180D86C:sub_1180D86C
  1180DA94  62618801                  ADDKPC  .S2    loc_1180DAA0, B3, 3  ; XREF OUT: 0x1180DAA0:loc_1180DAA0
  1180DA98  C0BE2802                  ADDAD   .D1    A10, 5, A4
  1180DA9C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_1180DAA0:
  ; XREF IN: 0x1180DA88(Code_Near_Jump), 0x1180DA94(Code_Near_Jump)
  1180DAA0  90B1E50F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180DAA4  62618401                  ADDKPC  .S2    loc_1180DAB0, B3, 3  ; XREF OUT: 0x1180DAB0:loc_1180DAB0
  1180DAA8  C1BE2802                  ADDAD   .D1    A10, 5, A4
  1180DAAC  DA0F2802          ||      MV      .L2    B10, B4
loc_1180DAB0:
  ; XREF IN: 0x1180DA54(Code_Near_Jump), 0x1180DAA4(Code_Near_Jump)
  1180DAB0  7765                      LDW     .D2    *++B15(8), A10
  1180DAB2  F771                      LDW     .D2    *++B15(8), B3
  1180DAB4  7775                      LDW     .D2    *++B15(8), B10
  1180DAB6  6E4C                      NOP            3
  1180DAB8  62A38C00                  BNOP    .S2    B3, 5
  1180DABC  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
