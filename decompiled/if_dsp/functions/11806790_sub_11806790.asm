; ============================================================================
; Function: sub_11806790
; Address:  0x11806790 - 0x11806810 (size=128 bytes, chunks=1)
; ============================================================================

sub_11806790:
  11806790  A606                      MVK     .L1    0, A5
  11806792  1202              ||      MVK     .S1    0, A4
  11806794  2A068003                  MVK     .S2    0Ch, B7
  11806798  2A604003                  MVK     .S2    0FFFF80C0h, B6
  1180679C  008180E3          .fphead n, l, W, BU, br, nosat, 0011100b
  118067A0  4792                      MV      .L2X   A4, B4
  118067A2  EFDB              ||      MVC     .S2    B7, ILC
  118067A4  2820C001          ||      MVK     .S1    0FFFF8040h, A3
  118067A8  670C                      SPLOOPD        1
  118067AA  C7B2              ||      MV      .L2X   A5, B5
  118067AC  E9C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818040:unk_11818040
  118067B0  EAC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118180C0:unk_118180C0
  118067B4  C7371802                  STDW    .D2    B5:B4, *B6++(8)
  118067B8  44370C02          ||      STDW    .D1    A5:A4, *A3++(8)
  118067BC  3300A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  118067C0  00400308                  SPKERNEL        1,0
  118067C4  2BA04003                  MVK     .S2    0FFFF8140h, B6
  118067C8  5AA39003          ||      MVK     .L2    4, B7
  118067CC  A2039C06                  MVC     .S2    B7, ILC
  118067D0  EBC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11818140:unk_11818140
  118067D4  DB1F9402          ||      MV      .L2X   A5, B5
  118067D8  01000000          ||      NOP
  118067DC  00000000          ||      NOP
  118067E0  670C                      SPLOOPD        1
  118067E2  4792              ||      MV      .L2X   A4, B4
  118067E4  3017              ||      ADD     .L1X   8, B6, A3
  118067E6  453D                      STDW    .D2    B5:B4, *B6++(10h)
  118067E8  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  118067EC  671C                      SPKERNEL        1,0
  118067EE  2706                      MVK     .L2    0, B4
  118067F0  7E9C0002                  STW     .D2    B4, *B14(270h)  ; XREF OUT: 0x1182D778:dword_1182D778
  118067F4  AA5C7E02                  MVK     .S2    0FFFFFCB9h, B4
  118067F8  EABF1F02                  MVKH    .S2    3F7F0000h, B4
  118067FC  0B0064E1          .fphead n, l, DW/NDW, W, nobr, nosat, 0001011b
  11806800  7E9A0002                  STW     .D2    B4, *B14(268h)  ; XREF OUT: 0x1182D770:dword_1182D770
  11806804  5AA30402                  MVK     .L2    1, B4
  11806808  3E420202                  STB     .D2    B4, *B14(242h)  ; XREF OUT: 0x1182D74A:byte_1182D74A
  1180680C  62A38C00                  BNOP    .S2    B3, 5
