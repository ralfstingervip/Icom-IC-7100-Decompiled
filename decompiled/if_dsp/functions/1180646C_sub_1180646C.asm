; ============================================================================
; Function: sub_1180646C
; Address:  0x1180646C - 0x118064A0 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0x11803F30 (sub_11803F30) [Code_Near_Call]
; ============================================================================

sub_1180646C:
  ; XREF IN: 0x1181692C(Data_Offset), 0x1182B6DC(Data_Offset)
  1180646C  F654BC01                  STW     .D2    B3, *B15--(8)
  11806470  280EB001                  MVK     .S1    601Ch, A3
  11806474  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181601C:unk_1181601C
  11806478  64028C02                  LDW     .D1    *A3, A5
  1180647C  2A5A3602                  MVK     .S2    6CB4h, B4
  11806480  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CB4:unk_11816CB4
  11806484  6E2C                      NOP            2
  11806486  5500                      STW     .D2    A5, *B4
  11806488  74020C02                  STW     .D1    A4, *A3
  1180648C  E886                      CMPEQ   .L1    A4, A5, A0
  1180648E  2AA3                [A0]  BNOP    .S1    loc_11806498, 5  ; XREF OUT: 0x11806498:loc_11806498
  11806490  1056FB0F                  B       .S1    sub_11803F30  ; XREF OUT: 0x11803F30:sub_11803F30
  11806494  62818601                  ADDKPC  .S2    loc_11806498, B3, 4  ; XREF OUT: 0x11806498:loc_11806498
loc_11806498:
  ; XREF IN: 0x1180648E(Code_Near_Jump), 0x11806494(Code_Near_Jump)
  11806498  F771                      LDW     .D2    *++B15(8), B3
  1180649A  EFA1                      BNOP    .S2    B3, 5
  1180649C  008050E9          .fphead p, l, W, BU, br, nosat, 1001010b
