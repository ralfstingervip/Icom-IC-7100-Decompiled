; ============================================================================
; Function: sub_11809470
; Address:  0x11809470 - 0x118094A4 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0x11815F20 (sub_11815F20) [Code_Near_Call]
; ============================================================================

sub_11809470:
  ; XREF IN: 0x11816888(Data_Offset), 0x11816894(Data_Offset), 0x11819AD0(Data_Offset), 0x1182B610(Data_Offset), 0x1182B628(Data_Offset), 0x1182CE70(Data_Offset)
  11809470  F731                      STW     .D2    B3, *B15--(8)
  11809472  1302                      MVK     .S2    0, B4
  11809474  5B2F9002          ||      AND     .L2    1, B4, B5
  11809478  4602              ||      MV      .L1    A4, A0
  1180947A  6F6A                [!A0] MVK     .S2    1, B4
  1180947C  002210EB          .fphead p, l, W, BU, nobr, nosat, 1011000b
  11809480  5A0A9402          ||      CMPEQ   .L2    0, B5, B5
  11809484  FAAF1000                  OR      .L2    B5, B4, B0
  11809488  21A11020            [B0]  BNOP    .S1    loc_118094A0, 5  ; XREF OUT: 0x118094A0:loc_118094A0
  1180948C  E652BC21          ||[B0]  LDW     .D2    *++B15(8), B3
  11809490  10541900                  B       .S1    sub_11815F20  ; XREF OUT: 0x11815F20:sub_11815F20
  11809494  62818601                  ADDKPC  .S2    loc_11809498, B3, 4  ; XREF OUT: 0x11809498:loc_11809498
loc_11809498:
  ; XREF IN: 0x11809494(Code_Near_Jump)
  11809498  F771                      LDW     .D2    *++B15(8), B3
  1180949A  6E6C                      NOP            4
  1180949C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_118094A0:
  ; XREF IN: 0x11809488(Code_Near_Jump)
  118094A0  62A38C00                  BNOP    .S2    B3, 5
