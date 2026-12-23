; ============================================================================
; Function: sub_1181352C
; Address:  0x1181352C - 0x118135A4 (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0x118130C8 (sub_11812F24) [Code_Near_Call]
; Callees (1):
;   -> 0x118135A4 (sub_118135A4) [Code_Near_Call]
; ============================================================================

sub_1181352C:
  ; XREF IN: 0x118130C8(Code_Near_Call)
  1181352C  F654BE01                  STW     .D2    B3, *B15--(48h)
  11813530  F4223E05                  STW     .D2    A10, *B15(44h)
  11813534  F4E23C05                  STW     .D2    A10, *B15(1Ch)
  11813538  F6C23C04                  STW     .D2    B8, *B15(18h)
  1181353C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11813540  F4A23C04                  STW     .D2    A8, *B15(14h)
  11813544  E59C                      STW     .D2    A10, *-B15(10h)
  11813546  65EC                      STW     .D2    A10, *-B15(0Ch)
  11813548  4672                      MV      .L1X   B4, A3
  1181354A  45AC              ||      STW     .D2    A8, *-B15(4)
  1181354C  35CC                      STW     .D2    A7, *-B15(8)
  1181354E  0784                      MV      .L2    B8, B4
  11813550  038E                      SHL     .S2    B4, 0Ch, B4
  11813552  2392                      SET     .S2    B4, 20, 20, B4
  11813554  459D                      STW     .D2    A8, *-B15(20h)
  11813556  4792                      MV      .L2X   A4, B4
  11813558  45BD                      STW     .D2    A8, *-B15(24h)
  1181355A  0795                      MV      .L2X   A10, B4
  1181355C  1020C0EF          .fphead n, l, W, BU, nobr, nosat, 1111110b
  11813560  AA008002          ||      MVK     .S2    1, B5
  11813564  1A801402                  PACK2   .L2    B4, B5, B4
  11813568  45DD                      STW     .D2    A8, *-B15(28h)
  1181356A  C791                      MV      .L2X   A3, B4
  1181356C  45FD                      STW     .D2    A8, *-B15(2Ch)
  1181356E  C672                      MV      .L1X   B5, A3
  11813570  B58D                      STW     .D2    A7, *-B15(30h)
  11813572  4783                      MV      .L2    B6, B4
  11813574  03A6                      SHL     .S2    B4, 5, B4
  11813576  C5BD                      STW     .D2    A8, *-B15(34h)
  11813578  2706                      MVK     .L2    0, B4
  1181357A  C5DD                      STW     .D2    A8, *-B15(38h)
  1181357C  000080EF          .fphead n, l, W, BU, nobr, nosat, 1111100b
  11813580  4793                      MV      .L2X   A6, B4
  11813582  C5FD                      STW     .D2    A8, *-B15(3Ch)
  11813584  370E                      ADDAW   .D2    B15, 1, B4
  11813586  CDAC                      LDW     .D2    *-B15(14h), A8
  11813588  5B02              ||      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  1181358A  370E                      ADDAW   .D2    B15, 1, B4
  1181358C  5B02                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  1181358E  CD8C              ||      LDW     .D2    *-B15(10h), A8
  11813590  E4223E05                  LDW     .D2    *B15(44h), A10
  11813594  00600000                  NOP            4
  11813598  E652BE01                  LDW     .D2    *++B15(48h), B3
  1181359C  4880E0E1          .fphead n, l, W, BU, br, nosat, 0001111b
  118135A0  6E6C                      NOP            4
  118135A2  EFA1                      BNOP    .S2    B3, 5
