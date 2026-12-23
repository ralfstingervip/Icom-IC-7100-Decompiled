; ============================================================================
; Function: sub_11811BA8
; Address:  0x11811BA8 - 0x11811C2C (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FE0 (dsp_init) [Code_Near_Call]
; Callees (2):
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
;   -> 0x11811CE8 (sub_11811C2C) [Code_Near_Jump]
; ============================================================================

sub_11811BA8:
  ; XREF IN: 0x11811FE0(Code_Near_Call)
  11811BA8  F727                      STW     .D2    A15, *B15--(8)
  11811BAA  F731                      STW     .D2    B3, *B15--(8)
  11811BAC  7727                      STW     .D2    A14, *B15--(8)
  11811BAE  7786                      STDW    .D2    A13:A12, *B15--(8)
  11811BB0  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  11811BB4  2A203E02                  MVK     .S2    7C40h, B4
  11811BB8  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817C40:unk_11817C40
  11811BBC  0100E0E1          .fphead n, l, W, BU, nobr, nosat, 0001111b
  11811BC0  5AA38002          ||      MVK     .L2    0, B5
  11811BC4  6BC0DF02                  MVKH    .S2    0BF800000h, B5
  11811BC8  58A38007          ||      MVK     .L1    0, A15
  11811BCC  41000006                  MVK     .D1    0, A12
  11811BD0  6990A007          ||      MVKH    .S1    41200000h, A15
  11811BD4  4656              ||      MV      .L1X   B4, A10
  11811BD6  C676                      MV      .L1X   B5, A11
  11811BD8  68205E06          ||      MVKH    .S1    0BC400000h, A12
  11811BDC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811BE0  59A38006                  MVK     .L1    0, A13
  11811BE4  28800007          ||      MVK     .S1    100h, A14
  11811BE8  3809B401                  INTSPU  .L1    A13, A3
  11811BEC  8687                      MV      .L1    A15, A4
  11811BEE  6E2C                      NOP            2
  11811BF0  008E8D01                  MPYSP   .M1    A12, A3, A3
  11811BF4  00400000                  NOP            3
  11811BF8  19628D01                  ADDSP   .L1    A11, A3, A3
  11811BFC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11811C00  10A00600          ||      B       .S1    sub_11815100  ; XREF OUT: 0x11815100:sub_11815100
  11811C04  62618301                  ADDKPC  .S2    loc_11811C0C, B3, 3  ; XREF OUT: 0x11811C0C:loc_11811C0C
  11811C08  DA1F0C02                  MV      .L2X   A3, B4
loc_11811C0C:
  ; XREF IN: 0x11811C04(Code_Near_Jump)
  11811C0C  74362802                  STW     .D1    A4, *A10++(4)
  11811C10  5820B406                  ADD     .L1    1, A13, A13
  11811C14  F8AB3900                  CMPLTU  .L1    A13, A14, A0
  11811C18  2ABD                [A0]  BNOP    .S1    loc_11811CE8, 5  ; XREF OUT: 0x11811CE8:loc_11811CE8
  11811C1A  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11811C1C  008000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  11811C20  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11811C22  7767                      LDW     .D2    *++B15(8), A14
  11811C24  F771                      LDW     .D2    *++B15(8), B3
  11811C26  F767                      LDW     .D2    *++B15(8), A15
  11811C28  6E4C                      NOP            3
  11811C2A  EFA1                      BNOP    .S2    B3, 5
