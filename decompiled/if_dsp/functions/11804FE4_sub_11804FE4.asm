; ============================================================================
; Function: sub_11804FE4
; Address:  0x11804FE4 - 0x11805088 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0x118050B0 (sub_11805088) [Code_Near_Call]
; Callees (2):
;   -> 0x118140C4 (sub_118140C4) [Code_Near_Call]
;   -> 0x11805130 (sub_118050B8) [Code_Near_Jump]
; ============================================================================

sub_11804FE4:
  ; XREF IN: 0x118050B0(Code_Near_Call)
  11804FE4  7735                      STW     .D2    B10, *B15--(8)
  11804FE6  F731                      STW     .D2    B3, *B15--(8)
  11804FE8  F4543C05                  STW     .D2    A10, *B15--(8)
  11804FEC  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11804FF0  524C0002                  ADDK    .S2    152, B4
  11804FF4  4D10                      LDW     .D2    *B4, B4
  11804FF6  03E2                      EXTU    .S2    B4, 7, 31, B0
  11804FF8  20A14D30            [!B0] BNOP    .S1    loc_1180507A, 5  ; XREF OUT: 0x1180507A:loc_1180507A
  11804FFC  000070E4          .fphead p, l, W, BU, nobr, nosat, 0100011b
  11805000  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805004  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805008  5AA30005                  MVK     .L2    0, B10
  1180500C  2A460003                  MVK     .S2    8Ch, B6
  11805010  8A102A05                  SET     .S2    B10, 16, 16, B10
  11805014  00000000                  NOP
  11805018  52460002                  ADDK    .S2    140, B4
  1180501C  E6021002                  LDW     .D2    *B4, B4
  11805020  6E6C                      NOP            4
  11805022  C1C2                      ADD     .L2    B6, B5, B4
  11805024  CAD69202          ||      CLR     .S2    B4, 22, 22, B5
  11805028  F6029002                  STW     .D2    B5, *B4
  1180502C  58A30805                  MVK     .L1    2, A10
  11805030  90141E00                  B       .S1    sub_118140C4  ; XREF OUT: 0x118140C4:sub_118140C4
  11805034  62618901                  ADDKPC  .S2    loc_11805044, B3, 3  ; XREF OUT: 0x11805044:loc_11805044
  11805038  A10C2A02                  SHL     .S1    A10, 10h, A4
  1180503C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11805040  DA0F2802          ||      MV      .L2    B10, B4
loc_11805044:
  ; XREF IN: 0x11805034(Code_Near_Jump)
  11805044  58202805                  ADD     .L1    1, A10, A10
  11805048  D8892800                  CMPGTU  .L1    4, A10, A0
  1180504C  2ABE                [A0]  BNOP    .S1    loc_11805130, 5  ; XREF OUT: 0x11805130:loc_11805130
  1180504E  A605                      MVK     .L1    0, A3
  11805050  3CB28101                  STB     .D2    A3, *B14(1B2h)  ; XREF OUT: 0x1182D6BA:byte_1182D6BA
  11805054  DA1F0C02                  MV      .L2X   A3, B4
  11805058  3EA80502                  STB     .D2    B4, *B14(5A8h)  ; XREF OUT: 0x1182DAB0:byte_1182DAB0
  1180505C  008000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  11805060  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805064  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805068  138F                      MVK     .S2    140, B6
  1180506A  6E4C                      NOP            3
  1180506C  52460002                  ADDK    .S2    140, B4
  11805070  4D10                      LDW     .D2    *B4, B4
  11805072  D1C2                      ADD     .L2    B6, B5, B5
  11805074  6E4C                      NOP            3
  11805076  23D2                      SET     .S2    B4, 22, 22, B4
  11805078  C510                      STW     .D2    B4, *B5
loc_1180507A:
  ; XREF IN: 0x11804FF8(Code_Near_Jump)
  1180507A  7765                      LDW     .D2    *++B15(8), A10
  1180507C  000080EE          .fphead n, l, W, BU, nobr, nosat, 1110100b
  11805080  F771                      LDW     .D2    *++B15(8), B3
  11805082  6E4C                      NOP            3
  11805084  7775                      LDW     .D2    *++B15(8), B10
  11805086  EFA1                      BNOP    .S2    B3, 5
