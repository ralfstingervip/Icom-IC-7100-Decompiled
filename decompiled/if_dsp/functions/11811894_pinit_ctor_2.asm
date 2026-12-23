; ============================================================================
; Function: pinit_ctor_2
; Address:  0x11811894 - 0x118118D0 (size=60 bytes, chunks=1)
; ============================================================================

pinit_ctor_2:
  ; XREF IN: 0x1182DB60(Data_Offset)
  11811894  59A38001                  MVK     .L1    0, A3
  11811898  28B64B02          ||      MVK     .S1    0FFFF976Ch, A4
  1181189C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118118A0  88FD8E01                  SET     .S1    A3, 23, 29, A3
  118118A4  2BCACB02                  MVK     .S2    0FFFF9794h, B5
  118118A8  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181976C:unk_1181976C
  118118AC  29DECB02                  MVK     .S1    0FFFF97BCh, A5
  118118B0  EBC08802          ||      MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11819794:unk_11819794
  118118B4  3400              ||      STW     .D1    A3, *A4
  118118B6  B500                      STW     .D2    A3, *B5
  118118B8  E9C08802          ||      MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118197BC:unk_118197BC
  118118BC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118118C0  2AF24B02          ||      MVK     .S2    0FFFF97E4h, B4
  118118C4  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118197E4:unk_118197E4
  118118C8  B400              ||      STW     .D1    A3, *A5
  118118CA  3500                      STW     .D2    A3, *B4
  118118CC  62A38C00                  BNOP    .S2    B3, 5
