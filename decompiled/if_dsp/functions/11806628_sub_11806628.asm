; ============================================================================
; Function: sub_11806628
; Address:  0x11806628 - 0x11806760 (size=312 bytes, chunks=1)
; Callers (15):
;   <- 0x11806788 (sub_11806760) [Code_Near_Call]
;   <- 0x11806EB4 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11806F00 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11806F48 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11806F90 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11806FD8 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11807020 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11807068 (sub_11806DCC) [Code_Near_Call]
;   <- 0x118070B0 (sub_11806DCC) [Code_Near_Call]
;   <- 0x118070F8 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11807140 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11807190 (sub_11806DCC) [Code_Near_Call]
;   <- 0x118071E0 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11807228 (sub_11806DCC) [Code_Near_Call]
;   <- 0x11811F50 (sub_11811C2C) [Code_Near_Call]
; Callees (2):
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
; ============================================================================

sub_11806628:
  ; XREF IN: 0x11806788(Code_Near_Call), 0x11806EB4(Code_Near_Call), 0x11806F00(Code_Near_Call), 0x11806F48(Code_Near_Call), 0x11806F90(Code_Near_Call), 0x11806FD8(Code_Near_Call), 0x11807020(Code_Near_Call), 0x11807068(Code_Near_Call), ... (+7)
  11806628  F654BC01                  STW     .D2    B3, *B15--(8)
  1180662C  280AB001                  MVK     .S1    6014h, A3
  11806630  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816014:unk_11816014
  11806634  64028C02                  LDW     .D1    *A3, A5
  11806638  08189601                  EXTU    .S1    A5, 16, 24, A3
  1180663C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11806640  7C268001                  STW     .D2    A3, *B14(98h)  ; XREF OUT: 0x1182D5A0:dword_1182D5A0
  11806644  5AA30002                  MVK     .L2    0, B4
  11806648  8AFE1202                  SET     .S2    B4, 23, 30, B4
  1180664C  A0EC0E02                  SHL     .S1    A3, 17h, A4
  11806650  F8921002                  SUB     .L1X   B4, A4, A4
  11806654  38091002                  INTSPU  .L1    A4, A4
  11806658  58A30003                  MVK     .L1    0, A6
  1180665C  889D1B03                  SET     .S1    A6, 28, 29, A6
  11806660  00000000                  NOP
  11806664  00CE1002                  MPYSP   .M1    A6, A4, A4
  11806668  00400000                  NOP            3
  1180666C  7C270002                  STW     .D2    A4, *B14(9Ch)  ; XREF OUT: 0x1182D5A4:dword_1182D5A4
  11806670  A8666603                  MVK     .S1    0FFFFCCCDh, A6
  11806674  68E61E03                  MVKH    .S1    3DCC0000h, A6
  11806678  00CE1003                  MPYSP   .M1    A6, A4, A6
  1180667C  00400000                  NOP            3
  11806680  7C070003                  STW     .D2    A6, *B14(1Ch)  ; XREF OUT: 0x1182D524:dword_1182D524
  11806684  AA1E0502                  MVK     .S2    0A3Dh, B4
  11806688  EA2B1F02                  MVKH    .S2    3E570000h, B4
  1180668C  00000000                  NOP
  11806690  38921002                  SUBSP   .L1X   A4, B4, A4
  11806694  00400000                  NOP            3
  11806698  7C250002                  STW     .D2    A4, *B14(94h)  ; XREF OUT: 0x1182D59C:dword_1182D59C
  1180669C  58A30003                  MVK     .L1    0, A6
  118066A0  A08E1800                  CMPLTSP .S1    A4, A6, A0
  118066A4  2A3333D2            [!A0] MVK     .S2    6666h, B4
  118066A8  6A931FD2            [!A0] MVKH    .S2    3F260000h, B4
  118066AC  029E10D2            [!A0] MPYSP   .M2X   B4, A4, B4
  118066B0  00400000                  NOP            3
  118066B4  7E0600D2            [!A0] STW     .D2    B4, *B14(18h)  ; XREF OUT: 0x1182D520:dword_1182D520
  118066B8  DA1F18C2            [A0]  MV      .L2X   A6, B4
  118066BC  7E0600C2            [A0]  STW     .D2    B4, *B14(18h)  ; XREF OUT: 0x1182D520:dword_1182D520
  118066C0  28100F02                  MVK     .S1    1E20h, A4
  118066C4  089C9702                  EXTU    .S1    A5, 28, 28, A5
  118066C8  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11821E20:flt_11821E20
  118066CC  64AB1002                  LDDW    .D1    *A4[A5], A5:A4
  118066D0  2A543002                  MVK     .S2    60A8h, B4
  118066D4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118160A8:unk_118160A8
  118066D8  6E2C                      NOP            2
  118066DA  4500                      STDW    .D2    A5:A4, *B4
  118066DC  000004E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000000b
  118066E0  38098C01                  INTSPU  .L1    A3, A3
  118066E4  2A00A002                  MVK     .S2    4000h, B5
  118066E8  EA32A002                  MVKH    .S2    40650000h, B5
  118066EC  DA1F1802                  MV      .L2X   A6, B4
  118066F0  A0000C02                  SPDP    .S1    A3, A5:A4
  118066F4  00200000                  NOP            2
  118066F8  BA931003                  SUBDP   .L2X   A5:A4, B5:B4, B7:B6
  118066FC  2A0C8C02                  MVK     .S2    1818h, B5
  11806700  2A0C0C02                  MVK     .S2    1818h, B4
  11806704  6ABC9F02                  MVKH    .S2    3F780000h, B5
  11806708  6A0C0C02                  MVKH    .S2    18180000h, B4
  1180670C  58A30002                  MVK     .L1    0, A4
  11806710  68902002                  MVKH    .S1    41200000h, A4
  11806714  3AC11C03                  DPSP    .L2    B7:B6, B6
  11806718  00400000                  NOP            3
  1180671C  B2C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  11806720  00A00000                  NOP            6
  11806724  133C1D10                  CALLP   .S2    sub_11815100, B3  ; XREF OUT: 0x11815100:sub_11815100
  11806728  3A811402          ||      DPSP    .L2    B5:B4, B4
  1180672C  58A38001                  MVK     .L1    0, A3
  11806730  68A4A201                  MVKH    .S1    45480000h, A3
  11806734  006E9001                  MPYSP   .M1    A3, A4, A3
  11806738  00400000                  NOP            3
  1180673C  7C0C8001                  STW     .D2    A3, *B14(30h)  ; XREF OUT: 0x1182D538:dword_1182D538
  11806740  5AA30002                  MVK     .L2    0, B4
  11806744  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11806748  6E0C                      NOP
  1180674A  4692                      MV      .L1X   B4, A4
  1180674C  13D41E10          ||      CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11806750  DA1F0C02          ||      MV      .L2X   A3, B4
  11806754  7C0D0002                  STW     .D2    A4, *B14(34h)  ; XREF OUT: 0x1182D53C:dword_1182D53C
  11806758  F771                      LDW     .D2    *++B15(8), B3
  1180675A  EFA1                      BNOP    .S2    B3, 5
  1180675C  200090E8          .fphead p, l, W, BU, nobr, nosat, 1000100b
