; ============================================================================
; Function: sub_11811204
; Address:  0x11811204 - 0x11811338 (size=308 bytes, chunks=1)
; Callers (1):
;   <- 0x1181140C (dsp_main_loop) [Code_Near_Call]
; Callees (1):
;   -> 0x1180F498 (sub_1180F498) [Code_Near_Call]
; ============================================================================

sub_11811204:
  ; XREF IN: 0x1181140C(Code_Near_Call)
  11811204  F654BC01                  STW     .D2    B3, *B15--(8)
  11811208  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181120C  28338001                  MVK     .S1    66h, A3
  11811210  2A388802                  MVK     .S2    1070h, B5
  11811214  6E2C                      NOP            2
  11811216  41A2                      ADD     .L2    B5, B4, B4
  11811218  F4029001                  STW     .D2    A3, *B4
  1181121C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811220  2FA88502                  LDB     .D2    *B14(5A8h), B5  ; XREF OUT: 0x1182DAB0:byte_1182DAB0
  11811224  29A4B908          ||      MVK     .S1    7348h, A17
  11811228  2A8E8003          ||      MVK     .S2    11Ch, B7
  1181122C  2B746203                  MVK     .S2    0FFFFC4E8h, B6
  11811230  E8C08808          ||      MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11817348:unk_11817348
  11811234  09101200                  EXTU    .S1    A4, 16, 16, A0
  11811238  78301E08          ||      ADD     .L1X   A17, B7, A16
  1181123C  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181C4E8:unk_1181C4E8
  11811240  A2FC1002                  SHL     .S2X   A4, 7, B4
  11811244  A722                      CMPEQ   .L2    1, B5, B0
  11811246  5BC2              ||      ADD     .S2    B6, B4, B5
  11811248  21217930            [!B0] BNOP    .S1    loc_11811332, 1  ; XREF OUT: 0x11811332:loc_11811332
  1181124C  2A600022          ||[B0]  MVK     .S2    0C0h, B4
  11811250  28F2E221            [B0]  MVK     .S1    0FFFFC5E4h, A3
  11811254  5AA300D2            [!A0] MVK     .L2    0, B4
  11811258  E8C08821            [B0]  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181C5E4:unk_1181C5E4
  1181125C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11811260  78709021            [B0]  ADD     .L1X   A3, B4, A3
  11811264  5B904702                  SUB     .L2X   B17, 4, B4
  11811268  C33E9508          ||      ADDAD   .D2    B5, 9, B17
  1181126C  AA03800A          ||      MVK     .S2    7, B21
  11811270  423D110A                  ADDAW   .D2    B4, 9, B20
  11811274  433D9209                  ADDAW   .D2    B4, 11h, B19
  11811278  6E0C              ||      NOP
  1181127A  6E0C              ||      NOP
  1181127C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11811280  E74C                      SPLOOPD        0Ah
  11811282  EFDA              ||      MVC     .S2    B5, ILC
  11811284  433D1309          ||      ADDAW   .D2    B4, 19h, B18
  11811288  5A001503          ||      ADD     .L2    8, B5, B6
  1181128C  E637180B                  LDDW    .D2    *B6++(8), B23:B22
  11811290  E6374402                  LDDW    .D2    *B17++(8), B5:B4
  11811294  6E2C                      NOP            2
  11811296  E62C                      SPMASK         2
  11811298  C7F0              ||      MV      .L2X   A1, B7
  1181129A  E51D                      STW     .D2    B6, *B7++(4)
  1181129C  030828EC          .fphead n, h, W, BU, nobr, nosat, 1100001b
  118112A0  01004300                  SPMASK         D1
  118112A4  41090E04          ||      ADD     .D1    A3, 10h, A8
  118112A8  F6365002          ||      STW     .D2    B4, *B20++(4)
  118112AC  01004300                  SPMASK         D1
  118112B0  417D8F04          ||      ADDAW   .D1    A3, 1Bh, A9
  118112B4  F636CC02          ||      STW     .D2    B5, *B19++(4)
  118112B8  01004300                  SPMASK         D1
  118112BC  41BD8F03          ||      ADDAW   .D1    A3, 1Dh, A7
  118112C0  F636C80B          ||      STW     .D2    B23, *B18++(4)
  118112C4  01000B00                  SPMASK         L2
  118112C8  5B900D04          ||      ADD     .L2X   0Ch, A3, B8
  118112CC  64324003          ||      LDW     .D1    *++A16(4), A6
  118112D0  E62E                      SPMASK         0Ah
  118112D2  C735              ||      MV      .L2X   A3, B9
  118112D4  2B38800F          ||      MVK     .S2    70h, B31
  118112D8  64024102          ||      LDW     .D1    *A16(20h), A4
  118112DC  000300E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118112E0  01000B00                  SPMASK         L2
  118112E4  7BF00F08          ||      ADD     .L2X   B31, A3, B16
  118112E8  6402C201          ||      LDW     .D1    *A16(40h), A3
  118112EC  C09EC101                  ADDAD   .D1    A16, 0Ch, A3
  118112F0  66028C02                  LDW     .D1    *A3, B5
  118112F4  01008300                  SPMASK         D2
  118112F8  4389A604          ||      ADD     .D2    B9, 14h, B9
  118112FC  66020D02          ||      LDW     .D1    *A3(20h), B4
  11811300  64028E02                  LDW     .D1    *A3(40h), A5
  11811304  00000000                  NOP
  11811308  7476A001                  STW     .D1    A3, *A8++(0Ch)
  1181130C  74762402                  STW     .D1    A4, *A9++(0Ch)
  11811310  F676C002                  STW     .D2    B5, *B16++(0Ch)
  11811314  00200000                  NOP            2
  11811318  F6762402                  STW     .D2    B4, *B9++(0Ch)
  1181131C  F4762003                  STW     .D2    A6, *B8++(0Ch)
  11811320  6E0C                      NOP
  11811322  6E0C                      NOP
  11811324  0140C309                  SPKERNEL        57,0
  11811328  74769C02          ||      STW     .D1    A5, *A7++(0Ch)
  1181132C  132FFC1F                  CALLP   .S2    sub_1180F498, B3  ; XREF OUT: 0x1180F498:sub_1180F498
  11811330  8688              ||      MV      .L1    A17, A4
loc_11811332:
  ; XREF IN: 0x11811248(Code_Near_Jump)
  11811332  F771                      LDW     .D2    *++B15(8), B3
  11811334  6E6C                      NOP            4
  11811336  EFA1                      BNOP    .S2    B3, 5
