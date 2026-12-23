; ============================================================================
; Function: sub_11805CA0
; Address:  0x11805CA0 - 0x11805CC8 (size=40 bytes, chunks=1)
; ============================================================================

sub_11805CA0:
  ; XREF IN: 0x118169C0(Data_Offset), 0x1182B770(Data_Offset)
  11805CA0  281EB002                  MVK     .S1    603Ch, A5
  11805CA4  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x1181603C:unk_1181603C
  11805CA8  64029401                  LDW     .D1    *A5, A3
  11805CAC  2A6A3602                  MVK     .S2    6CD4h, B4
  11805CB0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CD4:unk_11816CD4
  11805CB4  6E2C                      NOP            2
  11805CB6  3500                      STW     .D2    A3, *B4
  11805CB8  D80F9401                  MV      .L1    A5, A3
  11805CBC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11805CC0  74020C02                  STW     .D1    A4, *A3
  11805CC4  62A38C00                  BNOP    .S2    B3, 5
