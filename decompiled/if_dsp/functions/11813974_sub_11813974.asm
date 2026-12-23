; ============================================================================
; Function: sub_11813974
; Address:  0x11813974 - 0x11813A5C (size=232 bytes, chunks=1)
; Callers (5):
;   <- 0x118130CC (sub_11812F24) [Code_Near_Call]
;   <- 0x118130D4 (sub_11812F24) [Code_Near_Call]
;   <- 0x118130E0 (sub_11812F24) [Code_Near_Call]
;   <- 0x118130EC (sub_11812F24) [Code_Near_Call]
;   <- 0x11813100 (sub_11812F24) [Code_Near_Call]
; ============================================================================

sub_11813974:
  ; XREF IN: 0x118130CC(Code_Near_Call), 0x118130D4(Code_Near_Call), 0x118130E0(Code_Near_Call), 0x118130EC(Code_Near_Call), 0x11813100(Code_Near_Call)
  11813974  F78C                      SUBAW   .D2    B15, 4, B15
  11813976  47B2                      MV      .L2X   A4, B5
  11813978  45DC              ||      STW     .D2    A8, *-B15(8)
  1181397A  55BC                      STW     .D2    A9, *-B15(4)
  1181397C  000810EE          .fphead p, l, W, BU, nobr, nosat, 1110000b
  11813980  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813984  4DAC                      LDW     .D2    *-B15(4), A8
  11813986  A626                      MVK     .L1    1, A5
  11813988  00200000                  NOP            2
  1181398C  50848101                  ADDK    .S1    776, A3
  11813990  E08C1402                  SHL     .S1    A5, A4, A4
  11813994  74020C02                  STW     .D1    A4, *A3
  11813998  6C568101                  LDW     .D2    *B14(558h), A3  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  1181399C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118139A0  4DAC                      LDW     .D2    *-B15(4), A8
  118139A2  C792                      MV      .L2X   A5, B4
  118139A4  00200000                  NOP            2
  118139A8  50208801                  ADDK    .S1    4160, A3
  118139AC  E09C1002                  SHL     .S1X   B4, A4, A4
  118139B0  74020C02                  STW     .D1    A4, *A3
  118139B4  4DDC                      LDW     .D2    *-B15(8), A8
  118139B6  6E6C                      NOP            4
  118139B8  5A2F1002                  AND     .L2    1, B4, B4
  118139BC  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  118139C0  45DC                      STW     .D2    A8, *-B15(8)
  118139C2  4DBC                      LDW     .D2    *-B15(4), A8
  118139C4  26E6                      MVK     .L1    7, A4
  118139C6  6E4C                      NOP            3
  118139C8  5AEF1002                  AND     .L2    7, B4, B4
  118139CC  6E0C                      NOP
  118139CE  3A56                      SHL     .S1X   B4, 2, A3
  118139D0  E06C9001                  SHL     .S1    A4, A3, A3
  118139D4  35EC                      STW     .D2    A7, *-B15(0Ch)
  118139D6  4DBC                      LDW     .D2    *-B15(4), A8
  118139D8  6C560102                  LDW     .D2    *B14(558h), A4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  118139DC  000060E5          .fphead n, l, W, BU, nobr, nosat, 0101011b
  118139E0  00400000                  NOP            3
  118139E4  A0799001                  SHRU    .S1X   B4, 3, A3
  118139E8  417C9001                  ADDAW   .D1    A4, A3, A3
  118139EC  28200102          ||      MVK     .S1    240h, A4
  118139F0  B081                      ADD     .L1    A4, A3, A3
  118139F2  4DFC                      LDW     .D2    *-B15(0Ch), A8
  118139F4  64020C02          ||      LDW     .D1    *A3, A4
  118139F8  989F1002                  ANDN    .L1X   A4, B4, A4
  118139FC  000210E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11813A00  74020C02                  STW     .D1    A4, *A3
  11813A04  E622BC02                  LDW     .D2    *B15(4), B5
  11813A08  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813A0C  7DDC                      LDW     .D2    *-B15(8), A11
  11813A0E  6E2C                      NOP            2
  11813A10  A2691403                  SHRU    .S2    B5, 3, B6
  11813A14  43DC1003                  ADDAW   .D2    B4, B6, B6
  11813A18  2A200102          ||      MVK     .S2    240h, B4
  11813A1C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11813A20  4183                      ADD     .L2    B4, B6, B4
  11813A22  6D10                      LDW     .D2    *B4, B6
  11813A24  5AEF9402                  AND     .L2    7, B5, B5
  11813A28  A24C9402                  SHL     .S2    B5, 2, B5
  11813A2C  E2AC9C02                  SHL     .S2    B7, B5, B5
  11813A30  00000000                  NOP
  11813A34  FAAF9802                  OR      .L2    B5, B6, B5
  11813A38  5510                      STW     .D2    B5, *B4
  11813A3A  3DAC                      LDW     .D2    *-B15(4), A7
  11813A3C  000020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11813A40  6C560102                  LDW     .D2    *B14(558h), A4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813A44  00400000                  NOP            3
  11813A48  E06C9401                  SHL     .S1    A5, A3, A3
  11813A4C  50180802                  ADDK    .S1    4144, A4
  11813A50  74029001                  STW     .D1    A3, *A4
  11813A54  52088007                  ADDK    .S2    16, B15
  11813A58  62A38C00                  BNOP    .S2    B3, 5
