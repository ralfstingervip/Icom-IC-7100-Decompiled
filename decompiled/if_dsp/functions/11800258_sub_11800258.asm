; ============================================================================
; Function: sub_11800258
; Address:  0x11800258 - 0x118002D4 (size=124 bytes, chunks=1)
; ============================================================================

sub_11800258:
  11800258  DA591000                  CMPGTU  .L2X   2, A4, B0
  1180025C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11800260  58A30022            [B0]  MVK     .L1    0, A4
  11800264  38099001                  INTSPU  .L1    A4, A3
  11800268  58A30002                  MVK     .L1    0, A4
  1180026C  68C01D02                  MVKH    .S1    3B800000h, A4
  11800270  00000000                  NOP
  11800274  008E0C02                  MPYSP   .M1    A4, A3, A4
  11800278  2A66E602                  MVK     .S2    0FFFFCCCCh, B5
  1180027C  AA666602                  MVK     .S2    0FFFFCCCDh, B4
  11800280  6AFE9F02                  MVKH    .S2    3FFC0000h, B5
  11800284  6A666602                  MVKH    .S2    0CCCC0000h, B4
  11800288  A828DC03                  MVK     .S1    0FFFFB851h, A7
  1180028C  B0951004                  MPYSPDP .M1X   A4, B5:B4, A9:A8
  11800290  285C0F03                  MVK     .S1    1EB8h, A6
  11800294  68CF9F03                  MVKH    .S1    3F9E0000h, A7
  11800298  E8C27503                  MVKH    .S1    0EB850000h, A6
  1180029C  00400000                  NOP            3
  118002A0  B0852004                  MPYSPDP .M1    A4, A9:A8, A9:A8
  118002A4  00400000                  NOP            3
  118002A8  B0851808                  MPYSPDP .M1    A4, A7:A6, A17:A16
  118002AC  00400000                  NOP            3
  118002B0  B0852003                  MPYSPDP .M1    A4, A9:A8, A7:A6
  118002B4  00A00000                  NOP            6
  118002B8  18031A03                  ADDDP   .L1    A17:A16, A7:A6, A7:A6
  118002BC  00A00000                  NOP            6
  118002C0  38C19C01                  DPSP    .L1    A7:A6, A3
  118002C4  00400000                  NOP            3
  118002C8  608E0C00                  CMPGTSP .S1    A4, A3, A0
  118002CC  D80F0CC2            [A0]  MV      .L1    A3, A4
  118002D0  62A38C00                  BNOP    .S2    B3, 5
