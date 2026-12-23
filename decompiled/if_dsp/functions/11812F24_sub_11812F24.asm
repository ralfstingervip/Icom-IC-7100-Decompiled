; ============================================================================
; Function: sub_11812F24
; Address:  0x11812F24 - 0x11813134 (size=528 bytes, chunks=1)
; Callers (1):
;   <- 0x11811FC4 (dsp_init) [Code_Near_Call]
; Callees (9):
;   -> 0x11815720 (sub_11815720) [Code_Near_Call]
;   -> 0x118132B4 (sub_118132B4) [Code_Near_Call]
;   -> 0x11813134 (sub_11813134) [Code_Near_Call]
;   -> 0x11813448 (sub_11813448) [Code_Near_Call]
;   -> 0x118134B0 (sub_118134B0) [Code_Near_Call]
;   -> 0x1181352C (sub_1181352C) [Code_Near_Call]
;   -> 0x11813974 (sub_11813974) [Code_Near_Call]
;   -> 0x11813938 (sub_11813938) [Code_Near_Call]
;   -> 0x11813878 (sub_11813878) [Code_Near_Call]
; ============================================================================

sub_11812F24:
  ; XREF IN: 0x11811FC4(Code_Near_Call)
  11812F24  F694BC01                  STW     .D2    B3, *B15--(10h)
  11812F28  F4623C05                  STW     .D2    A10, *B15(0Ch)
  11812F2C  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11812F30  26FE                      MVK     .L1    31, A4
  11812F32  6E4C                      NOP            3
  11812F34  50048801                  ADDK    .S1    4104, A3
  11812F38  74020C02                  STW     .D1    A4, *A3
  11812F3C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11812F40  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11812F44  00600000                  NOP            4
  11812F48  50208801                  ADDK    .S1    4160, A3
  11812F4C  74020C02                  STW     .D1    A4, *A3
  11812F50  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11812F54  00600000                  NOP            4
  11812F58  502C8801                  ADDK    .S1    4184, A3
  11812F5C  74020C02                  STW     .D1    A4, *A3
  11812F60  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11812F64  47B2                      MV      .L2X   A4, B5
  11812F66  6E4C                      NOP            3
  11812F68  52380802                  ADDK    .S2    4208, B4
  11812F6C  F6029002                  STW     .D2    B5, *B4
  11812F70  2A786202                  MVK     .S2    0FFFFC4F0h, B4
  11812F74  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181C4F0:unk_1181C4F0
  11812F78  28800003                  MVK     .S1    100h, A6
  11812F7C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11812F80  13F40410                  CALLP   .S2    sub_11815720, B3  ; XREF OUT: 0x11815720:sub_11815720
  11812F84  4692              ||      MV      .L1X   B4, A4
  11812F86  2706              ||      MVK     .L2    0, B4
  11812F88  4602                      MV      .L1    A4, A0
  11812F8A  3AF5                [!A0] BNOP    .S1    loc_11813128, 5  ; XREF OUT: 0x11813128:loc_11813128
  11812F8C  28F86202                  MVK     .S1    0FFFFC5F0h, A4
  11812F90  28C00003                  MVK     .S1    180h, A6
  11812F94  13F40410                  CALLP   .S2    sub_11815720, B3  ; XREF OUT: 0x11815720:sub_11815720
  11812F98  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C5F0:unk_1181C5F0
  11812F9C  0480C0E0          .fphead n, l, W, BU, br, nosat, 0000110b
  11812FA0  2706              ||      MVK     .L2    0, B4
  11812FA2  4602                      MV      .L1    A4, A0
  11812FA4  20A1C4D0            [!A0] BNOP    .S1    loc_11813128, 5  ; XREF OUT: 0x11813128:loc_11813128
  11812FA8  28B86302                  MVK     .S1    0FFFFC770h, A4
  11812FAC  28A00003                  MVK     .S1    140h, A6
  11812FB0  13F00410                  CALLP   .S2    sub_11815720, B3  ; XREF OUT: 0x11815720:sub_11815720
  11812FB4  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C770:unk_1181C770
  11812FB8  2706              ||      MVK     .L2    0, B4
  11812FBA  4602                      MV      .L1    A4, A0
  11812FBC  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11812FC0  20A1B4D0            [!A0] BNOP    .S1    loc_11813128, 5  ; XREF OUT: 0x11813128:loc_11813128
  11812FC4  28586402                  MVK     .S1    0FFFFC8B0h, A4
  11812FC8  28A00003                  MVK     .S1    140h, A6
  11812FCC  13EC0410                  CALLP   .S2    sub_11815720, B3  ; XREF OUT: 0x11815720:sub_11815720
  11812FD0  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C8B0:unk_1181C8B0
  11812FD4  2706              ||      MVK     .L2    0, B4
  11812FD6  4602                      MV      .L1    A4, A0
  11812FD8  3AED                [!A0] BNOP    .S1    loc_11813128, 5  ; XREF OUT: 0x11813128:loc_11813128
  11812FDA  2706                      MVK     .L2    0, B4
  11812FDC  008000EC          .fphead n, l, W, BU, br, nosat, 1100000b
  11812FE0  45BC                      STW     .D2    A8, *-B15(4)
  11812FE2  D312                      MVK     .S2    80, B5
  11812FE4  FA8A1400                  CMPLT   .L2    B4, B5, B0
  11812FE8  20A11630            [!B0] BNOP    .S1    loc_1181300C, 5  ; XREF OUT: 0x1181300C:loc_1181300C
loc_11812FEC:
  ; XREF IN: 0x11813008(Code_Near_Jump)
  11812FEC  2AE43903                  MVK     .S2    73C8h, B6
  11812FF0  EBC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x118173C8:unk_118173C8
  11812FF4  A706              ||      MVK     .L2    0, B5
  11812FF6  5597                      STH     .D2    B5, *B6[B4]
  11812FF8  4DBC                      LDW     .D2    *-B15(4), A8
  11812FFA  4126                      ADD     .L2    1, B4, B4
  11812FFC  000032EC          .fphead p, l, W, BU, nobr, nosat, 1100001b
  11813000  45BC                      STW     .D2    A8, *-B15(4)
  11813002  D312                      MVK     .S2    80, B5
  11813004  FA8A1400                  CMPLT   .L2    B4, B5, B0
  11813008  20A1F62F            [B0]  BNOP    .S1    loc_11812FEC, 5  ; XREF OUT: 0x11812FEC:loc_11812FEC
loc_1181300C:
  ; XREF IN: 0x11812FE8(Code_Near_Jump)
  1181300C  2AB8E202                  MVK     .S2    0FFFFC570h, B5
  11813010  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x1181C570:unk_1181C570
  11813014  5BA32004                  MVK     .L2    8, B8
  11813018  28200002          ||      MVK     .S1    40h, A4
  1181301C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11813020  F8B21002                  SUB     .L1X   B5, A4, A4
  11813024  C11D9201                  SUBAW   .D1    A4, 10h, A3
  11813028  C31E1502          ||      ADDAD   .D2    B5, 8, B4
  1181302C  D81F2005          ||      MV      .L1X   B8, A10
  11813030  C31D1603                  SUBAW   .D2    B5, 10h, B6
  11813034  D91F1403          ||      MV      .L1X   B5, A6
  11813038  00000000          ||      NOP
  1181303C  D91F1004                  MV      .L1X   B4, A8
  11813040  6D600102          ||      LDW     .D2    *B14(580h), A4  ; XREF OUT: 0x1182DA88:pMCASP0_DATA_RX
  11813044  5B27              ||      CALLP   .S2    sub_118132B4, B3  ; XREF OUT: 0x118132B4:sub_118132B4
  11813046  C791              ||      MV      .L2X   A3, B4
  11813048  2B886303                  MVK     .S2    0FFFFC710h, B6
  1181304C  28F86202          ||      MVK     .S1    0FFFFC5F0h, A4
  11813050  6D5F0104                  LDW     .D2    *B14(57Ch), A8  ; XREF OUT: 0x1182DA84:pMCASP0_DATA_TX
  11813054  EBC00803          ||      MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181C710:unk_1181C710
  11813058  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C5F0:unk_1181C5F0
  1181305C  048040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  11813060  5BA33004                  MVK     .L2    12, B8
  11813064  C19E1103          ||      ADDAD   .D1    A4, 0Ch, A6
  11813068  C31D1B02          ||      SUBAW   .D2    B6, 18h, B4
  1181306C  5B0D              ||      CALLP   .S2    sub_11813134, B3  ; XREF OUT: 0x11813134:sub_11813134
  1181306E  3383                      MVK     .S2    36, B6
  11813070  9B3E                      CALLP   .S2    sub_11813448, B3  ; XREF OUT: 0x11813448:sub_11813448
  11813072  2687              ||      MVK     .L1    4, A6
  11813074  7D670112          ||      ADDAW   .D1X   B14, 167h, A4
  11813078  6F610102          ||      LDW     .D2    *B14(584h), B4  ; XREF OUT: 0x1182DA8C:pMCASP1_DATA_TX
  1181307C  008300E3          .fphead n, l, W, BU, br, nosat, 0011000b
  11813080  A9010004          ||      MVK     .S1    3, A8
  11813084  5AA31804          ||      MVK     .L2    6, B8
  11813088  2AB86302                  MVK     .S2    0FFFFC770h, B4
  1181308C  AA130003                  MVK     .S2    27h, B6
  11813090  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181C770:unk_1181C770
  11813094  280C0004          ||      MVK     .S1    18h, A8
  11813098  1B43                      CALLP   .S2    sub_118134B0, B3  ; XREF OUT: 0x118134B0:sub_118134B0
  1181309A  2627              ||      MVK     .L1    1, A6
  1181309C  00B000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  118130A0  29A00005          ||      MVK     .S1    140h, A10
  118130A4  6D630102          ||      LDW     .D2    *B14(58Ch), A4  ; XREF OUT: 0x1182DA94:pI2C0_ICDRR
  118130A8  5AA31C04          ||      MVK     .L2    7, B8
  118130AC  28586402                  MVK     .S1    0FFFFC8B0h, A4
  118130B0  A90D0004                  MVK     .S1    1Bh, A8
  118130B4  33C3              ||      MVK     .S2    38, B6
  118130B6  2627                      MVK     .L1    1, A6
  118130B8  6F640102          ||      LDW     .D2    *B14(590h), B4  ; XREF OUT: 0x1182DA98:pI2C1_ICDXR
  118130BC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118130C0  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C8B0:unk_1181C8B0
  118130C4  5BA32004          ||      MVK     .L2    8, B8
  118130C8  928D0010          ||      CALLP   .S2    sub_1181352C, B3  ; XREF OUT: 0x1181352C:sub_1181352C
  118130CC  93160110                  CALLP   .S2    sub_11813974, B3  ; XREF OUT: 0x11813974:sub_11813974
  118130D0  2606              ||      MVK     .L1    0, A4
  118130D2  2706              ||      MVK     .L2    0, B4
  118130D4  93160110                  CALLP   .S2    sub_11813974, B3  ; XREF OUT: 0x11813974:sub_11813974
  118130D8  2626              ||      MVK     .L1    1, A4
  118130DA  2706              ||      MVK     .L2    0, B4
  118130DC  001100EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  118130E0  93120110                  CALLP   .S2    sub_11813974, B3  ; XREF OUT: 0x11813974:sub_11813974
  118130E4  290C0002          ||      MVK     .S1    18h, A4
  118130E8  5AA30002          ||      MVK     .L2    0, B4
  118130EC  93120110                  CALLP   .S2    sub_11813974, B3  ; XREF OUT: 0x11813974:sub_11813974
  118130F0  A90D0002          ||      MVK     .S1    1Bh, A4
  118130F4  5BA30002          ||      MVK     .L2    0, B4
  118130F8  01000000          ||      NOP
  118130FC  00000000          ||      NOP
  11813100  930E0110                  CALLP   .S2    sub_11813974, B3  ; XREF OUT: 0x11813974:sub_11813974
  11813104  59A30C02          ||      MVK     .L1    3, A4
  11813108  5AA30002          ||      MVK     .L2    0, B4
  1181310C  13070110                  CALLP   .S2    sub_11813938, B3  ; XREF OUT: 0x11813938:sub_11813938
  11813110  58A30402          ||      MVK     .L1    1, A4
  11813114  13070110                  CALLP   .S2    sub_11813938, B3  ; XREF OUT: 0x11813938:sub_11813938
  11813118  59A30802          ||      MVK     .L1    2, A4
  1181311C  00000000          ||      NOP
  11813120  9B75                      CALLP   .S2    sub_11813878, B3  ; XREF OUT: 0x11813878:sub_11813878
  11813122  2626              ||      MVK     .L1    1, A4
  11813124  9B75                      CALLP   .S2    sub_11813878, B3  ; XREF OUT: 0x11813878:sub_11813878
  11813126  2646              ||      MVK     .L1    2, A4
loc_11813128:
  ; XREF IN: 0x11812F8A(Code_Near_Jump), 0x11812FA4(Code_Near_Jump), 0x11812FC0(Code_Near_Jump), 0x11812FD8(Code_Near_Jump)
  11813128  E4623C05                  LDW     .D2    *B15(0Ch), A10
  1181312C  E692BC01                  LDW     .D2    *++B15(10h), B3
  11813130  62A38C00                  BNOP    .S2    B3, 5
