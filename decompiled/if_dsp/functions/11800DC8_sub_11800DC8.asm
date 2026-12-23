; ============================================================================
; Function: sub_11800DC8
; Address:  0x11800DC8 - 0x11800EEE (size=294 bytes, chunks=1)
; Callees (3):
;   -> 0x11800F94 (sub_11800EEE) [Code_Near_Jump]
;   -> 0x11800EF4 (sub_11800EEE) [Code_Near_Jump]
;   -> 0x11800F64 (sub_11800EEE) [Code_Near_Jump]
; ============================================================================

sub_11800DC8:
  ; XREF IN: 0x118072F4(Data_Offset), 0x11807304(Data_Offset)
  11800DC8  F7CC                      SUBAW   .D2    B15, 6, B15
  11800DCA  4603                      MV      .L1    A6, A0
  11800DCC  20A1EAD0            [!A0] BNOP    .S1    loc_11800F94, 5  ; XREF OUT: 0x11800F94:loc_11800F94
  11800DD0  2A9C1603                  MVK     .S2    2D38h, B6
  11800DD4  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822D38:flt_11822D38
  11800DD8  4D31                      LDDW    .D2    *B6(8), B5:B4
  11800DDA  6D11                      LDDW    .D2    *B6, B7:B6
  11800DDC  000084E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000100b
  11800DE0  5A003D04                  ADD     .L2    8, B15, B8
  11800DE4  00200000                  NOP            2
  11800DE8  C6232002                  STDW    .D2    B5:B4, *B8(8)
  11800DEC  C6032003                  STDW    .D2    B7:B6, *B8
  11800DF0  2F790400                  LDB     .D2    *B14(479h), B0  ; XREF OUT: 0x1182D981:byte_1182D981
  11800DF4  58A38001          ||      MVK     .L1    0, A3
  11800DF8  6E1F0102                  LDW     .D2    *B14(47Ch), B4  ; XREF OUT: 0x1182D984:dword_1182D984
  11800DFC  D80F0C02                  MV      .L1    A3, A4
  11800E00  00200000                  NOP            2
  11800E04  3C790422            [B0]  STB     .D2    A4, *B14(479h)  ; XREF OUT: 0x1182D981:byte_1182D981
  11800E08  DA1F0C22            [B0]  MV      .L2X   A3, B4
  11800E0C  2908B003                  MVK     .S1    6010h, A7
  11800E10  6FE98002          ||      LDW     .D2    *B14(3A4h), B5  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  11800E14  2B449704          ||      MVK     .S2    2E88h, B9
  11800E18  DA1F8003          ||      MV      .L2X   A0, B7
  11800E1C  E9C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11816010:unk_11816010
  11800E20  6BC18804          ||      MVKH    .S2    11820000h, B9  ; XREF OUT: 0x11822E88:flt_11822E88
  11800E24  6E20010A          ||      LDW     .D2    *B14(480h), B20  ; XREF OUT: 0x1182D988:dword_1182D988
  11800E28  C19D1C03                  SUBAW   .D1    A7, 4, A6
  11800E2C  A9991904          ||      MVK     .S1    3333h, A8
  11800E30  2A4C1708          ||      MVK     .S2    2E98h, B16
  11800E34  65029C02                  LDW     .D1    *A7, A5
  11800E38  E9D91F04          ||      MVKH    .S1    3FB30000h, A8
  11800E3C  6AC10808          ||      MVKH    .S2    11820000h, B16  ; XREF OUT: 0x11822E98:flt_11822E98
  11800E40  64029803                  LDW     .D1    *A6, A7
  11800E44  28FF7F02                  MVK     .S1    0FFFFFFFEh, A4
  11800E48  E8BF5F02                  MVKH    .S1    0BF7F0000h, A4
  11800E4C  02BE2004                  MPYSP   .M2X   B5, A8, B8
  11800E50  A3591403                  SHRU    .S2X   A5, 2, B6
  11800E54  A0499402          ||      SHRU    .S1    A5, 2, A5
  11800E58  598F9504                  AND     .L1    12, A5, A9
  11800E5C  09FF9D00          ||      EXTU    .S1    A7, 15, 31, A1
  11800E60  5B8F1903          ||      AND     .L2    12, B6, B6
  11800E64  011E9503          ||      MPYSP   .M1X   A8, B5, A7
  11800E68  40808002          ||      MVK     .D1    4, A5
  11800E6C  91120080            [A1]  B       .S1    loc_11800EF4  ; XREF OUT: 0x11800EF4:loc_11800EF4
  11800E70  7A209902          ||      ADD     .L2    B9, B6, B5
  11800E74  7B102603                  ADD     .L2X   B16, A9, B6
  11800E78  E6021493          ||[!A1] LDW     .D2    *B5, B6
  11800E7C  E6029888            [A1]  LDW     .D2    *B6, B17
  11800E80  4606                      MV      .L1    A4, A8
  11800E82  C6C2                      MV      .L1    A5, A6
  11800E84  58E01B92            [!A1] SUB     .L1    A6, 1, A4
  11800E88  01A08302                  SPLOOPD        6
  11800E8C  DB0FD004          ||      MV      .L2    B20, B9
  11800E90  A2139006          ||      MVC     .S2    A4, ILC
  11800E94  1BC21002                  ADDSP   .L2    B6, B4, B4
  11800E98  423C3D02          ||      ADDAW   .D2    B15, B9, B4
  11800E9C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11800EA0  672C                      SPMASK         1
  11800EA2  C6B3              ||      MV      .L1X   B7, A5
  11800EA4  7D50              ||      LDW     .D2    *B4(8), B7
  11800EA6  E72C                      SPMASK         3
  11800EA8  C7B1              ||      MV      .L2X   A3, B5
  11800EAA  067A              ||      MV      .L1X   B20, A3
  11800EAC  58200C02                  ADD     .L1    1, A3, A4
  11800EB0  596F9001                  AND     .L1    3, A4, A3
  11800EB4  628E1400          ||      CMPGTSP .S2    B4, B5, B0
  11800EB8  5B7F9004                  AND     .L2X   3, A4, B9
  11800EBC  1B00E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  11800EC0  A2061422          ||[B0]  MV      .S2    B5, B4
  11800EC4  A38E1408                  CMPLTSP .S2    B4, B5, B16
  11800EC8  028E9C03          ||      MPYSP   .M2    B4, B7, B7
  11800ECC  00400000                  NOP            3
  11800ED0  020E9D03                  MPYSP   .M2    B8, B7, B7
  11800ED4  6E2C                      NOP            2
  11800ED6  6E0C                      NOP
  11800ED8  661C                      SPKERNEL        0,0
  11800EDA  F41C              ||      STW     .D1    B7, *A5++(4)
  11800EDC  001000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11800EE0  6E0C                      NOP
  11800EE2  8791                      MV      .L2X   A3, B4
  11800EE4  00000000                  NOP
  11800EE8  22814200                  BNOP    .S2    loc_11800F64, 4  ; XREF OUT: 0x11800F64:loc_11800F64
  11800EEC  47E0                      MV      .L2    B0, B7
