; ============================================================================
; Function: sub_11805544
; Address:  0x11805544 - 0x118055A8 (size=100 bytes, chunks=1)
; Callees (2):
;   -> 0x11804748 (sub_11804748) [Code_Near_Call]
;   -> 0x1180540C (sub_1180540C) [Code_Near_Call]
; ============================================================================

sub_11805544:
  ; XREF IN: 0x11816A44(Data_Offset), 0x1182B7F4(Data_Offset)
  11805544  F654BC01                  STW     .D2    B3, *B15--(8)
  11805548  282EB001                  MVK     .S1    605Ch, A3
  1180554C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181605C:unk_1181605C
  11805550  64028C02                  LDW     .D1    *A3, A5
  11805554  2A7A3602                  MVK     .S2    6CF4h, B4
  11805558  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CF4:unk_11816CF4
  1180555C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11805560  6E2C                      NOP            2
  11805562  5500                      STW     .D2    A5, *B4
  11805564  74020C02                  STW     .D1    A4, *A3
  11805568  584F1000                  AND     .L1    2, A4, A0
  1180556C  20A116C0            [A0]  BNOP    .S1    loc_1180558C, 5  ; XREF OUT: 0x1180558C:loc_1180558C
  11805570  103DFE0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11805574  28A03602                  MVK     .S1    6D40h, A4
  11805578  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816D40:unk_11816D40
  1180557C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11805580  62218201                  ADDKPC  .S2    loc_11805588, B3, 1  ; XREF OUT: 0x11805588:loc_11805588
  11805584  5AA31802                  MVK     .L2    6, B4
loc_11805588:
  ; XREF IN: 0x11805580(Code_Near_Jump)
  11805588  20A10900                  BNOP    .S1    loc_118055A4, 5  ; XREF OUT: 0x118055A4:loc_118055A4
loc_1180558C:
  ; XREF IN: 0x1180556C(Code_Near_Jump)
  1180558C  90D1FF0F                  B       .S1    sub_1180540C  ; XREF OUT: 0x1180540C:sub_1180540C
  11805590  081A9301                  EXTU    .S1    A4, 24, 26, A3
  11805594  28A03602                  MVK     .S1    6D40h, A4
  11805598  DA1F0C02                  MV      .L2X   A3, B4
  1180559C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816D40:unk_11816D40
  118055A0  62018101                  ADDKPC  .S2    loc_118055A4, B3, 0  ; XREF OUT: 0x118055A4:loc_118055A4
loc_118055A4:
  ; XREF IN: 0x11805588(Code_Near_Jump), 0x118055A0(Code_Near_Jump)
  118055A4  F771                      LDW     .D2    *++B15(8), B3
  118055A6  EFA1                      BNOP    .S2    B3, 5
