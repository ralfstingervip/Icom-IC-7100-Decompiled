; ============================================================================
; Function: sub_1180BBB0
; Address:  0x1180BBB0 - 0x1180BE56 (size=678 bytes, chunks=1)
; Callees (2):
;   -> 0x1180BE68 (sub_1180BE56) [Code_Near_Jump]
;   -> 0x1180BE58 (sub_1180BE56) [Code_Near_Jump]
; ============================================================================

sub_1180BBB0:
  1180BBB0  460A                      MV      .L1    A4, A16
  1180BBB2  4EF2              ||      MV      .S1X   B4, A7
  1180BBB4  2F400200                  LDB     .D2    *B14(240h), B0  ; XREF OUT: 0x1182D748:byte_1182D748
  1180BBB8  28003003          ||      MVK     .S1    6000h, A6
  1180BBBC  008180E3          .fphead n, l, W, BU, br, nosat, 0011100b
  1180BBC0  E9C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11816000:unk_11816000
  1180BBC4  6E8A0002          ||      LDW     .D2    *B14(228h), B4  ; XREF OUT: 0x1182D730:dword_1182D730
  1180BBC8  6E8F0003                  LDW     .D2    *B14(23Ch), B6  ; XREF OUT: 0x1182D744:dword_1182D744
  1180BBCC  2E418203                  LDB     .D2    *B14(241h), B7  ; XREF OUT: 0x1182D749:byte_1182D749
  1180BBD0  6E8B8002                  LDW     .D2    *B14(22Ch), B5  ; XREF OUT: 0x1182D734:dword_1182D734
  1180BBD4  21813C30            [!B0] BNOP    .S1    loc_1180BCB0, 4  ; XREF OUT: 0x1180BCB0:loc_1180BCB0
  1180BBD8  66021834          ||[!B0] LDW     .D1    *A6, B8
  1180BBDC  0A3FA200                  EXTU    .S2    B8, 17, 31, B1
  1180BBE0  C07E9801                  ADDAD   .D1    A6, 3, A3
  1180BBE4  64028C01                  LDW     .D1    *A3, A3
  1180BBE8  6E6C                      NOP            4
  1180BBEA  E299                      EXTU    .S1    A3, 24, 24, A3
  1180BBEC  08188E02                  EXTU    .S1    A3, 16, 24, A5
  1180BBF0  089C8D01                  EXTU    .S1    A3, 12, 28, A3
  1180BBF4  6E8D0002                  LDW     .D2    *B14(234h), B4  ; XREF OUT: 0x1182D73C:dword_1182D73C
  1180BBF8  6E6C                      NOP            4
  1180BBFA  6896                      CMPEQ   .L1X   A4, B4, A0
  1180BBFC  002080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  1180BC00  6E8A0002          ||      LDW     .D2    *B14(228h), B4  ; XREF OUT: 0x1182D730:dword_1182D730
  1180BC04  AA7F80D2            [!A0] MVK     .S2    0FFh, B5
  1180BC08  FAB090D2            [!A0] SUB     .L2X   B5, A4, B5
  1180BC0C  3A0914D3            [!A0] INTSPU  .L2    B5, B6
  1180BC10  AA40C0D2            [!A0] MVK     .S2    0FFFF8081h, B5
  1180BC14  6A409ED2            [!A0] MVKH    .S2    3C800000h, B5
  1180BC18  58A300D4            [!A0] MVK     .L1    0, A8
  1180BC1C  02AE98D2            [!A0] MPYSP   .M2    B5, B6, B5
  1180BC20  88DE23D4            [!A0] SET     .S1    A8, 30, 30, A8
  1180BC24  00200000                  NOP            2
  1180BC28  1AB220D2            [!A0] ADDSP   .L2X   B5, A8, B4
  1180BC2C  00400000                  NOP            3
  1180BC30  7E8A00D2            [!A0] STW     .D2    B4, *B14(228h)  ; XREF OUT: 0x1182D730:dword_1182D730
  1180BC34  6E8C8002                  LDW     .D2    *B14(230h), B5  ; XREF OUT: 0x1182D738:dword_1182D738
  1180BC38  6E6C                      NOP            4
  1180BC3A  E8B6                      CMPEQ   .L1X   A5, B5, A0
  1180BC3C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180BC40  28203ED4            [!A0] MVK     .S1    7C40h, A8
  1180BC44  E8C008D4            [!A0] MVKH    .S1    11810000h, A8  ; XREF OUT: 0x11817C40:unk_11817C40
  1180BC48  64AAA0D4            [!A0] LDW     .D1    *A8[A5], A9
  1180BC4C  5AA380D2            [!A0] MVK     .L2    0, B5
  1180BC50  8AFD96D2            [!A0] SET     .S2    B5, 23, 29, B5
  1180BC54  281CBED8            [!A0] MVK     .S1    7C38h, A17
  1180BC58  E8C088D8            [!A0] MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11817C38:unk_11817C38
  1180BC5C  B8B224D4            [!A0] SUBSP   .L1X   B5, A9, A8
  1180BC60  00400000                  NOP            3
  1180BC64  440344D4            [!A0] STDW    .D1    A9:A8, *A17
  1180BC68  6E8E8002                  LDW     .D2    *B14(238h), B5  ; XREF OUT: 0x1182D740:dword_1182D740
  1180BC6C  6E6C                      NOP            4
  1180BC6E  E9B5                      CMPEQ   .L2X   B5, A3, B0
  1180BC70  6E8B8002          ||      LDW     .D2    *B14(22Ch), B5  ; XREF OUT: 0x1182D734:dword_1182D734
  1180BC74  28E41434            [!B0] MVK     .S1    29C8h, A8
  1180BC78  68C10834            [!B0] MVKH    .S1    11820000h, A8  ; XREF OUT: 0x118229C8:flt_118229C8
  1180BC7C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180BC80  666AA032            [!B0] LDW     .D1    *A8[A3], B5
  1180BC84  7E8B8032            [!B0] STW     .D2    B5, *B14(22Ch)  ; XREF OUT: 0x1182D734:dword_1182D734
  1180BC88  7C8D0002                  STW     .D2    A4, *B14(234h)  ; XREF OUT: 0x1182D73C:dword_1182D73C
  1180BC8C  7C8C8002                  STW     .D2    A5, *B14(230h)  ; XREF OUT: 0x1182D738:dword_1182D738
  1180BC90  7C8E8001                  STW     .D2    A3, *B14(238h)  ; XREF OUT: 0x1182D740:dword_1182D740
  1180BC94  66021803                  LDW     .D1    *A6, B6
  1180BC98  0A3F9A00                  EXTU    .S2    B6, 17, 31, B1
  1180BC9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180BCA0  3F418200                  STB     .D2    B1, *B14(241h)  ; XREF OUT: 0x1182D749:byte_1182D749
  1180BCA4  E3E8              ||      EXT     .S2    B1, 24, 24, B1
  1180BCA6  A605                      MVK     .L1    0, A3
  1180BCA8  3C408201                  STB     .D2    A3, *B14(240h)  ; XREF OUT: 0x1182D748:byte_1182D748
  1180BCAC  DA1F0C03                  MV      .L2X   A3, B6
loc_1180BCB0:
  ; XREF IN: 0x1180BBD4(Code_Near_Jump)
  1180BCB0  7A2A1C00                  CMPEQ   .L2    B1, B7, B0
  1180BCB4  3E418230            [!B0] STB     .D2    B1, *B14(241h)  ; XREF OUT: 0x1182D749:byte_1182D749
  1180BCB8  67CB                [!B0] MVK     .L2    0, B6
  1180BCBA  B303                      MVK     .S2    32, B7
  1180BCBC  002040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  1180BCC0  291CBE02          ||      MVK     .S1    7C38h, A5
  1180BCC4  F9E0C001          ||      SUB     .L1    A7, A16, A3
  1180BCC8  C1E8C00F          ||      SUB     .D1    A16, A7, A31
  1180BCCC  DA1F1C04          ||      MV      .L2X   A7, B8
  1180BCD0  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11817C38:unk_11817C38
  1180BCD4  F97A1C03                  CMPLT   .L1X   A3, B7, A6
  1180BCD8  C1A81C0F          ||      SUB     .D1    A7, A5, A30
  1180BCDC  E0A51C02          ||      SUB     .S1    A5, A7, A4
  1180BCE0  C736                      MV      .L2X   A5, B9
  1180BCE2  0EA8              ||      MV      .S1    A16, A5
  1180BCE4  D808F901          ||      CMPGT   .L1    8, A30, A3
  1180BCE8  F9FA1F04                  CMPLT   .L1X   A31, B7, A8
  1180BCEC  FAF89003          ||      CMPGT   .L2X   B7, A4, B7
  1180BCF0  79CF2002                  AND     .L1    A6, A8, A4
  1180BCF4  7BFF8C03          ||      AND     .L2X   B7, A3, B7
  1180BCF8  A006C001          ||      MV      .S1    A16, A3
  1180BCFC  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180BD00  D82D1001                  XOR     .L1    1, A4, A2
  1180BD04  E7FB                      XOR     .L2    B7, 1, B7
  1180BD06  09F5                      AND     .L2X   B7, A2, B0
  1180BD08  2A048003          ||      MVK     .S2    8, B7
  1180BD0C  20813920            [B0]  BNOP    .S1    loc_1180BD72, 4  ; XREF OUT: 0x1180BD72:loc_1180BD72
  1180BD10  C613                      MV      .L1X   B7, A0
  1180BD12  46B3                      MV      .L1X   B6, A5
  1180BD14  C7D3              ||      MV      .L2X   A7, B6
  1180BD16  6E78              ||      SUB     .S1    A0, 1, A0
  1180BD18  00400010          ||      DINT
  1180BD1C  080E40E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
  1180BD20  86D4                      MV      .L1X   B9, A6
  1180BD22  C7F1              ||      MV      .L2X   A3, B7
  1180BD24  D81F1002                  MV      .L1X   B4, A4
loc_1180BD28:
  ; XREF IN: 0x1180BD58(Code_Near_Jump)
  1180BD28  4663                      MV      .L1    A6, A3
  1180BD2A  CD1D              ||      LDW     .D2    *B7++(4), B4
  1180BD2C  64030C04                  LDDW    .D1    *A3, A9:A8
  1180BD30  00400000                  NOP            3
  1180BD34  220F1004                  ABSSP   .S2    B4, B8
  1180BD38  01AEA001                  MPYSP   .M1    A5, A8, A3
  1180BD3C  1100A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180BD40  021EA504          ||      MPYSP   .M2X   B8, A9, B9
  1180BD44  00600000                  NOP            4
  1180BD48  1872A402                  ADDSP   .L1X   A3, B9, A5
  1180BD4C  00400000                  NOP            3
  1180BD50  00AE9001                  MPYSP   .M1    A5, A4, A3
  1180BD54  00600000                  NOP            4
  1180BD58  21507FC0            [A0]  BDEC    .S1    loc_1180BD28, A0  ; XREF OUT: 0x1180BD28:loc_1180BD28
  1180BD5C  621E0D00          ||      CMPGTSP .S2X   B8, A3, B0
  1180BD60  02AE1022            [B0]  MPYSP   .M2    B5, B4, B4
  1180BD64  6E4C                      NOP            3
  1180BD66  451D                      STW     .D2    B4, *B6++(4)
  1180BD68  21A16000                  BNOP    .S1    loc_1180BE20, 5  ; XREF OUT: 0x1180BE20:loc_1180BE20
  1180BD6C  01600010          ||      RINT
  1180BD70  C7D2              ||      MV      .L2X   A5, B6
loc_1180BD72:
  ; XREF IN: 0x1180BD0C(Code_Near_Jump)
  1180BD72  A624                      MVK     .L1    1, A1
  1180BD74  A1F11F00          ||      ADD     .S1X   -1, B7, A0
  1180BD78  00400010          ||      DINT
  1180BD7C  000240E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
loc_1180BD80:
  ; XREF IN: 0x1180BDA8(Code_Near_Jump)
  1180BD80  E6031C98            [!A1] LDDW    .D2    *B7, B17:B16
  1180BD84  00400000                  NOP            3
  1180BD88  200F0C02                  ABSSP   .S1    A3, A4
  1180BD8C  02CEC003                  MPYSP   .M2    B6, B16, B7
  1180BD90  023E1208                  MPYSP   .M2X   B17, A4, B16
  1180BD94  00400000                  NOP            3
  1180BD98  1A021E93            [!A1] ADDSP   .L2    B16, B7, B6
  1180BD9C  00400000                  NOP            3
  1180BDA0  02CE9003                  MPYSP   .M2    B6, B4, B7
  1180BDA4  00400000                  NOP            3
  1180BDA8  21107FC0            [A0]  BDEC    .S1    loc_1180BD80, A0  ; XREF OUT: 0x1180BD80:loc_1180BD80
  1180BDAC  A2FE1000          ||      CMPLTSP .S2X   B7, A4, B0
  1180BDB0  02BE8C23            [B0]  MPYSP   .M2X   B5, A3, B7
  1180BDB4  DA1F8C33            [!B0] MV      .L2X   A3, B7
  1180BDB8  6E2C                      NOP            2
  1180BDBA  87E4                      MV      .L2    B9, B7
  1180BDBC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180BDC0  F736A093          ||[!A1] STW     .D2    B7, *B8++(4)
  1180BDC4  59E08780          ||[A1]  SUB     .L1    A1, 1, A1
  1180BDC8  64369401          ||      LDW     .D1    *A5++(4), A3
  1180BDCC  8D11                      LDDW    .D2    *B7, B1:B0
  1180BDCE  6E4C                      NOP            3
  1180BDD0  200F0C02                  ABSSP   .S1    A3, A4
  1180BDD4  02CE4003                  MPYSP   .M2    B6, B16, B6
  1180BDD8  023E1208                  MPYSP   .M2X   B17, A4, B16
  1180BDDC  00000CE1          .fphead n, h, DW/NDW, W, nobr, nosat, 0001000b
  1180BDE0  00400000                  NOP            3
  1180BDE4  1A021A03                  ADDSP   .L2    B16, B6, B6
  1180BDE8  00400000                  NOP            3
  1180BDEC  02CE9003                  MPYSP   .M2    B6, B4, B7
  1180BDF0  00400000                  NOP            3
  1180BDF4  A2FE1000                  CMPLTSP .S2X   B7, A4, B0
  1180BDF8  02BE8C23            [B0]  MPYSP   .M2X   B5, A3, B7
  1180BDFC  DA1F8C33            [!B0] MV      .L2X   A3, B7
  1180BE00  00600010                  RINT
  1180BE04  00000000                  NOP
  1180BE08  F736A003                  STW     .D2    B7, *B8++(4)
  1180BE0C  01000000          ||      NOP
  1180BE10  01000000          ||      NOP
  1180BE14  01000000          ||      NOP
  1180BE18  01000000          ||      NOP
  1180BE1C  00000000          ||      NOP
loc_1180BE20:
  ; XREF IN: 0x1180BD68(Code_Near_Jump)
  1180BE20  59A30041            [B1]  MVK     .L1    0, A2
  1180BE24  11090040          ||[B1]  B       .S1    loc_1180BE68  ; XREF OUT: 0x1180BE68:loc_1180BE68
  1180BE28  5BA32052          ||[!B1] MVK     .L2    8, B4
  1180BE2C  7F8F0003          ||      STW     .D2    B6, *B14(23Ch)  ; XREF OUT: 0x1182D744:dword_1182D744
  1180BE30  F1084052          ||[!B1] MV      .D1    A16, A4
  1180BE34  A2169C52          ||[!B1] MV      .S2X   A7, B5
  1180BE38  21810EA0            [A2]  BNOP    .S1    loc_1180BE58, 4  ; XREF OUT: 0x1180BE58:loc_1180BE58
  1180BE3C  DA0F1053          ||[!B1] MV      .L2    B4, B6
  1180BE40  5BE01BB2            [!A2] SUB     .L2    B6, 1, B4
  1180BE44  A28113A2          ||[A2]  ADD     .S2    -4, B4, B4
  1180BE48  E70E                      SPLOOPD        6
  1180BE4A  07D8              ||      MV      .L2X   A16, B6
  1180BE4C  6FDA              ||      MVC     .S2    B4, ILC
  1180BE4E  4D1D                      LDW     .D2    *B6++(4), B4
  1180BE50  C51C                      STW     .D2    B4, *B5++(4)
  1180BE52  661C                      SPKERNEL        0,0
  1180BE54  0BA5                      BNOP    .S2    loc_1180BE68, 5  ; XREF OUT: 0x1180BE68:loc_1180BE68
