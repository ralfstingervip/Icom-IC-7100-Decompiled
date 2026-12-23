; ============================================================================
; Function: sub_118009A0
; Address:  0x118009A0 - 0x11800A88 (size=232 bytes, chunks=1)
; ============================================================================

sub_118009A0:
  118009A0  28B44B02                  MVK     .S1    0FFFF9768h, A4
  118009A4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819768:unk_11819768
  118009A8  3C02                      LDH     .D1    *A4, A3
  118009AA  3382                      MVK     .S2    36, B4
  118009AC  4192                      ADD     .L2X   B4, A4, B4
  118009AE  2707                      MVK     .L2    0, B6
  118009B0  A706                      MVK     .L2    0, B5
  118009B2  A611                      CMPLT   .L1    0, A3, A0
  118009B4  CE81              ||      MV      .S1    A3, A4
  118009B6  3A27                [!A0] BNOP    .S1    loc_118009D8, 1  ; XREF OUT: 0x118009D8:loc_118009D8
  118009B8  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  118009BC  008A83E7          .fphead n, l, W, HU, br, nosat, 0111100b
  118009C0  A21390C6            [A0]  MVC     .S2    A4, ILC
  118009C4  D81F98C2            [A0]  MV      .L1X   B6, A5
  118009C8  6E2C                      NOP            2
  118009CA  660C                      SPLOOP         1
  118009CC  D81F1402          ||      MV      .L1X   B5, A4
  118009D0  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  118009D4  00400308                  SPKERNEL        1,0
loc_118009D8:
  ; XREF IN: 0x118009B6(Code_Near_Jump)
  118009D8  28C8CB01                  MVK     .S1    0FFFF9790h, A3
  118009DC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118009E0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11819790:unk_11819790
  118009E4  44020C02                  LDH     .D1    *A3, A4
  118009E8  A706                      MVK     .L2    0, B5
  118009EA  2707                      MVK     .L2    0, B6
  118009EC  3382                      MVK     .S2    36, B4
  118009EE  C191                      ADD     .L2X   B4, A3, B4
  118009F0  2612                      CMPLT   .L1    0, A4, A0
  118009F2  3AA6                [!A0] BNOP    .S1    loc_11800A10, 5  ; XREF OUT: 0x11800A10:loc_11800A10
  118009F4  E50290C1          ||[A0]  LDW     .D2    *B4, A3
  118009F8  A31390C6          ||[A0]  MVC     .S2    A4, ILC
  118009FC  008280E3          .fphead n, l, W, BU, br, nosat, 0011100b
  11800A00  D81F98C2          ||[A0]  MV      .L1X   B6, A5
  11800A04  660C                      SPLOOP         1
  11800A06  C692              ||      MV      .L1X   B5, A4
  11800A08  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11800A0C  00400308                  SPKERNEL        1,0
loc_11800A10:
  ; XREF IN: 0x118009F2(Code_Near_Jump)
  11800A10  28DC4B02                  MVK     .S1    0FFFF97B8h, A4
  11800A14  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197B8:unk_118197B8
  11800A18  3C02                      LDH     .D1    *A4, A3
  11800A1A  3382                      MVK     .S2    36, B4
  11800A1C  040043E8          .fphead n, l, W, HU, nobr, nosat, 1000010b
  11800A20  4192                      ADD     .L2X   B4, A4, B4
  11800A22  2707                      MVK     .L2    0, B6
  11800A24  A706                      MVK     .L2    0, B5
  11800A26  A611                      CMPLT   .L1    0, A3, A0
  11800A28  CE81              ||      MV      .S1    A3, A4
  11800A2A  BA25                [!A0] BNOP    .S1    loc_11800A4C, 1  ; XREF OUT: 0x11800A4C:loc_11800A4C
  11800A2C  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  11800A30  A21390C6            [A0]  MVC     .S2    A4, ILC
  11800A34  D81F98C2            [A0]  MV      .L1X   B6, A5
  11800A38  6E2C                      NOP            2
  11800A3A  6E0C              ||      NOP
  11800A3C  2890E0E8          .fphead n, l, W, BU, br, nosat, 1000111b
  11800A40  660C                      SPLOOP         1
  11800A42  C692              ||      MV      .L1X   B5, A4
  11800A44  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11800A48  00400308                  SPKERNEL        1,0
loc_11800A4C:
  ; XREF IN: 0x11800A2A(Code_Near_Jump)
  11800A4C  28F04B02                  MVK     .S1    0FFFF97E0h, A4
  11800A50  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118197E0:unk_118197E0
  11800A54  3C02                      LDH     .D1    *A4, A3
  11800A56  3382                      MVK     .S2    36, B4
  11800A58  4192                      ADD     .L2X   B4, A4, B4
  11800A5A  2707                      MVK     .L2    0, B6
  11800A5C  010023EC          .fphead n, l, W, HU, nobr, nosat, 1100001b
  11800A60  A706                      MVK     .L2    0, B5
  11800A62  A611                      CMPLT   .L1    0, A3, A0
  11800A64  CE81              ||      MV      .S1    A3, A4
  11800A66  FA24                [!A0] BNOP    .S1    loc_11800A86, 1  ; XREF OUT: 0x11800A86:loc_11800A86
  11800A68  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  11800A6C  A21390C6            [A0]  MVC     .S2    A4, ILC
  11800A70  D81F98C2            [A0]  MV      .L1X   B6, A5
  11800A74  6E2C                      NOP            2
  11800A76  660C                      SPLOOP         1
  11800A78  D81F1402          ||      MV      .L1X   B5, A4
  11800A7C  0A8860E4          .fphead n, l, W, BU, br, nosat, 0100011b
  11800A80  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11800A84  671C                      SPKERNEL        1,0
loc_11800A86:
  ; XREF IN: 0x11800A66(Code_Near_Jump)
  11800A86  EFA1                      BNOP    .S2    B3, 5
