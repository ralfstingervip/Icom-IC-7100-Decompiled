; ============================================================================
; Function: sub_118116D4
; Address:  0x118116D4 - 0x11811738 (size=100 bytes, chunks=1)
; ============================================================================

sub_118116D4:
  118116D4  D80F9001                  MV      .L1    A4, A3
  118116D8  44020C02                  LDH     .D1    *A3, A4
  118116DC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  118116E0  2612                      CMPLT   .L1    0, A4, A0
  118116E2  BAAA                [!A0] BNOP    .S1    loc_11811734, 5  ; XREF OUT: 0x11811734:loc_11811734
  118116E4  64228D02                  LDW     .D1    *A3(24h), A5
  118116E8  2606                      MVK     .L1    0, A4
  118116EA  A707                      MVK     .L2    0, B7
  118116EC  00400010                  DINT
  118116F0  47A2                      MV      .L2    B4, B5
  118116F2  EC84                      LDW     .D1    *A5[A4], A6
  118116F4  C791                      MV      .L2X   A3, B4
  118116F6  C7D2                      MV      .L2X   A5, B6
  118116F8  00200000                  NOP            2
  118116FC  0080A0E6          .fphead n, l, W, BU, br, nosat, 0110101b
  11811700  02BE1804                  MPYSP   .M2X   B5, A6, B8
loc_11811704:
  ; XREF IN: 0x11811724(Code_Near_Jump)
  11811704  00400000                  NOP            3
  11811708  F6EA1804                  STW     .D2    B8, *B6[B7]
  1181170C  6D12                      LDH     .D2    *B4, B6
  1181170E  6E0C                      NOP
  11811710  64228D02                  LDW     .D1    *A3(24h), A5
  11811714  6E2C                      NOP            2
  11811716  F127                      ADD     .L2    1, B7, B7
  11811718  6BC3              ||      ADD     .S2    B6, B6, B6
  1181171A  4026                      ADD     .L1    1, A4, A4
  1181171C  002803ED          .fphead n, l, W, HU, nobr, nosat, 1101000b
  11811720  A9CF              ||      CMPGT   .L2    B6, B7, B0
  11811722  C7D2                      MV      .L2X   A5, B6
  11811724  2181F22F          ||[B0]  BNOP    .S1    loc_11811704, 4  ; XREF OUT: 0x11811704:loc_11811704
  11811728  648A1423          ||[B0]  LDW     .D1    *A5[A4], A6
  1181172C  02BE1804                  MPYSP   .M2X   B5, A6, B8
  11811730  00600010                  RINT
loc_11811734:
  ; XREF IN: 0x118116E2(Code_Near_Jump)
  11811734  62A38C00                  BNOP    .S2    B3, 5
