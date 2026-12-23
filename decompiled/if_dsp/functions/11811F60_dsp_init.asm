; ============================================================================
; Function: dsp_init
; Address:  0x11811F60 - 0x11812020 (size=192 bytes, chunks=1)
; Callers (1):
;   <- 0x118145E4 (main) [Code_Near_Call]
; Callees (15):
;   -> 0x11815720 (sub_11815720) [Code_Near_Call]
;   -> 0x118143EC (sub_118143EC) [Code_Near_Call]
;   -> 0x11812328 (sub_11812328) [Code_Near_Call]
;   -> 0x118120D0 (sub_118120D0) [Code_Near_Call]
;   -> 0x11812020 (sub_11812020) [Code_Near_Call]
;   -> 0x11812060 (sub_11812060) [Code_Near_Call]
;   -> 0x118120AC (sub_118120AC) [Code_Near_Call]
;   -> 0x11813AEC (sub_11813AEC) [Code_Near_Call]
;   -> 0x118141F0 (sub_118141F0) [Code_Near_Call]
;   -> 0x11812F24 (sub_11812F24) [Code_Near_Call]
;   -> 0x11812658 (sub_11812658) [Code_Near_Call]
;   -> 0x11811C2C (sub_11811C2C) [Code_Near_Call]
;   -> 0x11811604 (sub_11811604) [Code_Near_Call]
;   -> 0x11811BA8 (sub_11811BA8) [Code_Near_Call]
;   -> 0x11811B40 (sub_11811B40) [Code_Near_Call]
; ============================================================================

dsp_init:
  ; XREF IN: 0x118145E4(Code_Near_Call)
  11811F60  F654BC01                  STW     .D2    B3, *B15--(8)
  11811F64  28A43902                  MVK     .S1    7348h, A4
  11811F68  28900103                  MVK     .S1    320h, A6
  11811F6C  13F80610                  CALLP   .S2    sub_11815720, B3  ; XREF OUT: 0x11815720:sub_11815720
  11811F70  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817348:unk_11817348
  11811F74  5AA30002          ||      MVK     .L2    0, B4
  11811F78  2AE43A02                  MVK     .S2    75C8h, B4
  11811F7C  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118175C8:unk_118175C8
  11811F80  A605              ||      MVK     .L1    0, A3
  11811F82  3500                      STW     .D2    A3, *B4
  11811F84  00400010                  DINT
  11811F88  00000000                  NOP
  11811F8C  928D0410                  CALLP   .S2    sub_118143EC, B3  ; XREF OUT: 0x118143EC:sub_118143EC
  11811F90  9B3A                      CALLP   .S2    sub_11812328, B3  ; XREF OUT: 0x11812328:sub_11812328
  11811F92  1B15                      CALLP   .S2    sub_118120D0, B3  ; XREF OUT: 0x118120D0:sub_118120D0
  11811F94  12140010                  CALLP   .S2    sub_11812020, B3  ; XREF OUT: 0x11812020:sub_11812020
  11811F98  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11811F9C  008020E2          .fphead n, l, W, BU, br, nosat, 0010001b
  11811FA0  B362                      MVK     .S2    35, B5
  11811FA2  3363                      MVK     .S2    35, B6
  11811FA4  6E2C                      NOP            2
  11811FA6  4DB4                      LDW     .D2    *B4[B5], B4
  11811FA8  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11811FAC  6E4C                      NOP            3
  11811FAE  4312                      CLR     .S2    B4, 16, 16, B4
  11811FB0  2312                      SET     .S2    B4, 16, 16, B4
  11811FB2  C5D4                      STW     .D2    B4, *B5[B6]
  11811FB4  1B0C                      CALLP   .S2    sub_11812060, B3  ; XREF OUT: 0x11812060:sub_11812060
  11811FB6  DB10                      CALLP   .S2    sub_118120AC, B3  ; XREF OUT: 0x118120AC:sub_118120AC
  11811FB8  92690310                  CALLP   .S2    sub_11813AEC, B3  ; XREF OUT: 0x11813AEC:sub_11813AEC
  11811FBC  008060E7          .fphead n, l, W, BU, br, nosat, 0111011b
  11811FC0  12460410                  CALLP   .S2    sub_118141F0, B3  ; XREF OUT: 0x118141F0:sub_118141F0
  11811FC4  92EC0110                  CALLP   .S2    sub_11812F24, B3  ; XREF OUT: 0x11812F24:sub_11812F24
  11811FC8  12D30010                  CALLP   .S2    sub_11812658, B3  ; XREF OUT: 0x11812658:sub_11812658
  11811FCC  2800B001                  MVK     .S1    6000h, A3
  11811FD0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  11811FD4  7C508101                  STW     .D2    A3, *B14(540h)  ; XREF OUT: 0x1182DA48:dword_1182DA48
  11811FD8  928DFF1F                  CALLP   .S2    sub_11811C2C, B3  ; XREF OUT: 0x11811C2C:sub_11811C2C
  11811FDC  92C8FE1F                  CALLP   .S2    sub_11811604, B3  ; XREF OUT: 0x11811604:sub_11811604
  11811FE0  1279FF1F                  CALLP   .S2    sub_11811BA8, B3  ; XREF OUT: 0x11811BA8:sub_11811BA8
  11811FE4  136CFF1F                  CALLP   .S2    sub_11811B40, B3  ; XREF OUT: 0x11811B40:sub_11811B40
  11811FE8  58A30002          ||      MVK     .L1    0, A4
  11811FEC  7C650102                  STW     .D2    A4, *B14(594h)  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  11811FF0  5AA30402                  MVK     .L2    1, B4
  11811FF4  3EA80502                  STB     .D2    B4, *B14(5A8h)  ; XREF OUT: 0x1182DAB0:byte_1182DAB0
  11811FF8  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11811FFC  AA110002                  MVK     .S2    23h, B4
  11812000  3363                      MVK     .S2    35, B6
  11812002  6E2C                      NOP            2
  11812004  E68A1402                  LDW     .D2    *B5[B4], B4
  11812008  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  1181200C  6E4C                      NOP            3
  1181200E  43D2                      CLR     .S2    B4, 22, 22, B4
  11812010  23D2                      SET     .S2    B4, 22, 22, B4
  11812012  C5D4                      STW     .D2    B4, *B5[B6]
  11812014  F771                      LDW     .D2    *++B15(8), B3
  11812016  6E6C                      NOP            4
  11812018  62A38C00                  BNOP    .S2    B3, 5
  1181201C  000020E7          .fphead n, l, W, BU, nobr, nosat, 0111001b
