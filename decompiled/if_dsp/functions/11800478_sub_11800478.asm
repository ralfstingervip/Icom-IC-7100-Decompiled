; ============================================================================
; Function: sub_11800478
; Address:  0x11800478 - 0x118004D8 (size=96 bytes, chunks=1)
; ============================================================================

sub_11800478:
  11800478  D80F9001                  MV      .L1    A4, A3
  1180047C  000000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  11800480  44020C02                  LDH     .D1    *A3, A4
  11800484  6E6C                      NOP            4
  11800486  2612                      CMPLT   .L1    0, A4, A0
  11800488  BAAA                [!A0] BNOP    .S1    loc_118004D4, 5  ; XREF OUT: 0x118004D4:loc_118004D4
  1180048A  2707                      MVK     .L2    0, B6
  1180048C  66220D02                  LDW     .D1    *A3(24h), B4
  11800490  DA0F9802                  MV      .L2    B6, B5
  11800494  00400010                  DINT
  11800498  6E2C                      NOP            2
  1180049A  65B4                      STW     .D2    B6, *B4[B5]
  1180049C  0080C0E8          .fphead n, l, W, BU, br, nosat, 1000110b
  118004A0  44020C02                  LDH     .D1    *A3, A4
  118004A4  00000000                  NOP
  118004A8  66228D02                  LDW     .D1    *A3(24h), B5
  118004AC  6E0C                      NOP
  118004AE  C126                      ADD     .L2    1, B5, B4
loc_118004B0:
  ; XREF IN: 0x118004B4(Code_Near_Jump)
  118004B0  4082                      ADD     .L1    A4, A4, A4
  118004B2  289E                      CMPGT   .L1X   A4, B4, A0
  118004B4  130200C0            [A0]  B       .S2    loc_118004B0  ; XREF OUT: 0x118004B0:loc_118004B0
  118004B8  F68A14C3          ||[A0]  STW     .D2    B6, *B5[B4]
  118004BC  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  118004C0  44020C02                  LDH     .D1    *A3, A4
  118004C4  00000000                  NOP
  118004C8  66228D02                  LDW     .D1    *A3(24h), B5
  118004CC  6E0C                      NOP
  118004CE  4126                      ADD     .L2    1, B4, B4
  118004D0  00600010                  RINT
loc_118004D4:
  ; XREF IN: 0x11800488(Code_Near_Jump)
  118004D4  62A38C00                  BNOP    .S2    B3, 5
