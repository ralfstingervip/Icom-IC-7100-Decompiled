; ============================================================================
; Function: pinit_ctor_3
; Address:  0x118118D0 - 0x118118F4 (size=36 bytes, chunks=1)
; ============================================================================

pinit_ctor_3:
  ; XREF IN: 0x1182DB64(Data_Offset)
  118118D0  59A38001                  MVK     .L1    0, A3
  118118D4  28BE4202          ||      MVK     .S1    0FFFF857Ch, A4
  118118D8  88FD8E01                  SET     .S1    A3, 23, 29, A3
  118118DC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118118E0  2BD24202                  MVK     .S2    0FFFF85A4h, B4
  118118E4  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181857C:unk_1181857C
  118118E8  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185A4:unk_118185A4
  118118EC  3400              ||      STW     .D1    A3, *A4
  118118EE  3500                      STW     .D2    A3, *B4
  118118F0  62A38C00                  BNOP    .S2    B3, 5
