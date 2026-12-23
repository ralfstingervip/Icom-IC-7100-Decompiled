; ============================================================================
; Function: sub_1180F230
; Address:  0x1180F230 - 0x1180F2E0 (size=176 bytes, chunks=1)
; ============================================================================

sub_1180F230:
  1180F230  4602                      MV      .L1    A4, A0
  1180F232  7AD7                [!A0] BNOP    .S1    loc_1180F2DA, 5  ; XREF OUT: 0x1180F2DA:loc_1180F2DA
  1180F234  58A300D2          ||[!A0] MVK     .L1    0, A4
  1180F238  5AEF9102                  AND     .L2    15, B4, B5
  1180F23C  008200E3          .fphead n, l, W, BU, br, nosat, 0011000b
  1180F240  0A181703                  EXTU    .S2    B5, 24, 24, B6
  1180F244  64220002                  LDW     .D1    *A0(4), A4
  1180F248  280C8B01                  MVK     .S1    1618h, A3
  1180F24C  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11821618:flt_11821618
  1180F250  5AA38403                  MVK     .L2    1, B7
  1180F254  5AEF9002                  AND     .L2    7, B4, B5
  1180F258  048A8C01                  LDHU    .D1    *A3[A4], A3
  1180F25C  42BA9C02                  ADDAH   .D2    B7, B5, B5
  1180F260  00400000                  NOP            3
  1180F264  82BD8C02                  MPYSU   .M2X   B5, A3, B5
  1180F268  6E0C                      NOP
  1180F26A  D126                      ADD     .L2    1, B5, B5
  1180F26C  A2699402                  SHRU    .S2    B5, 3, B5
  1180F270  5A0F1100                  AND     .L2    8, B4, B0
  1180F274  64028031            [!B0] LDW     .D1    *A0, A3
  1180F278  78709431            [!B0] ADD     .L1X   A3, B5, A3
  1180F27C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  1180F280  64028021            [B0]  LDW     .D1    *A0, A3
  1180F284  F8709421            [B0]  SUB     .L1X   A3, B5, A3
  1180F288  2A004002                  MVK     .S2    0FFFF8000h, B4
  1180F28C  6E0C                      NOP
  1180F28E  187E                      CMPLT   .L1X   A3, B4, A1
  1180F290  2800C081            [A1]  MVK     .S1    0FFFF8000h, A3
  1180F294  2706                      MVK     .L2    0, B4
  1180F296  23EA                      SET     .S2    B4, 15, 15, B4
  1180F298  FA980C00                  CMPGT   .L2X   B4, A3, B0
  1180F29C  000010E5          .fphead p, l, W, BU, nobr, nosat, 0101000b
  1180F2A0  A8FFBF31            [!B0] MVK     .S1    7FFFh, A3
  1180F2A4  74028001                  STW     .D1    A3, *A0
  1180F2A8  2A641702                  MVK     .S2    2EC8h, B4
  1180F2AC  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822EC8:flt_11822EC8
  1180F2B0  4D97                      LDB     .D2    *B6[B4], B4
  1180F2B2  6E6C                      NOP            4
  1180F2B4  4092                      ADD     .L1X   A4, B4, A4
  1180F2B6  6E0C                      NOP
  1180F2B8  DA181000                  CMPGT   .L2X   0, A4, B0
  1180F2BC  000001E6          .fphead n, l, W, HU, nobr, nosat, 0110000b
  1180F2C0  668A                [B0]  MVK     .L1    0, A4
  1180F2C2  E688                [B0]  MVK     .L1    0, A1
  1180F2C4  282C8032          ||[!B0] MVK     .S1    58h, A5
  1180F2C8  F8889430            [!B0] CMPGT   .L1    A4, A5, A1
  1180F2CC  23A10A00                  BNOP    .S2    loc_1180F2D4, 5  ; XREF OUT: 0x1180F2D4:loc_1180F2D4
  1180F2D0  282C0082          ||[A1]  MVK     .S1    58h, A4
loc_1180F2D4:
  ; XREF IN: 0x1180F2CC(Code_Near_Jump)
  1180F2D4  74220002                  STW     .D1    A4, *A0(4)
  1180F2D8  E281                      EXT     .S1    A3, 16, 16, A3
loc_1180F2DA:
  ; XREF IN: 0x1180F232(Code_Near_Jump)
  1180F2DA  EFA1                      BNOP    .S2    B3, 5
  1180F2DC  020020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
