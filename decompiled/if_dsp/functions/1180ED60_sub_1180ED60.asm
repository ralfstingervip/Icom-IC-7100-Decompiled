; ============================================================================
; Function: sub_1180ED60
; Address:  0x1180ED60 - 0x1180EE3C (size=220 bytes, chunks=1)
; ============================================================================

sub_1180ED60:
  1180ED60  2800B001                  MVK     .S1    6000h, A3
  1180ED64  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180ED68  64028C01                  LDW     .D1    *A3, A3
  1180ED6C  6E670002                  LDW     .D2    *B14(19Ch), B4  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180ED70  6E660003                  LDW     .D2    *B14(198h), B6  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180ED74  6E2C                      NOP            2
  1180ED76  82B1                      EXTU    .S1    A3, 21, 31, A0
  1180ED78  20A13AC0            [A0]  BNOP    .S1    loc_1180EDD4, 5  ; XREF OUT: 0x1180EDD4:loc_1180EDD4
  1180ED7C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180ED80  AA955202                  MVK     .S2    0FFFFA52Bh, B4
  1180ED84  2ADBB402                  MVK     .S2    69B6h, B5
  1180ED88  6ADB0402                  MVKH    .S2    9B60000h, B4
  1180ED8C  6AF59F02                  MVKH    .S2    3FEA0000h, B5
  1180ED90  B2C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  1180ED94  00A00000                  NOP            6
  1180ED98  3A811402                  DPSP    .L2    B5:B4, B4
  1180ED9C  A8962103                  MVK     .S1    432Dh, A6
  1180EDA0  28719B03                  MVK     .S1    36E2h, A7
  1180EDA4  688E7503                  MVKH    .S1    0EB1C0000h, A6
  1180EDA8  A2001003                  SPDP    .S2    B4, B7:B6
  1180EDAC  688D9F03                  MVKH    .S1    3F1A0000h, A7
  1180EDB0  D81F1002                  MV      .L1X   B4, A4
  1180EDB4  60DA1800                  CMPGTDP .S1X   A7:A6, B7:B6, A0
  1180EDB8  58A38001                  MVK     .L1    0, A3
  1180EDBC  7C6680C1            [A0]  STW     .D2    A3, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180EDC0  DA1F0CC2            [A0]  MV      .L2X   A3, B4
  1180EDC4  7E6700C2            [A0]  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180EDC8  21A13C00                  BNOP    .S1    loc_1180EE38, 5  ; XREF OUT: 0x1180EE38:loc_1180EE38
  1180EDCC  7F6600D2          ||[!A0] STW     .D2    B4, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180EDD0  D80F0CC2          ||[A0]  MV      .L1    A3, A4
loc_1180EDD4:
  ; XREF IN: 0x1180ED78(Code_Near_Jump)
  1180EDD4  B39A                      MVK     .S2    60, B5
  1180EDD6  898E                      CMPLT   .L2    B4, B5, B0
  1180EDD8  5A201022            [B0]  ADD     .L2    1, B4, B4
  1180EDDC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180EDE0  7E670022            [B0]  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180EDE4  58A38021            [B0]  MVK     .L1    0, A3
  1180EDE8  7C668021            [B0]  STW     .D2    A3, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
  1180EDEC  21A11620            [B0]  BNOP    .S1    loc_1180EE38, 5  ; XREF OUT: 0x1180EE38:loc_1180EE38
  1180EDF0  D80F0C22          ||[B0]  MV      .L1    A3, A4
  1180EDF4  2A1E0002                  MVK     .S2    3Ch, B4
  1180EDF8  7E670002                  STW     .D2    B4, *B14(19Ch)  ; XREF OUT: 0x1182D6A4:dword_1182D6A4
  1180EDFC  2AA75902                  MVK     .S2    0FFFFB34Eh, B4
  1180EE00  AA8CAB02                  MVK     .S2    5719h, B5
  1180EE04  EAF79F02                  MVKH    .S2    3FEF0000h, B5
  1180EE08  EA702602                  MVKH    .S2    4CE10000h, B4
  1180EE0C  B2C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  1180EE10  286B8E02                  MVK     .S1    1CD6h, A5
  1180EE14  28204B02                  MVK     .S1    0FFFF9640h, A4
  1180EE18  E8CA9F02                  MVKH    .S1    3F950000h, A5
  1180EE1C  E8E42D02                  MVKH    .S1    5BC90000h, A4
  1180EE20  00400000                  NOP            3
  1180EE24  18931002                  ADDDP   .L1X   A5:A4, B5:B4, A5:A4
  1180EE28  00A00000                  NOP            6
  1180EE2C  38811402                  DPSP    .L1    A5:A4, A4
  1180EE30  00400000                  NOP            3
  1180EE34  7C660002                  STW     .D2    A4, *B14(198h)  ; XREF OUT: 0x1182D6A0:dword_1182D6A0
loc_1180EE38:
  ; XREF IN: 0x1180EDC8(Code_Near_Jump), 0x1180EDEC(Code_Near_Jump)
  1180EE38  62A38C00                  BNOP    .S2    B3, 5
