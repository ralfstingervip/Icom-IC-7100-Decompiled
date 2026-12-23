; ============================================================================
; Function: pinit_ctor_6
; Address:  0x118119E0 - 0x11811A0C (size=44 bytes, chunks=1)
; ============================================================================

pinit_ctor_6:
  ; XREF IN: 0x1182DB70(Data_Offset)
  118119E0  2B884502                  MVK     .S2    0FFFF8B10h, B4
  118119E4  A84DE401          ||      MVK     .S1    0FFFFC89Bh, A3
  118119E8  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818B10:unk_11818B10
  118119EC  68819E01          ||      MVKH    .S1    3D020000h, A3
  118119F0  F4029001                  STW     .D2    A3, *B4
  118119F4  2B025D02                  MVK     .S2    0FFFFBA04h, B4
  118119F8  2898C501          ||      MVK     .S1    0FFFF8B30h, A3
  118119FC  E9C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818B30:unk_11818B30
  11811A00  EA531E02          ||      MVKH    .S2    3CA70000h, B4
  11811A04  76020C02                  STW     .D1    B4, *A3
  11811A08  62A38C00                  BNOP    .S2    B3, 5
