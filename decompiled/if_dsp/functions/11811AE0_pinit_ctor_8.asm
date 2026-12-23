; ============================================================================
; Function: pinit_ctor_8
; Address:  0x11811AE0 - 0x11811B0C (size=44 bytes, chunks=1)
; ============================================================================

pinit_ctor_8:
  ; XREF IN: 0x1182DB78(Data_Offset)
  11811AE0  2B72BD02                  MVK     .S2    7AE4h, B5
  11811AE4  59A38001          ||      MVK     .L1    0, A3
  11811AE8  28863D02          ||      MVK     .S1    7B0Ch, A4
  11811AEC  89FD8E01                  SET     .S1    A3, 23, 29, A3
  11811AF0  EAC08802          ||      MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11817AE4:unk_11817AE4
  11811AF4  2B9A3D02                  MVK     .S2    7B34h, B4
  11811AF8  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817B0C:unk_11817B0C
  11811AFC  F4029401          ||      STW     .D2    A3, *B5
  11811B00  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817B34:unk_11817B34
  11811B04  3400              ||      STW     .D1    A3, *A4
  11811B06  3500                      STW     .D2    A3, *B4
  11811B08  62A38C00                  BNOP    .S2    B3, 5
