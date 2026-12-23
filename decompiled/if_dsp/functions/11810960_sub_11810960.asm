; ============================================================================
; Function: sub_11810960
; Address:  0x11810960 - 0x11810A30 (size=208 bytes, chunks=1)
; ============================================================================

sub_11810960:
  11810960  4602                      MV      .L1    A4, A0
  11810962  664A                [!A0] MVK     .L1    0, A4
  11810964  20A166D0          ||[!A0] BNOP    .S1    loc_11810A2C, 5  ; XREF OUT: 0x11810A2C:loc_11810A2C
  11810968  64028001                  LDW     .D1    *A0, A3
  1181096C  F8040003                  SUB     .L1    A0, A0, A7:A6
  11810970  00400000                  NOP            3
  11810974  A0000C02                  SPDP    .S1    A3, A5:A4
  11810978  00000000                  NOP
  1181097C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11810980  A08A9800                  CMPLTDP .S1    A5:A4, A7:A6, A1
  11810984  00000000                  NOP
  11810988  5AA30091            [!A1] MVK     .L2    0, B2
  1181098C  5AA30082            [A1]  MVK     .L2    0, B4
  11810990  8AFF1382            [A1]  SET     .S2    B4, 31, 31, B4
  11810994  00000000                  NOP
  11810998  F87D9081            [A1]  XOR     .L1X   A3, B4, A3
  1181099C  5AA30481            [A1]  MVK     .L2    1, B2
  118109A0  5AA30400                  MVK     .L2    1, B0
  118109A4  00E00325            [B0]  SPLOOPW        0Bh
  118109A8  6EEC                      NOP            8
  118109AA  A606                      MVK     .L1    0, A5
  118109AC  E62E                      SPMASK         0Ah
  118109AE  B302              ||      MVK     .S2    32, B5
  118109B0  2706              ||      MVK     .L2    0, B4
  118109B2  761A              ||      MVK     .D1    0, A4
  118109B4  88BD9602          ||      SET     .S1    A5, 21, 29, A5
  118109B8  E6AE                      SPMASK         2Ah ; '*'
  118109BA  771B              ||      MVK     .D2    0, B6
  118109BC  C03380EB          .fphead n, l, W, BU, nobr, nosat, 1011100b
  118109C0  5BA37C04          ||      MVK     .L2    -1, B8
  118109C4  8B9D9203          ||      SET     .S2    B4, 20, 29, B7
  118109C8  B0651002          ||      MPYSPDP .M1    A3, A5:A4, A5:A4
  118109CC  A2100C08                  SPDP    .S2X   A3, B17:B16
  118109D0  00000000                  NOP
  118109D4  A20A1A02                  CMPLTDP .S2    B17:B16, B7:B6, B4
  118109D8  6E0C                      NOP
  118109DA  D1EE                      ADD     .L2    -1, B5, B5
  118109DC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118109E0  A2E19300          ||      ADD     .S2    -1, B4, B1
  118109E4  7A2F1402                  AND     .L2    B1, B5, B4
  118109E8  39819441            [B1]  DPSP    .L1    A5:A4, A3
  118109EC  4702              ||      MV      .L2    B4, B0
  118109EE  6E2C                      NOP            2
  118109F0  6E0C                      NOP
  118109F2  661C                      SPKERNEL        0,0
  118109F4  5A202004          ||      ADD     .L2    1, B8, B8
  118109F8  00A00000                  NOP            6
  118109FC  000200E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11810A00  58A30042            [B1]  MVK     .L1    0, A4
  11810A04  74020042            [B1]  STW     .D1    A4, *A0
  11810A08  58A30042            [B1]  MVK     .L1    0, A4
  11810A0C  A606                      MVK     .L1    0, A5
  11810A0E  A2FA                      SET     .S1    A5, 31, 31, A5
  11810A10  5AA30041          ||[B1]  MVK     .L2    0, B2
  11810A14  F86D9461            [B2]  XOR     .L1    A3, A5, A3
  11810A18  74028051            [!B1] STW     .D1    A3, *A0
  11810A1C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11810A20  4A102252            [!B1] EXT     .S2    B8, 16, 16, B4
  11810A24  00000000                  NOP
  11810A28  D81F1052            [!B1] MV      .L1X   B4, A4
loc_11810A2C:
  ; XREF IN: 0x11810964(Code_Near_Jump)
  11810A2C  62A38C00                  BNOP    .S2    B3, 5
