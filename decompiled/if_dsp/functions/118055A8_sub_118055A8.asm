; ============================================================================
; Function: sub_118055A8
; Address:  0x118055A8 - 0x118056D0 (size=296 bytes, chunks=1)
; ============================================================================

sub_118055A8:
  118055A8  282CB001                  MVK     .S1    6058h, A3
  118055AC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816058:unk_11816058
  118055B0  64028C01                  LDW     .D1    *A3, A3
  118055B4  58EF8D01                  AND     .L1    15, A3, A3
  118055B8  E269                      EXT     .S1    A3, 24, 24, A3
  118055BA  CE01                      MV      .S1    A3, A0
  118055BC  002050E8          .fphead p, l, W, BU, nobr, nosat, 1000010b
  118055C0  D84A0D01          ||      CMPLT   .L1    10, A3, A2
  118055C4  110C00A0            [A2]  B       .S1    loc_11805620  ; XREF OUT: 0x11805620:loc_11805620
  118055C8  594A8D00          ||      CMPEQ   .L1    10, A3, A1
  118055CC  5A7A0D00          ||      CMPEQ   .L2X   11, A3, B0
  118055D0  59A380A0            [A2]  MVK     .L1    0, A1
  118055D4  5AA300B0          ||[!A2] MVK     .L2    0, B0
  118055D8  11100080            [A1]  B       .S1    loc_11805640  ; XREF OUT: 0x11805640:loc_11805640
  118055DC  588A81A0          ||[A2]  CMPEQ   .L1    12, A0, A1
  118055E0  20412C20            [B0]  BNOP    .S1    loc_11805638, 2  ; XREF OUT: 0x11805638:loc_11805638
  118055E4  6E2C                      NOP            2
  118055E6  40EC                      ADD     .L1    -1, A0, A4
  118055E8  900A00D0          ||[!A0] B       .S1    loc_11805634  ; XREF OUT: 0x11805634:loc_11805634
  118055EC  D94B1001                  CMPLTU  .L1    2, A4, A2
  118055F0  A08103C2          ||[A0]  ADD     .S1    -4, A0, A4
  118055F4  D94B90C0            [A0]  CMPLTU  .L1    2, A4, A1
  118055F8  A80000D1          ||[!A0] MVK     .S1    1, A2
  118055FC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11805600  204110B0            [!A2] BNOP    .S1    loc_11805640, 2  ; XREF OUT: 0x11805640:loc_11805640
  11805604  910800A0            [A2]  B       .S1    loc_11805644  ; XREF OUT: 0x11805644:loc_11805644
  11805608  592083A2          ||[A2]  SUB     .L1    A0, 7, A5
  1180560C  40200092          ||[!A1] MVK     .D1    1, A4
  11805610  D84B14A0            [A2]  CMPLTU  .L1    2, A5, A0
  11805614  58A30490            [!A1] MVK     .L1    1, A0
  11805618  58A308D2            [!A0] MVK     .L1    2, A4
  1180561C  00200000                  NOP            2
loc_11805620:
  ; XREF IN: 0x118055C4(Code_Near_Jump)
  11805620  58608232            [!B0] SUB     .L1    A0, 13, A5
  11805624  D84B1430            [!B0] CMPLTU  .L1    2, A5, A0
  11805628  58A30480            [A1]  MVK     .L1    1, A0
  1180562C  59A30882            [A1]  MVK     .L1    2, A4
  11805630  20A112C0          ||[A0]  BNOP    .S1    loc_11805644, 5  ; XREF OUT: 0x11805644:loc_11805644
loc_11805634:
  ; XREF IN: 0x118055E8(Code_Near_Jump)
  11805634  2666                      MVK     .L1    3, A4
  11805636  8AA4                      BNOP    .S1    loc_11805644, 5  ; XREF OUT: 0x11805644:loc_11805644
loc_11805638:
  ; XREF IN: 0x118055E0(Code_Near_Jump)
  11805638  2626                      MVK     .L1    1, A4
  1180563A  8AA4                      BNOP    .S1    loc_11805644, 5  ; XREF OUT: 0x11805644:loc_11805644
  1180563C  008000EC          .fphead n, l, W, BU, br, nosat, 1100000b
loc_11805640:
  ; XREF IN: 0x118055D8(Code_Near_Jump), 0x11805600(Code_Near_Jump)
  11805640  58A30002                  MVK     .L1    0, A4
loc_11805644:
  ; XREF IN: 0x11805604(Code_Near_Jump), 0x11805630(Code_Near_Jump), 0x11805636(Code_Near_Jump), 0x1180563A(Code_Near_Jump)
  11805644  D92B0D00                  CMPLTU  .L1    9, A3, A0
  11805648  A0C18E02          ||      ADD     .S1    -0Ah, A3, A5
  1180564C  930900D0            [!A0] B       .S2    loc_1180568C  ; XREF OUT: 0x1180568C:loc_1180568C
  11805650  D96B9400          ||      CMPLTU  .L1    3, A5, A1
  11805654  29DAEE02          ||      MVK     .S1    0FFFFDDB4h, A5
  11805658  5640              ||      MV      .D1    A0, A2
  1180565A  4710                      MV      .L2X   A0, B0
  1180565C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11805660  69C18802          ||      MVKH    .S1    11820000h, A5  ; XREF OUT: 0x1182DDB4:off_1182DDB4
  11805664  412080B0          ||[!A2] MVK     .D1    1, A1
  11805668  58CA0DC0          ||[A0]  CMPEQ   .L1    14, A3, A0
  1180566C  21611090            [!A1] BNOP    .S1    loc_118056A0, 3  ; XREF OUT: 0x118056A0:loc_118056A0
  11805670  646A9431          ||[!B0] LDW     .D1    *A5[A3], A3
  11805674  11090080            [A1]  B       .S1    loc_118056A8  ; XREF OUT: 0x118056A8:loc_118056A8
  11805678  5BFA0D80          ||[A1]  CMPEQ   .L2X   15, A3, B0
  1180567C  58A380C1          ||[A0]  MVK     .L1    0, A3
  11805680  5AA300C0            [A0]  MVK     .L2    0, B0
  11805684  58A38821            [B0]  MVK     .L1    2, A3
  11805688  00400000                  NOP            3
loc_1180568C:
  ; XREF IN: 0x1180564C(Code_Near_Jump)
  1180568C  00000000                  NOP
  11805690  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x11805694:loc_11805694, 0x11805698:loc_11805698, 0x118056A4:loc_118056A4
loc_11805694:
  ; XREF IN: 0x11805690(Code_Near_Jump), 0x1182DDC0(Data_Offset), 0x1182DDCC(Data_Offset), 0x1182DDD8(Data_Offset)
  11805694  A645                      MVK     .L1    2, A3
  11805696  0AA5                      BNOP    .S1    loc_118056A8, 5  ; XREF OUT: 0x118056A8:loc_118056A8
loc_11805698:
  ; XREF IN: 0x11805690(Code_Near_Jump), 0x1182DDB8(Data_Offset), 0x1182DDC4(Data_Offset), 0x1182DDD0(Data_Offset)
  11805698  A605                      MVK     .L1    0, A3
  1180569A  0AA5                      BNOP    .S1    loc_118056A8, 5  ; XREF OUT: 0x118056A8:loc_118056A8
  1180569C  008000EC          .fphead n, l, W, BU, br, nosat, 1100000b
loc_118056A0:
  ; XREF IN: 0x1180566C(Code_Near_Jump)
  118056A0  A665                      MVK     .L1    3, A3
  118056A2  0AA1                      BNOP    .S1    loc_118056A8, 5  ; XREF OUT: 0x118056A8:loc_118056A8
loc_118056A4:
  ; XREF IN: 0x11805690(Code_Near_Jump), 0x1182DDB4(Data_Offset), 0x1182DDBC(Data_Offset), 0x1182DDC8(Data_Offset), 0x1182DDD4(Data_Offset)
  118056A4  58A38401                  MVK     .L1    1, A3
loc_118056A8:
  ; XREF IN: 0x11805674(Code_Near_Jump), 0x11805696(Code_Near_Jump), 0x1180569A(Code_Near_Jump), 0x118056A2(Code_Near_Jump)
  118056A8  28709502                  MVK     .S1    2AE0h, A5
  118056AC  68C18802                  MVKH    .S1    11820000h, A5  ; XREF OUT: 0x11822AE0:flt_11822AE0
  118056B0  407C9401                  ADDAW   .D1    A5, A3, A3
  118056B4  648A1402                  LDW     .D1    *A5[A4], A4
  118056B8  64828C02                  LDW     .D1    *A3(10h), A5
  118056BC  008020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  118056C0  2A604802                  MVK     .S2    0FFFF90C0h, B4
  118056C4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118190C0:unk_118190C0
  118056C8  6E2C                      NOP            2
  118056CA  4500                      STDW    .D2    A5:A4, *B4
  118056CC  62A38C00                  BNOP    .S2    B3, 5
