; ============================================================================
; Function: sub_11805088
; Address:  0x11805088 - 0x118050B8 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0x11804FE4 (sub_11804FE4) [Code_Near_Call]
; ============================================================================

sub_11805088:
  ; XREF IN: 0x11816C1C(Data_Offset), 0x1182B9CC(Data_Offset)
  11805088  F654BC01                  STW     .D2    B3, *B15--(8)
  1180508C  2836B002                  MVK     .S1    606Ch, A5
  11805090  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x1181606C:unk_1181606C
  11805094  64029401                  LDW     .D1    *A5, A3
  11805098  2A823602                  MVK     .S2    6D04h, B4
  1180509C  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  118050A0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816D04:unk_11816D04
  118050A4  6E2C                      NOP            2
  118050A6  3500                      STW     .D2    A3, *B4
  118050A8  D80F9401                  MV      .L1    A5, A3
  118050AC  74020C02                  STW     .D1    A4, *A3
  118050B0  5BF4                      CALLP   .S2    sub_11804FE4, B3  ; XREF OUT: 0x11804FE4:sub_11804FE4
  118050B2  F771                      LDW     .D2    *++B15(8), B3
  118050B4  6E6C                      NOP            4
  118050B6  EFA1                      BNOP    .S2    B3, 5
