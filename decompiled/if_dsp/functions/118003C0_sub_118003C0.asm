; ============================================================================
; Function: sub_118003C0
; Address:  0x118003C0 - 0x11800428 (size=104 bytes, chunks=1)
; Callers (32):
;   <- 0x11800AA4 (sub_11800A88) [Code_Near_Call]
;   <- 0x11802100 (sub_11802094) [Code_Near_Call]
;   <- 0x118023F4 (sub_118023CC) [Code_Near_Call]
;   <- 0x11802430 (sub_118023CC) [Code_Near_Call]
;   <- 0x11802600 (sub_11802590) [Code_Near_Call]
;   <- 0x11802630 (sub_11802590) [Code_Near_Call]
;   <- 0x11802660 (sub_11802590) [Code_Near_Call]
;   <- 0x11802D74 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802DA4 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802DD4 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802E04 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802EA0 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802ED0 (sub_11802B88) [Code_Near_Call]
;   <- 0x11802EF4 (sub_11802B88) [Code_Near_Call]
;   <- 0x11809774 (sub_11809720) [Code_Near_Call]
;   <- 0x118097A4 (sub_11809720) [Code_Near_Call]
;   <- 0x118097D4 (sub_11809720) [Code_Near_Call]
;   <- 0x11809A2C (sub_11809720) [Code_Near_Call]
;   <- 0x1180CB58 (sub_1180CAB4) [Code_Near_Call]
;   <- 0x1180CB8C (sub_1180CAB4) [Code_Near_Call]
;   <- 0x1180CBB0 (sub_1180CAB4) [Code_Near_Call]
;   <- 0x1180D860 (sub_1180D844) [Code_Near_Call]
;   <- 0x1180E8D8 (sub_1180E8B0) [Code_Near_Call]
;   <- 0x1180E904 (sub_1180E8B0) [Code_Near_Call]
;   <- 0x1180F4D0 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F500 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F530 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F560 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F590 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F5C0 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F5F0 (sub_1180F498) [Code_Near_Call]
;   <- 0x1180F614 (sub_1180F498) [Code_Near_Call]
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_118003C0:
  ; XREF IN: 0x11800AA4(Code_Near_Call), 0x11802100(Code_Near_Call), 0x118023F4(Code_Near_Call), 0x11802430(Code_Near_Call), 0x11802600(Code_Near_Call), 0x11802630(Code_Near_Call), 0x11802660(Code_Near_Call), 0x11802D74(Code_Near_Call), ... (+26)
  118003C0  F731                      STW     .D2    B3, *B15--(8)
  118003C2  4602                      MV      .L1    A4, A0
  118003C4  100300C0            [A0]  B       .S1    loc_118003D8  ; XREF OUT: 0x118003D8:loc_118003D8
  118003C8  10A02AD0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  118003CC  320A                      MVK     .S1    40, A4
  118003CE  6E4C                      NOP            3
  118003D0  62018501                  ADDKPC  .S2    loc_118003D4, B3, 0  ; XREF OUT: 0x118003D4:loc_118003D4
loc_118003D4:
  ; XREF IN: 0x118003D0(Code_Near_Jump)
  118003D4  4602                      MV      .L1    A4, A0
  118003D6  3AAC                [!A0] BNOP    .S1    loc_11800420, 5  ; XREF OUT: 0x11800420:loc_11800420
loc_118003D8:
  ; XREF IN: 0x118003C4(Code_Near_Jump)
  118003D8  5AA30002                  MVK     .L2    0, B4
  118003DC  008020E5          .fphead n, l, W, BU, br, nosat, 0101001b
  118003E0  56020002                  STH     .D1    B4, *A0
  118003E4  56C20002                  STH     .D1    B4, *A0(0Ch)
  118003E8  58A38001                  MVK     .L1    0, A3
  118003EC  88FD8E01                  SET     .S1    A3, 23, 29, A3
  118003F0  74228001                  STW     .D1    A3, *A0(4)
  118003F4  2AA86102                  MVK     .S2    0FFFFC350h, B4
  118003F8  6B000002                  MVKH    .S2    0, B4
  118003FC  5AA38002          ||      MVK     .L2    0, B5
  11800400  46630002                  STDW    .D1    B5:B4, *A0(18h)
  11800404  28B03C02                  MVK     .S1    7960h, A4
  11800408  69FF7F02                  MVKH    .S1    0FFFE0000h, A4
  1180040C  58A3FC02          ||      MVK     .L1    -1, A5
  11800410  44430002                  STDW    .D1    A5:A4, *A0(10h)
  11800414  D81F9401                  MV      .L1X   B5, A3
  11800418  35428001                  STB     .D1    A3, *A0(2)
  1180041C  00000000          ||      NOP
loc_11800420:
  ; XREF IN: 0x118003D6(Code_Near_Jump)
  11800420  F771                      LDW     .D2    *++B15(8), B3
  11800422  4680              ||      MV      .L1    A0, A4
  11800424  6E6C                      NOP            4
  11800426  EFA1                      BNOP    .S2    B3, 5
