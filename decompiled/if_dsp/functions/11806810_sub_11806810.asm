; ============================================================================
; Function: sub_11806810
; Address:  0x11806810 - 0x118068CC (size=188 bytes, chunks=1)
; ============================================================================

sub_11806810:
  11806810  2A704102                  MVK     .S2    0FFFF82E0h, B4
  11806814  2B404103                  MVK     .S2    0FFFF8280h, B6
  11806818  29104102          ||      MVK     .S1    0FFFF8220h, A4
  1180681C  00000000          ||      NOP
  11806820  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118182E0:unk_118182E0
  11806824  29E0C001          ||      MVK     .S1    0FFFF81C0h, A3
  11806828  5AA32404          ||      MVK     .L2    9, B8
  1180682C  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818220:unk_11818220
  11806830  A303A006          ||      MVC     .S2    B8, ILC
  11806834  A706              ||      MVK     .L2    0, B5
  11806836  A606              ||      MVK     .L1    0, A5
  11806838  6E0C              ||      NOP
  1180683A  6E0C              ||      NOP
  1180683C  001C00EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11806840  E70C                      SPLOOPD        2
  11806842  46D2              ||      MV      .L1X   B4, A6
  11806844  EBC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11818280:unk_11818280
  11806848  E9C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118181C0:unk_118181C0
  1180684C  47F2              ||      MV      .L2X   A4, B7
  1180684E  761A              ||      MVK     .D1    0, A4
  11806850  771A              ||      MVK     .D2    0, B4
  11806852  451D                      STDW    .D2    B5:B4, *B6++(8)
  11806854  44370C02          ||      STDW    .D1    A5:A4, *A3++(8)
  11806858  C51D                      STDW    .D2    B5:B4, *B7++(8)
  1180685A  440D              ||      STDW    .D1    A5:A4, *A6++(8)
  1180685C  C31224EB          .fphead n, l, DW/NDW, W, nobr, nosat, 1011001b
  11806860  661C                      SPKERNEL        0,0
  11806862  2706                      MVK     .L2    0, B4
  11806864  4511                      STW     .D2    B4, *B6
  11806866  47B3              ||      MV      .L2X   A6, B5
  11806868  F6021C02                  STW     .D2    B4, *B7
  1180686C  76020C02                  STW     .D1    B4, *A3
  11806870  C510                      STW     .D2    B4, *B5
  11806872  2706                      MVK     .L2    0, B4
  11806874  29A0C101                  MVK     .S1    0FFFF8340h, A3
  11806878  6FDA              ||      MVC     .S2    B4, ILC
  1180687A  6E0C              ||      NOP
  1180687C  041060EA          .fphead n, l, W, BU, nobr, nosat, 1010011b
  11806880  01A00300                  SPLOOPD        1
  11806884  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818340:unk_11818340
  11806888  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180688C  00400308                  SPKERNEL        1,0
  11806890  2BB04103                  MVK     .S2    0FFFF8360h, B6
  11806894  A787              ||      MVK     .L2    4, B7
  11806896  EFDB                      MVC     .S2    B7, ILC
  11806898  EBC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11818360:unk_11818360
  1180689C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118068A0  C7B2              ||      MV      .L2X   A5, B5
  118068A2  670C                      SPLOOPD        1
  118068A4  4792              ||      MV      .L2X   A4, B4
  118068A6  3017              ||      ADD     .L1X   8, B6, A3
  118068A8  C7571802                  STDW    .D2    B5:B4, *B6++(10h)
  118068AC  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  118068B0  671C                      SPKERNEL        1,0
  118068B2  2706                      MVK     .L2    0, B4
  118068B4  7E9D0002                  STW     .D2    B4, *B14(274h)  ; XREF OUT: 0x1182D77C:dword_1182D77C
  118068B8  7E9E0002                  STW     .D2    B4, *B14(278h)  ; XREF OUT: 0x1182D780:dword_1182D780
  118068BC  060060E2          .fphead n, l, W, BU, nobr, nosat, 0010011b
  118068C0  5AA30802                  MVK     .L2    2, B4
  118068C4  3E420202                  STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  118068C8  62A38C00                  BNOP    .S2    B3, 5
