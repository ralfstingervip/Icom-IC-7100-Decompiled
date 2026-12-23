; ============================================================================
; Function: sub_11806558
; Address:  0x11806558 - 0x11806628 (size=208 bytes, chunks=1)
; ============================================================================

sub_11806558:
  ; XREF IN: 0x11816928(Data_Offset), 0x1182B6D8(Data_Offset)
  11806558  2A0CB002                  MVK     .S2    6018h, B5
  1180655C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11806560  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816018:unk_11816018
  11806564  E6021402                  LDW     .D2    *B5, B4
  11806568  2A583603                  MVK     .S2    6CB0h, B6
  1180656C  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816CB0:unk_11816CB0
  11806570  6E2C                      NOP            2
  11806572  4511                      STW     .D2    B4, *B6
  11806574  C500                      STW     .D2    A4, *B5
  11806576  62BA                      EXTU    .S1    A4, 24, 24, A4
  11806578  08189201                  EXTU    .S1    A4, 16, 24, A3
  1180657C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11806580  089C1102                  EXTU    .S1    A4, 12, 28, A4
  11806584  6E8D0002                  LDW     .D2    *B14(234h), B4  ; XREF OUT: 0x1182D73C:dword_1182D73C
  11806588  C6C2                      MV      .L1    A5, A6
  1180658A  6E4C                      NOP            3
  1180658C  7A9A1400                  CMPEQ   .L2X   B4, A5, B0
  11806590  A87F8033            [!B0] MVK     .S1    0FFh, A7
  11806594  F8E01833            [!B0] SUB     .L1    A7, A6, A6
  11806598  38091833            [!B0] INTSPU  .L1    A6, A6
  1180659C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118065A0  AA404032            [!B0] MVK     .S2    0FFFF8081h, B4
  118065A4  6A401E32            [!B0] MVKH    .S2    3C800000h, B4
  118065A8  00200000                  NOP            2
  118065AC  029E9832            [!B0] MPYSP   .M2X   B4, A6, B5
  118065B0  5AA30032            [!B0] MVK     .L2    0, B4
  118065B4  8ADE1332            [!B0] SET     .S2    B4, 30, 30, B4
  118065B8  00000000                  NOP
  118065BC  1A821432            [!B0] ADDSP   .L2    B4, B5, B4
  118065C0  00400000                  NOP            3
  118065C4  7E8A0032            [!B0] STW     .D2    B4, *B14(228h)  ; XREF OUT: 0x1182D730:dword_1182D730
  118065C8  6E8C0002                  LDW     .D2    *B14(230h), B4  ; XREF OUT: 0x1182D738:dword_1182D738
  118065CC  6E6C                      NOP            4
  118065CE  E995                      CMPEQ   .L2X   B4, A3, B0
  118065D0  28203E33            [!B0] MVK     .S1    7C40h, A6
  118065D4  E8C00833            [!B0] MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11817C40:unk_11817C40
  118065D8  646A9833            [!B0] LDW     .D1    *A6[A3], A7
  118065DC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118065E0  5AA30032            [!B0] MVK     .L2    0, B4
  118065E4  8AFD1232            [!B0] SET     .S2    B4, 23, 29, B4
  118065E8  281C3E34            [!B0] MVK     .S1    7C38h, A8
  118065EC  E8C00834            [!B0] MVKH    .S1    11810000h, A8  ; XREF OUT: 0x11817C38:unk_11817C38
  118065F0  B8921C33            [!B0] SUBSP   .L1X   B4, A7, A6
  118065F4  00400000                  NOP            3
  118065F8  44032033            [!B0] STDW    .D1    A7:A6, *A8
  118065FC  6E8E0002                  LDW     .D2    *B14(238h), B4  ; XREF OUT: 0x1182D740:dword_1182D740
  11806600  6E6C                      NOP            4
  11806602  6896                      CMPEQ   .L1X   A4, B4, A0
  11806604  28E414D3            [!A0] MVK     .S1    29C8h, A6
  11806608  68C108D3            [!A0] MVKH    .S1    11820000h, A6  ; XREF OUT: 0x118229C8:flt_118229C8
  1180660C  648A18D3            [!A0] LDW     .D1    *A6[A4], A6
  11806610  7C8B00D3            [!A0] STW     .D2    A6, *B14(22Ch)  ; XREF OUT: 0x1182D734:dword_1182D734
  11806614  7C8D8002                  STW     .D2    A5, *B14(234h)  ; XREF OUT: 0x1182D73C:dword_1182D73C
  11806618  7C8C8001                  STW     .D2    A3, *B14(230h)  ; XREF OUT: 0x1182D738:dword_1182D738
  1180661C  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11806620  7C8E0002                  STW     .D2    A4, *B14(238h)  ; XREF OUT: 0x1182D740:dword_1182D740
  11806624  62A38C00                  BNOP    .S2    B3, 5
