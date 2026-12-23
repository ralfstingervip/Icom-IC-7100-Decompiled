; ============================================================================
; Function: sub_11806394
; Address:  0x11806394 - 0x118063F0 (size=92 bytes, chunks=1)
; ============================================================================

sub_11806394:
  ; XREF IN: 0x118169A0(Data_Offset), 0x1182B750(Data_Offset)
  11806394  2A163002                  MVK     .S2    602Ch, B4
  11806398  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181602C:unk_1181602C
  1180639C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118063A0  E6029002                  LDW     .D2    *B4, B5
  118063A4  2A623603                  MVK     .S2    6CC4h, B6
  118063A8  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816CC4:unk_11816CC4
  118063AC  6E2C                      NOP            2
  118063AE  5511                      STW     .D2    B5, *B6
  118063B0  F4021002                  STW     .D2    A4, *B4
  118063B4  08189101                  EXTU    .S1    A4, 8, 24, A3
  118063B8  39098C01                  INTSPU  .L1    A3, A3
  118063BC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118063C0  08181202          ||      EXTU    .S1    A4, 16, 24, A4
  118063C4  38091002                  INTSPU  .L1    A4, A4
  118063C8  AA404002                  MVK     .S2    0FFFF8081h, B4
  118063CC  6AC01D02                  MVKH    .S2    3B800000h, B4
  118063D0  2A3CB102                  MVK     .S2    6278h, B5
  118063D4  019E9001                  MPYSP   .M1X   A4, B4, A3
  118063D8  029E0C02          ||      MPYSP   .M2X   B4, A3, B4
  118063DC  283A3102                  MVK     .S1    6274h, A4
  118063E0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816274:unk_11816274
  118063E4  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816278:unk_11816278
  118063E8  C510                      STW     .D2    B4, *B5
  118063EA  3400              ||      STW     .D1    A3, *A4
  118063EC  62A38C00                  BNOP    .S2    B3, 5
