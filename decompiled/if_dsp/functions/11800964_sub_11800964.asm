; ============================================================================
; Function: sub_11800964
; Address:  0x11800964 - 0x118009A0 (size=60 bytes, chunks=1)
; ============================================================================

sub_11800964:
  11800964  28844E02                  MVK     .S1    0FFFF9D08h, A4
  11800968  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819D08:unk_11819D08
  1180096C  3C02                      LDH     .D1    *A4, A3
  1180096E  3382                      MVK     .S2    36, B4
  11800970  4192                      ADD     .L2X   B4, A4, B4
  11800972  2707                      MVK     .L2    0, B6
  11800974  A706                      MVK     .L2    0, B5
  11800976  A611                      CMPLT   .L1    0, A3, A0
  11800978  CE81              ||      MV      .S1    A3, A4
  1180097A  7A27                [!A0] BNOP    .S1    loc_1180099A, 1  ; XREF OUT: 0x1180099A:loc_1180099A
  1180097C  00A803EF          .fphead n, l, W, HU, br, nosat, 1111000b
  11800980  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  11800984  A21390C6            [A0]  MVC     .S2    A4, ILC
  11800988  D81F98C2            [A0]  MV      .L1X   B6, A5
  1180098C  6E2C                      NOP            2
  1180098E  660C                      SPLOOP         1
  11800990  D81F1402          ||      MV      .L1X   B5, A4
  11800994  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11800998  671C                      SPKERNEL        1,0
loc_1180099A:
  ; XREF IN: 0x1180097A(Code_Near_Jump)
  1180099A  EFA1                      BNOP    .S2    B3, 5
  1180099C  800000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
