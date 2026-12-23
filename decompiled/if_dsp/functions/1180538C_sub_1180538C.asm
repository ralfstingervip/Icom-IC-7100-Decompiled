; ============================================================================
; Function: sub_1180538C
; Address:  0x1180538C - 0x118053C0 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0x118052B0 (sub_118052B0) [Code_Near_Call]
; ============================================================================

sub_1180538C:
  ; XREF IN: 0x11816B18(Data_Offset), 0x11816B1C(Data_Offset), 0x11816B20(Data_Offset), 0x11816B24(Data_Offset), 0x11816B28(Data_Offset), 0x11816B2C(Data_Offset), 0x11816B30(Data_Offset), 0x11816B34(Data_Offset), ... (+24)
  1180538C  F654BC01                  STW     .D2    B3, *B15--(8)
  11805390  2838B002                  MVK     .S1    6070h, A5
  11805394  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816070:unk_11816070
  11805398  64029401                  LDW     .D1    *A5, A3
  1180539C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118053A0  2A843602                  MVK     .S2    6D08h, B4
  118053A4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816D08:unk_11816D08
  118053A8  6E2C                      NOP            2
  118053AA  3500                      STW     .D2    A3, *B4
  118053AC  D80F9401                  MV      .L1    A5, A3
  118053B0  74020C02                  STW     .D1    A4, *A3
  118053B4  1BF1                      CALLP   .S2    sub_118052B0, B3  ; XREF OUT: 0x118052B0:sub_118052B0
  118053B6  F771                      LDW     .D2    *++B15(8), B3
  118053B8  6E6C                      NOP            4
  118053BA  EFA1                      BNOP    .S2    B3, 5
  118053BC  008080EC          .fphead n, l, W, BU, br, nosat, 1100100b
