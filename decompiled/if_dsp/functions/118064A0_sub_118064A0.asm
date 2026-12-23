; ============================================================================
; Function: sub_118064A0
; Address:  0x118064A0 - 0x11806558 (size=184 bytes, chunks=1)
; ============================================================================

sub_118064A0:
  118064A0  280CB001                  MVK     .S1    6018h, A3
  118064A4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816018:unk_11816018
  118064A8  64020C02                  LDW     .D1    *A3, A4
  118064AC  08181303                  EXTU    .S1    A4, 24, 24, A6
  118064B0  08189201                  EXTU    .S1    A4, 16, 24, A3
  118064B4  089C9103                  EXTU    .S1    A4, 12, 28, A7
  118064B8  6E8D0002                  LDW     .D2    *B14(234h), B4  ; XREF OUT: 0x1182D73C:dword_1182D73C
  118064BC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118064C0  78DA1000                  CMPEQ   .L1X   A6, B4, A0
  118064C4  AA7F00D2            [!A0] MVK     .S2    0FFh, B4
  118064C8  FA9018D2            [!A0] SUB     .L2X   B4, A6, B4
  118064CC  3A0990D2            [!A0] INTSPU  .L2    B4, B5
  118064D0  AA4040D2            [!A0] MVK     .S2    0FFFF8081h, B4
  118064D4  6A401ED2            [!A0] MVKH    .S2    3C800000h, B4
  118064D8  58A300D2            [!A0] MVK     .L1    0, A4
  118064DC  028E14D2            [!A0] MPYSP   .M2    B4, B5, B4
  118064E0  88DE13D2            [!A0] SET     .S1    A4, 30, 30, A4
  118064E4  00200000                  NOP            2
  118064E8  1A9210D2            [!A0] ADDSP   .L2X   B4, A4, B4
  118064EC  00400000                  NOP            3
  118064F0  7E8A00D2            [!A0] STW     .D2    B4, *B14(228h)  ; XREF OUT: 0x1182D730:dword_1182D730
  118064F4  6E8C0002                  LDW     .D2    *B14(230h), B4  ; XREF OUT: 0x1182D738:dword_1182D738
  118064F8  6E6C                      NOP            4
  118064FA  6876                      CMPEQ   .L1X   A3, B4, A0
  118064FC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11806500  28203ED2            [!A0] MVK     .S1    7C40h, A4
  11806504  E8C008D2            [!A0] MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817C40:unk_11817C40
  11806508  646A90D2            [!A0] LDW     .D1    *A4[A3], A5
  1180650C  5AA300D2            [!A0] MVK     .L2    0, B4
  11806510  8AFD12D2            [!A0] SET     .S2    B4, 23, 29, B4
  11806514  00200000                  NOP            2
  11806518  B89214D2            [!A0] SUBSP   .L1X   B4, A5, A4
  1180651C  2A1C3ED2            [!A0] MVK     .S2    7C38h, B4
  11806520  EAC008D2            [!A0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817C38:unk_11817C38
  11806524  00000000                  NOP
  11806528  C40310D2            [!A0] STDW    .D2    A5:A4, *B4
  1180652C  6E8E0002                  LDW     .D2    *B14(238h), B4  ; XREF OUT: 0x1182D740:dword_1182D740
  11806530  6E6C                      NOP            4
  11806532  68F6                      CMPEQ   .L1X   A7, B4, A0
  11806534  28E414D2            [!A0] MVK     .S1    29C8h, A4
  11806538  68C108D2            [!A0] MVKH    .S1    11820000h, A4  ; XREF OUT: 0x118229C8:flt_118229C8
  1180653C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11806540  64EA10D2            [!A0] LDW     .D1    *A4[A7], A4
  11806544  7C8B00D2            [!A0] STW     .D2    A4, *B14(22Ch)  ; XREF OUT: 0x1182D734:dword_1182D734
  11806548  7C8D0003                  STW     .D2    A6, *B14(234h)  ; XREF OUT: 0x1182D73C:dword_1182D73C
  1180654C  7C8C8001                  STW     .D2    A3, *B14(230h)  ; XREF OUT: 0x1182D738:dword_1182D738
  11806550  7C8E8003                  STW     .D2    A7, *B14(238h)  ; XREF OUT: 0x1182D740:dword_1182D740
  11806554  62A38C00                  BNOP    .S2    B3, 5
