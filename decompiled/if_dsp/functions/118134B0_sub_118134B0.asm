; ============================================================================
; Function: sub_118134B0
; Address:  0x118134B0 - 0x1181352C (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0x11813098 (sub_11812F24) [Code_Near_Call]
; Callees (1):
;   -> 0x118135A4 (sub_118135A4) [Code_Near_Call]
; ============================================================================

sub_118134B0:
  ; XREF IN: 0x11813098(Code_Near_Call)
  118134B0  F654BE01                  STW     .D2    B3, *B15--(48h)
  118134B4  F4223E05                  STW     .D2    A10, *B15(44h)
  118134B8  F4223C02                  STW     .D2    A4, *B15(4)
  118134BC  020020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  118134C0  F4E23C05                  STW     .D2    A10, *B15(1Ch)
  118134C4  F4A23C04                  STW     .D2    A8, *B15(14h)
  118134C8  E59C                      STW     .D2    A10, *-B15(10h)
  118134CA  4672                      MV      .L1X   B4, A3
  118134CC  65EC              ||      STW     .D2    A10, *-B15(0Ch)
  118134CE  0694                      MV      .L1X   B8, A4
  118134D0  35CC              ||      STW     .D2    A7, *-B15(8)
  118134D2  C5CC                      STW     .D2    A8, *-B15(18h)
  118134D4  0784                      MV      .L2    B8, B4
  118134D6  038E                      SHL     .S2    B4, 0Ch, B4
  118134D8  2392                      SET     .S2    B4, 20, 20, B4
  118134DA  459D                      STW     .D2    A8, *-B15(20h)
  118134DC  A00080EF          .fphead n, l, W, BU, nobr, nosat, 1111100b
  118134E0  4DBC                      LDW     .D2    *-B15(4), A8
  118134E2  45BD                      STW     .D2    A8, *-B15(24h)
  118134E4  0795                      MV      .L2X   A10, B4
  118134E6  9322              ||      MVK     .S2    1, B5
  118134E8  1A801402                  PACK2   .L2    B4, B5, B4
  118134EC  45DD                      STW     .D2    A8, *-B15(28h)
  118134EE  C791                      MV      .L2X   A3, B4
  118134F0  45FD                      STW     .D2    A8, *-B15(2Ch)
  118134F2  2706                      MVK     .L2    0, B4
  118134F4  2312                      SET     .S2    B4, 16, 16, B4
  118134F6  C59D                      STW     .D2    A8, *-B15(30h)
  118134F8  4783                      MV      .L2    B6, B4
  118134FA  03A6                      SHL     .S2    B4, 5, B4
  118134FC  040070EF          .fphead p, l, W, BU, nobr, nosat, 1111011b
  11813500  C5BD                      STW     .D2    A8, *-B15(34h)
  11813502  A605                      MVK     .L1    0, A3
  11813504  B5CD                      STW     .D2    A7, *-B15(38h)
  11813506  4793                      MV      .L2X   A6, B4
  11813508  C5FD                      STW     .D2    A8, *-B15(3Ch)
  1181350A  370E                      ADDAW   .D2    B15, 1, B4
  1181350C  5B0A                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  1181350E  CDAC              ||      LDW     .D2    *-B15(14h), A8
  11813510  370E                      ADDAW   .D2    B15, 1, B4
  11813512  5B0A                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  11813514  E4823C02          ||      LDW     .D2    *B15(10h), A4
  11813518  E4223E05                  LDW     .D2    *B15(44h), A10
  1181351C  4082E0E3          .fphead n, l, W, BU, br, nosat, 0011111b
  11813520  00600000                  NOP            4
  11813524  E652BE01                  LDW     .D2    *++B15(48h), B3
  11813528  6E6C                      NOP            4
  1181352A  EFA1                      BNOP    .S2    B3, 5
