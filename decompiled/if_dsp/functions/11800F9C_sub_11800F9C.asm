; ============================================================================
; Function: sub_11800F9C
; Address:  0x11800F9C - 0x11800FF8 (size=92 bytes, chunks=1)
; ============================================================================

sub_11800F9C:
  11800F9C  58A38001                  MVK     .L1    0, A3
  11800FA0  68C0DF01                  MVKH    .S1    0BF800000h, A3
  11800FA4  3460                      STW     .D1    A3, *A4(0Ch)
  11800FA6  A606                      MVK     .L1    0, A5
  11800FA8  74429002                  STW     .D1    A5, *A4(8)
  11800FAC  A2001004                  SPDP    .S2    B4, B9:B8
  11800FB0  5AA30003                  MVK     .L2    0, B6
  11800FB4  220B2504                  ABSDP   .S2    B9:B8, B9:B8
  11800FB8  00000000                  NOP
  11800FBC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11800FC0  AA7BE303                  MVK     .S2    0FFFFC6F7h, B7
  11800FC4  6A589F03                  MVKH    .S2    3EB00000h, B7
  11800FC8  6A005003                  MVKH    .S2    0A0000000h, B6
  11800FCC  A20A1900                  CMPLTDP .S2    B9:B8, B7:B6, B0
  11800FD0  00000000                  NOP
  11800FD4  76021032            [!B0] STW     .D1    B4, *A4
  11800FD8  A866E632            [!B0] MVK     .S1    0FFFFCCCDh, A5
  11800FDC  68E6DE32            [!B0] MVKH    .S1    0BDCC0000h, A5
  11800FE0  74A29032            [!B0] STW     .D1    A5, *A4(14h)
  11800FE4  74829031            [!B0] STW     .D1    A3, *A4(10h)
  11800FE8  A866E621            [B0]  MVK     .S1    0FFFFCCCDh, A3
  11800FEC  68E69E21            [B0]  MVKH    .S1    3DCC0000h, A3
  11800FF0  74A29021            [B0]  STW     .D1    A3, *A4(14h)
  11800FF4  62A38C00                  BNOP    .S2    B3, 5
