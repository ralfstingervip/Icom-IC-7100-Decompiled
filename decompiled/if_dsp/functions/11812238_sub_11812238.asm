; ============================================================================
; Function: sub_11812238
; Address:  0x11812238 - 0x11812328 (size=240 bytes, chunks=1)
; Callers (5):
;   <- 0x11812120 (sub_118120D0) [Code_Near_Call]
;   <- 0x11812126 (sub_118120D0) [Code_Near_Call]
;   <- 0x1181212C (sub_118120D0) [Code_Near_Call]
;   <- 0x11812132 (sub_118120D0) [Code_Near_Call]
;   <- 0x1181213A (sub_118120D0) [Code_Near_Call]
; ============================================================================

sub_11812238:
  ; XREF IN: 0x11812120(Code_Near_Call), 0x11812126(Code_Near_Call), 0x1181212C(Code_Near_Call), 0x11812132(Code_Near_Call), 0x1181213A(Code_Near_Call)
  11812238  F78C                      SUBAW   .D2    B15, 4, B15
  1181223A  45DC                      STW     .D2    A8, *-B15(8)
  1181223C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11812240  F4223C02                  STW     .D2    A4, *B15(4)
  11812244  6E5E8102                  LDW     .D2    *B14(578h), B5  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  11812248  4DDC                      LDW     .D2    *-B15(8), A8
  1181224A  6E6C                      NOP            4
  1181224C  429C1402                  ADDAW   .D2    B5, B4, B4
  11812250  52000502                  ADDK    .S2    2560, B4
  11812254  6D10                      LDW     .D2    *B4, B6
  11812256  5DDC                      LDW     .D2    *-B15(8), A9
  11812258  6E5E0102                  LDW     .D2    *B14(578h), B4  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  1181225C  000080E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11812260  00600000                  NOP            4
  11812264  43BC1002                  ADDAW   .D2    B4, B5, B4
  11812268  CA049802          ||      CLR     .S2    B6, 0, 4, B5
  1181226C  53000502                  ADDK    .S2    2560, B4
  11812270  DA6F9402          ||      OR      .L2    3, B5, B5
  11812274  5510                      STW     .D2    B5, *B4
  11812276  4DBC                      LDW     .D2    *-B15(4), A8
  11812278  A726                      MVK     .L2    1, B5
  1181227A  6E4C                      NOP            3
  1181227C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11812280  E28C1402                  SHL     .S2    B5, B4, B4
  11812284  F6623C02                  STW     .D2    B4, *B15(0Ch)
  11812288  6C5E8101                  LDW     .D2    *B14(578h), A3  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  1181228C  00600000                  NOP            4
  11812290  50908001                  ADDK    .S1    288, A3
  11812294  76020C02                  STW     .D1    B4, *A3
  11812298  6C5E8101                  LDW     .D2    *B14(578h), A3  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  1181229C  E6623C02                  LDW     .D2    *B15(0Ch), B4
  118122A0  00400000                  NOP            3
  118122A4  50948001                  ADDK    .S1    296, A3
  118122A8  64028C01                  LDW     .D1    *A3, A3
  118122AC  6E6C                      NOP            4
  118122AE  0876                      AND     .L1X   A3, B4, A0
  118122B0  20A118D0            [!A0] BNOP    .S1    loc_118122D0, 5  ; XREF OUT: 0x118122D0:loc_118122D0
loc_118122B4:
  ; XREF IN: 0x118122CC(Code_Near_Jump)
  118122B4  6E5E0102                  LDW     .D2    *B14(578h), B4  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  118122B8  5DFC                      LDW     .D2    *-B15(0Ch), A9
  118122BA  6E4C                      NOP            3
  118122BC  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  118122C0  52940002                  ADDK    .S2    296, B4
  118122C4  4D10                      LDW     .D2    *B4, B4
  118122C6  6E6C                      NOP            4
  118122C8  7AAF1000                  AND     .L2    B5, B4, B0
  118122CC  20A1FA2F            [B0]  BNOP    .S1    loc_118122B4, 5  ; XREF OUT: 0x118122B4:loc_118122B4
loc_118122D0:
  ; XREF IN: 0x118122B0(Code_Near_Jump)
  118122D0  E6423C02                  LDW     .D2    *B15(8), B4
  118122D4  6E5E8102                  LDW     .D2    *B14(578h), B5  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  118122D8  00600000                  NOP            4
  118122DC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118122E0  429C1402                  ADDAW   .D2    B5, B4, B4
  118122E4  52000402                  ADDK    .S2    2048, B4
  118122E8  4D10                      LDW     .D2    *B4, B4
  118122EA  6E6C                      NOP            4
  118122EC  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  118122F0  5A6A1000                  CMPEQ   .L2    3, B4, B0
  118122F4  20A12020            [B0]  BNOP    .S1    loc_11812320, 5  ; XREF OUT: 0x11812320:loc_11812320
loc_118122F8:
  ; XREF IN: 0x11812318(Code_Near_Jump)
  118122F8  E6423C02                  LDW     .D2    *B15(8), B4
  118122FC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11812300  6E5E8102                  LDW     .D2    *B14(578h), B5  ; XREF OUT: 0x1182DA80:pPSC1_REGS
  11812304  429C1402                  ADDAW   .D2    B5, B4, B4
  11812308  52000402                  ADDK    .S2    2048, B4
  1181230C  E6021002                  LDW     .D2    *B4, B4
  11812310  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  11812314  5A6A1000                  CMPEQ   .L2    3, B4, B0
  11812318  20A1FC3F            [!B0] BNOP    .S1    loc_118122F8, 5  ; XREF OUT: 0x118122F8:loc_118122F8
  1181231C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11812320:
  ; XREF IN: 0x118122F4(Code_Near_Jump)
  11812320  52088007                  ADDK    .S2    16, B15
  11812324  62A38C00                  BNOP    .S2    B3, 5
