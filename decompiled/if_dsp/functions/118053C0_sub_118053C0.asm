; ============================================================================
; Function: sub_118053C0
; Address:  0x118053C0 - 0x118053E8 (size=40 bytes, chunks=1)
; ============================================================================

sub_118053C0:
  ; XREF IN: 0x11816A9C(Data_Offset), 0x1182B84C(Data_Offset)
  118053C0  2832B002                  MVK     .S1    6064h, A5
  118053C4  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816064:unk_11816064
  118053C8  64029401                  LDW     .D1    *A5, A3
  118053CC  2A7E3602                  MVK     .S2    6CFCh, B4
  118053D0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CFC:unk_11816CFC
  118053D4  6E2C                      NOP            2
  118053D6  3500                      STW     .D2    A3, *B4
  118053D8  D80F9401                  MV      .L1    A5, A3
  118053DC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118053E0  74020C02                  STW     .D1    A4, *A3
  118053E4  62A38C00                  BNOP    .S2    B3, 5
