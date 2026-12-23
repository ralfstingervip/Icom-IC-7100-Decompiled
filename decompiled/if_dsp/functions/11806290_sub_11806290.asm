; ============================================================================
; Function: sub_11806290
; Address:  0x11806290 - 0x11806374 (size=228 bytes, chunks=1)
; Callees (1):
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
; ============================================================================

sub_11806290:
  ; XREF IN: 0x118169A4(Data_Offset), 0x1182B754(Data_Offset)
  11806290  F735                      STW     .D2    B11, *B15--(8)
  11806292  7735                      STW     .D2    B10, *B15--(8)
  11806294  F731                      STW     .D2    B3, *B15--(8)
  11806296  7725                      STW     .D2    A10, *B15--(8)
  11806298  2A18B002                  MVK     .S2    6030h, B5
  1180629C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  118062A0  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816030:unk_11816030
  118062A4  E6021402                  LDW     .D2    *B5, B4
  118062A8  2A643603                  MVK     .S2    6CC8h, B6
  118062AC  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816CC8:unk_11816CC8
  118062B0  6E2C                      NOP            2
  118062B2  4511                      STW     .D2    B4, *B6
  118062B4  F4021402                  STW     .D2    A4, *B5
  118062B8  08189201                  EXTU    .S1    A4, 16, 24, A3
  118062BC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118062C0  2706                      MVK     .L2    0, B4
  118062C2  8BF5                      SHL     .S2X   A3, 8, B0
  118062C4  6AC01E02                  MVKH    .S2    3D800000h, B4
  118062C8  67CA                [!B0] MVK     .L2    0, B4
  118062CA  A605                      MVK     .L1    0, A3
  118062CC  69C0DF01                  MVKH    .S1    0BF800000h, A3
  118062D0  2A34B105          ||      MVK     .S2    6268h, B11
  118062D4  EBC08805                  MVKH    .S2    11810000h, B11  ; XREF OUT: 0x11816268:unk_11816268
  118062D8  D80F0C05          ||      MV      .L1    A3, A10
  118062DC  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  118062E0  F4022C05                  STW     .D2    A10, *B11
  118062E4  5A802F05                  SUB     .L2    B11, 4, B10
  118062E8  F6022802                  STW     .D2    B4, *B10
  118062EC  08189101                  EXTU    .S1    A4, 8, 24, A3
  118062F0  38098C01                  INTSPU  .L1    A3, A3
  118062F4  5AA30002                  MVK     .L2    0, B4
  118062F8  6A902002                  MVKH    .S2    41200000h, B4
  118062FC  00000000                  NOP
  11806300  5BA30002                  MVK     .L2    0, B4
  11806304  007E1002          ||      MPYSP   .M1X   A3, B4, A4
  11806308  6AFD2202                  MVKH    .S2    45FA0000h, B4
  1180630C  125C1F10                  CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11806310  A0001004                  SPDP    .S1    A4, A9:A8
  11806314  58A30003                  MVK     .L1    0, A6
  11806318  200B2504                  ABSDP   .S1    A9:A8, A9:A8
  1180631C  00000000                  NOP
  11806320  A87BE303                  MVK     .S1    0FFFFC6F7h, A7
  11806324  68589F03                  MVKH    .S1    3EB00000h, A7
  11806328  68005003                  MVKH    .S1    0A0000000h, A6
  1180632C  A00A1900                  CMPLTDP .S1    A9:A8, A7:A6, A0
  11806330  00000000                  NOP
  11806334  280480D1            [!A0] MVK     .S1    8, A3
  11806338  F8528DD1            [!A0] SUB     .L1X   B10, A3, A3
  1180633C  74020CD2            [!A0] STW     .D1    A4, *A3
  11806340  A866E6D1            [!A0] MVK     .S1    0FFFFCCCDh, A3
  11806344  69E6DED1            [!A0] MVKH    .S1    0BDCC0000h, A3
  11806348  427D28D2          ||[!A0] ADDAW   .D2    B10, 3, B4
  1180634C  F40290D1            [!A0] STW     .D2    A3, *B4
  11806350  5A802CD2            [!A0] ADD     .L2    4, B11, B4
  11806354  F40210D5            [!A0] STW     .D2    A10, *B4
  11806358  A866E6C1            [A0]  MVK     .S1    0FFFFCCCDh, A3
  1180635C  69E69EC1            [A0]  MVKH    .S1    3DCC0000h, A3
  11806360  427D28C2          ||[A0]  ADDAW   .D2    B10, 3, B4
  11806364  F40290C1            [A0]  STW     .D2    A3, *B4
  11806368  7765                      LDW     .D2    *++B15(8), A10
  1180636A  F771                      LDW     .D2    *++B15(8), B3
  1180636C  6E2C                      NOP            2
  1180636E  7775                      LDW     .D2    *++B15(8), B10
  11806370  F775                      LDW     .D2    *++B15(8), B11
  11806372  EFA1                      BNOP    .S2    B3, 5
