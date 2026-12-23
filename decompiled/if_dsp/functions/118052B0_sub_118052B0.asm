; ============================================================================
; Function: sub_118052B0
; Address:  0x118052B0 - 0x1180538C (size=220 bytes, chunks=1)
; Callers (2):
;   <- 0x11805298 (sub_11805200) [Code_Near_Jump]
;   <- 0x118053B4 (sub_1180538C) [Code_Near_Call]
; Callees (2):
;   -> 0x11813EA4 (sub_11813EA4) [Code_Near_Call]
;   -> 0x11805200 (sub_11805200) [Code_Near_Call]
; ============================================================================

sub_118052B0:
  ; XREF IN: 0x118053B4(Code_Near_Call)
  118052B0  F654BC01                  STW     .D2    B3, *B15--(8)
  118052B4  F4223C05                  STW     .D2    A10, *B15(4)
  118052B8  1EB20100                  LDBU    .D2    *B14(1B2h), B0  ; XREF OUT: 0x1182D6BA:byte_1182D6BA
  118052BC  0000E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  118052C0  00600000                  NOP            4
  118052C4  20A13020            [B0]  BNOP    .S1    loc_11805380, 5  ; XREF OUT: 0x11805380:loc_11805380
  118052C8  2838B001                  MVK     .S1    6070h, A3
  118052CC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816070:unk_11816070
  118052D0  64028C01                  LDW     .D1    *A3, A3
  118052D4  2AB43602                  MVK     .S2    6D68h, B4
  118052D8  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816D68:unk_11816D68
  118052DC  00200000                  NOP            2
  118052E0  08180E02                  EXTU    .S1    A3, 16, 24, A4
  118052E4  62BA                      EXTU    .S1    A4, 24, 24, A4
  118052E6  4692              ||      MV      .L1X   B4, A4
  118052E8  B486                      STB     .D1    A3, *A5[A4]
  118052EA  73FE                      MVK     .S2    255, B4
  118052EC  7A9A1400                  CMPEQ   .L2X   B4, A5, B0
  118052F0  20A13C30            [!B0] BNOP    .S1    loc_11805358, 5  ; XREF OUT: 0x11805358:loc_11805358
  118052F4  089F8C02                  EXTU    .S1    A3, 4, 31, A5
  118052F8  08181705                  EXTU    .S1    A5, 24, 24, A10
  118052FC  0400C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11805300  09B58C01                  EXTU    .S1    A3, 5, 21, A3
  11805304  2706              ||      MVK     .L2    0, B4
  11805306  820D                      SHL     .S1    A3, 8, A3
  11805308  2332                      SET     .S2    B4, 17, 17, B4
  1180530A  C191                      ADD     .L2X   B4, A3, B4
  1180530C  6E520103                  LDW     .D2    *B14(548h), B6  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805310  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805314  938F                      MVK     .S2    140, B7
  11805316  6E4C                      NOP            3
  11805318  52468002                  ADDK    .S2    140, B5
  1180531C  0000C0E4          .fphead n, l, W, BU, nobr, nosat, 0100110b
  11805320  DD10                      LDW     .D2    *B5, B5
  11805322  61E3                      ADD     .L2    B7, B6, B6
  11805324  6E4C                      NOP            3
  11805326  C3D2                      CLR     .S2    B5, 22, 22, B5
  11805328  F6029802                  STW     .D2    B5, *B6
loc_1180532C:
  ; XREF IN: 0x11805298(Code_Near_Jump)
  1180532C  90701D00                  B       .S1    sub_11813EA4  ; XREF OUT: 0x11813EA4:sub_11813EA4
  11805330  62618601                  ADDKPC  .S2    loc_11805338, B3, 3  ; XREF OUT: 0x11805338:loc_11805338
  11805334  28800003                  MVK     .S1    100h, A6
loc_11805338:
  ; XREF IN: 0x11805330(Code_Near_Jump)
  11805338  0605                      MV      .L1    A10, A0
  1180533A  3AA7                [!A0] BNOP    .S1    loc_11805358, 5  ; XREF OUT: 0x11805358:loc_11805358
  1180533C  008060E8          .fphead n, l, W, BU, br, nosat, 1000011b
  11805340  AA7F0002                  MVK     .S2    0FFh, B4
  11805344  3EB20102                  STB     .D2    B4, *B14(1B2h)  ; XREF OUT: 0x1182D6BA:byte_1182D6BA
  11805348  10D8FF0F                  B       .S1    sub_11805200  ; XREF OUT: 0x11805200:sub_11805200
  1180534C  62818401                  ADDKPC  .S2    loc_11805350, B3, 4  ; XREF OUT: 0x11805350:loc_11805350
loc_11805350:
  ; XREF IN: 0x1180534C(Code_Near_Jump)
  11805350  5AA30402                  MVK     .L2    1, B4
  11805354  3EA80502                  STB     .D2    B4, *B14(5A8h)  ; XREF OUT: 0x1182DAB0:byte_1182DAB0
loc_11805358:
  ; XREF IN: 0x118052F0(Code_Near_Jump), 0x1180533A(Code_Near_Jump)
  11805358  6E528102                  LDW     .D2    *B14(548h), B5  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  1180535C  6E520102                  LDW     .D2    *B14(548h), B4  ; XREF OUT: 0x1182DA50:pGPIO_REGS
  11805360  2A46800F                  MVK     .S2    8Ch, B31
  11805364  00400000                  NOP            3
  11805368  52460002                  ADDK    .S2    140, B4
  1180536C  E6021003                  LDW     .D2    *B4, B6
  11805370  7AE09702                  ADD     .L2    B31, B5, B5
  11805374  00400000                  NOP            3
  11805378  8AD61A02                  SET     .S2    B6, 22, 22, B4
  1180537C  F6021402                  STW     .D2    B4, *B5
loc_11805380:
  ; XREF IN: 0x118052C4(Code_Near_Jump)
  11805380  E4223C05                  LDW     .D2    *B15(4), A10
  11805384  F771                      LDW     .D2    *++B15(8), B3
  11805386  6E6C                      NOP            4
  11805388  62A38C00                  BNOP    .S2    B3, 5
