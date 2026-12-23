; ============================================================================
; Function: sub_118059CC
; Address:  0x118059CC - 0x118059F4 (size=40 bytes, chunks=1)
; ============================================================================

sub_118059CC:
  ; XREF IN: 0x118169CC(Data_Offset), 0x1182B77C(Data_Offset)
  118059CC  2824B002                  MVK     .S1    6048h, A5
  118059D0  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816048:unk_11816048
  118059D4  64029401                  LDW     .D1    *A5, A3
  118059D8  2A703602                  MVK     .S2    6CE0h, B4
  118059DC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118059E0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CE0:unk_11816CE0
  118059E4  6E2C                      NOP            2
  118059E6  3500                      STW     .D2    A3, *B4
  118059E8  D80F9401                  MV      .L1    A5, A3
  118059EC  74020C02                  STW     .D1    A4, *A3
  118059F0  62A38C00                  BNOP    .S2    B3, 5
