; ============================================================================
; Function: sub_118029EC
; Address:  0x118029EC - 0x11802B88 (size=412 bytes, chunks=1)
; Callers (3):
;   <- 0x11803348 (sub_11802B88) [Code_Near_Call]
;   <- 0x118035A0 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803BE0 (sub_11802B88) [Code_Near_Call]
; Callees (3):
;   -> 0x11815D80 (sub_11815D80) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_118029EC:
  ; XREF IN: 0x11803348(Code_Near_Call), 0x118035A0(Code_Near_Call), 0x11803BE0(Code_Near_Call)
  118029EC  F736                      STW     .D2    B13, *B15--(8)
  118029EE  7736                      STW     .D2    B12, *B15--(8)
  118029F0  7795                      STDW    .D2    B11:B10, *B15--(8)
  118029F2  F731                      STW     .D2    B3, *B15--(8)
  118029F4  7786                      STDW    .D2    A13:A12, *B15--(8)
  118029F6  7785                      STDW    .D2    A11:A10, *B15--(8)
  118029F8  C209BE07                  SUB     .D2    B15, 16, B15
  118029FC  0000C0E7          .fphead n, l, W, BU, nobr, nosat, 0111110b
  11802A00  6EDA0000                  LDW     .D2    *B14(368h), B0  ; XREF OUT: 0x1182D870:dword_1182D870
  11802A04  4646                      MV      .L1    A4, A10
  11802A06  6E4C                      NOP            3
  11802A08  AB68                [B0]  BNOP    .S2    loc_11802A44, 3  ; XREF OUT: 0x11802A44:loc_11802A44
  11802A0A  67EA              ||[!B0] MVK     .L2    1, B4
  11802A0C  285CC325          ||[B0]  MVK     .S1    0FFFF86B8h, A11
  11802A10  E8C08825            [B0]  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x118186B8:unk_118186B8
  11802A14  7EDA0032            [!B0] STW     .D2    B4, *B14(368h)  ; XREF OUT: 0x1182D870:dword_1182D870
  11802A18  10702600                  B       .S1    sub_11815D80  ; XREF OUT: 0x11815D80:sub_11815D80
  11802A1C  3080C0E0          .fphead n, l, W, BU, br, nosat, 0000110b
  11802A20  2AE00103                  MVK     .S2    3C0h, B6
  11802A24  6AC00803                  MVKH    .S2    11800000h, B6  ; XREF OUT: 0x118003C0:sub_118003C0
  11802A28  285C4302                  MVK     .S1    0FFFF86B8h, A4
  11802A2C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118186B8:unk_118186B8
  11802A30  63018601                  ADDKPC  .S2    loc_11802A38, B3, 0  ; XREF OUT: 0x11802A38:loc_11802A38
  11802A34  320B              ||      MVK     .S1    40, A6
  11802A36  27E6              ||      MVK     .L2    7, B4
loc_11802A38:
  ; XREF IN: 0x11802A30(Code_Near_Jump)
  11802A38  285CC305                  MVK     .S1    0FFFF86B8h, A11
  11802A3C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11802A40  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x118186B8:unk_118186B8
loc_11802A44:
  ; XREF IN: 0x11802A08(Code_Near_Jump)
  11802A44  2EC00200                  LDB     .D2    *B14(2C0h), B0  ; XREF OUT: 0x1182D7C8:byte_1182D7C8
  11802A48  20A14C30            [!B0] BNOP    .S1    loc_11802AD8, 5  ; XREF OUT: 0x11802AD8:loc_11802AD8
  11802A4C  D80F2C06                  MV      .L1    A11, A12
  11802A50  29609601                  MVK     .S1    2CC0h, A3
  11802A54  2BE64202          ||      MVK     .S2    0FFFF85CCh, B4
  11802A58  58A39C0F          ||      MVK     .L1    7, A31
  11802A5C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11802A60  29AC0802                  MVK     .S1    1158h, A4
  11802A64  EBC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185CC:unk_118185CC
  11802A68  D80FFC06          ||      MV      .L1    A31, A13
  11802A6C  69C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822CC0:flt_11822CC0
  11802A70  5B809306          ||      SUB     .L2    B4, 4, B13
  11802A74  A2811006          ||      ADD     .S2    4, B4, B12
  11802A78  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11821158:flt_11821158
  11802A7C  DA1F8C05                  MV      .L2X   A3, B11
  11802A80  DA1F1005                  MV      .L2X   A4, B10
  11802A84  E636AC02                  LDW     .D2    *B11++(4), B5
  11802A88  2AE64202                  MVK     .S2    0FFFF85CCh, B4
  11802A8C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118185CC:unk_118185CC
  11802A90  6E2C                      NOP            2
  11802A92  5510                      STW     .D2    B5, *B4
  11802A94  F6023405                  STW     .D2    B10, *B13
  11802A98  5AA30C02                  MVK     .L2    3, B4
  11802A9C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11802AA0  D6023002                  STH     .D2    B4, *B12
  11802AA4  F6223C05                  STW     .D2    B10, *B15(4)
  11802AA8  F642BC02                  STW     .D2    B5, *B15(8)
  11802AAC  D6C23C02                  STH     .D2    B4, *B15(0Ch)
  11802AB0  1047FB0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11802AB4  5A803C02                  ADD     .L2    4, B15, B4
  11802AB8  62418801                  ADDKPC  .S2    loc_11802AC0, B3, 2  ; XREF OUT: 0x11802AC0:loc_11802AC0
  11802ABC  D80F3002                  MV      .L1    A12, A4
loc_11802AC0:
  ; XREF IN: 0x11802AB8(Code_Near_Jump)
  11802AC0  59E03700                  SUB     .L1    A13, 1, A0
  11802AC4  51140006          ||      ADDK    .S1    40, A12
  11802AC8  53180005          ||      ADDK    .S2    48, B10
  11802ACC  C029B406          ||      SUB     .D1    A13, 1, A13
  11802AD0  AAB8                [A0]  BNOP    .S1    loc_11802B84, 5  ; XREF OUT: 0x11802B84:loc_11802B84
  11802AD2  2706                      MVK     .L2    0, B4
  11802AD4  3EC00202                  STB     .D2    B4, *B14(2C0h)  ; XREF OUT: 0x1182D7C8:byte_1182D7C8
loc_11802AD8:
  ; XREF IN: 0x11802A48(Code_Near_Jump)
  11802AD8  28003002                  MVK     .S1    6000h, A4
  11802ADC  008000E2          .fphead n, l, W, BU, br, nosat, 0010000b
  11802AE0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816000:unk_11816000
  11802AE4  3C00                      LDW     .D1    *A4, A3
  11802AE6  6E6C                      NOP            4
  11802AE8  82C9                      EXTU    .S1    A3, 14, 31, A0
  11802AEA  6AAC                [A0]  BNOP    .S1    loc_11802B42, 5  ; XREF OUT: 0x11802B42:loc_11802B42
  11802AEC  64A29201                  LDW     .D1    *A4(54h), A3
  11802AF0  3392                      MVK     .S2    52, B4
  11802AF2  6E4C                      NOP            3
  11802AF4  08188D02                  EXTU    .S1    A3, 8, 24, A5
  11802AF8  6E0C                      NOP
  11802AFA  899E                      CMPLT   .L2X   B4, A5, B0
  11802AFC  0080C0EA          .fphead n, l, W, BU, br, nosat, 1010110b
  11802B00  C9170E23            [B0]  CLR     .S1    A3, 16, 23, A6
  11802B04  E78A              ||[B0]  MVK     .L2    0, B5
  11802B06  E68A              ||[B0]  MVK     .L1    0, A5
  11802B08  2A2A0022          ||[B0]  MVK     .S2    54h, B4
  11802B0C  6B1A8022            [B0]  MVKH    .S2    340000h, B5
  11802B10  7B901022          ||[B0]  ADD     .L2X   B4, A4, B4
  11802B14  C8170E22          ||[B0]  CLR     .S1    A3, 16, 23, A4
  11802B18  FBBF9822            [B0]  OR      .L2X   B5, A6, B5
  11802B1C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11802B20  681A8022          ||[B0]  MVKH    .S1    340000h, A5
  11802B24  F7029022            [B0]  STW     .D2    B5, *B4
  11802B28  F8AF9021          ||[B0]  OR      .L1    A5, A4, A3
  11802B2C  93040000                  B       .S2    loc_11802B44  ; XREF OUT: 0x11802B44:loc_11802B44
  11802B30  28B41202          ||      MVK     .S1    2568h, A4
  11802B34  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822568:flt_11822568
  11802B38  08188D01                  EXTU    .S1    A3, 8, 24, A3
  11802B3C  248A8C01                  LDB     .D1    *A3[A4], A3
  11802B40  6E2C                      NOP            2
loc_11802B42:
  ; XREF IN: 0x11802AEA(Code_Near_Jump)
  11802B42  A6A5                      MVK     .L1    5, A3
loc_11802B44:
  ; XREF IN: 0x11802B2C(Code_Near_Jump)
  11802B44  909DFB0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11802B48  62018801                  ADDKPC  .S2    loc_11802B60, B3, 0  ; XREF OUT: 0x11802B60:loc_11802B60
  11802B4C  A0AC0C02                  SHL     .S1    A3, 5, A4
  11802B50  407E9001                  ADDAD   .D1    A4, A3, A3
  11802B54  78600D02                  ADD     .L1    A11, A3, A4
  11802B58  DA1F2802                  MV      .L2X   A10, B4
  11802B5C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
loc_11802B60:
  ; XREF IN: 0x11802B48(Code_Near_Jump)
  11802B60  5AA30002                  MVK     .L2    0, B4
  11802B64  6A602002                  MVKH    .S2    40C00000h, B4
  11802B68  00000000                  NOP
  11802B6C  009E1002                  MPYSP   .M1X   A4, B4, A4
  11802B70  52088007                  ADDK    .S2    16, B15
  11802B74  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11802B76  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11802B78  F771                      LDW     .D2    *++B15(8), B3
  11802B7A  6E0C                      NOP
  11802B7C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11802B80  77D5                      LDDW    .D2    *++B15(8), B11:B10
  11802B82  7776                      LDW     .D2    *++B15(8), B12
loc_11802B84:
  ; XREF IN: 0x11802AD0(Code_Near_Jump)
  11802B84  F776                      LDW     .D2    *++B15(8), B13
  11802B86  EFA1                      BNOP    .S2    B3, 5
