; ============================================================================
; Function: sub_118132B4
; Address:  0x118132B4 - 0x11813448 (size=404 bytes, chunks=1)
; Callers (1):
;   <- 0x11813044 (sub_11812F24) [Code_Near_Call]
; Callees (1):
;   -> 0x118135A4 (sub_118135A4) [Code_Near_Call]
; ============================================================================

sub_118132B4:
  ; XREF IN: 0x11813044(Code_Near_Call)
  118132B4  F694BE01                  STW     .D2    B3, *B15--(50h)
  118132B8  F4623E05                  STW     .D2    A10, *B15(4Ch)
  118132BC  068070E0          .fphead p, l, W, BU, br, nosat, 0000011b
  118132C0  F4E23C05                  STW     .D2    A10, *B15(1Ch)
  118132C4  F6C23C04                  STW     .D2    B8, *B15(18h)
  118132C8  F4A23C04                  STW     .D2    A8, *B15(14h)
  118132CC  E59C                      STW     .D2    A10, *-B15(10h)
  118132CE  65EC                      STW     .D2    A10, *-B15(0Ch)
  118132D0  45DC                      STW     .D2    A8, *-B15(8)
  118132D2  45AC                      STW     .D2    A8, *-B15(4)
  118132D4  DA0F1000                  MV      .L2    B4, B0
  118132D8  2081BC30            [!B0] BNOP    .S1    loc_11813438, 4  ; XREF OUT: 0x11813438:loc_11813438
  118132DC  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  118132E0  DA0F9800                  MV      .L2    B6, B1
  118132E4  20815650            [!B1] BNOP    .S1    loc_11813438, 4  ; XREF OUT: 0x11813438:loc_11813438
  118132E8  DA1F1800                  MV      .L2X   A6, B0
  118132EC  20815630            [!B0] BNOP    .S1    loc_11813438, 4  ; XREF OUT: 0x11813438:loc_11813438
  118132F0  DA1FA000                  MV      .L2X   A8, B1
  118132F4  20815650            [!B1] BNOP    .S1    loc_11813438, 4  ; XREF OUT: 0x11813438:loc_11813438
  118132F8  DA1F1000                  MV      .L2X   A4, B0
  118132FC  20A10920            [B0]  BNOP    .S1    loc_11813304, 5  ; XREF OUT: 0x11813304:loc_11813304
  11813300  20A19C00                  BNOP    .S1    loc_11813438, 5  ; XREF OUT: 0x11813438:loc_11813438
loc_11813304:
  ; XREF IN: 0x118132FC(Code_Near_Jump)
  11813304  4DDC                      LDW     .D2    *-B15(8), A8
  11813306  DD9C                      LDW     .D2    *-B15(10h), A9
  11813308  6E6C                      NOP            4
  1181330A  09AE                      CMPLT   .L2    B5, B4, B0
  1181330C  20A11020            [B0]  BNOP    .S1    loc_11813320, 5  ; XREF OUT: 0x11813320:loc_11813320
  11813310  FAA01002                  SUB     .L2    B5, B4, B4
  11813314  DE200002                  STH     .D2    B4, *B15(40h)
  11813318  8AA6                      BNOP    .S1    loc_11813334, 5  ; XREF OUT: 0x11813334:loc_11813334
  1181331A  6E0C              ||      NOP
  1181331C  0090C0E8          .fphead n, l, W, BU, br, nosat, 1000110b
loc_11813320:
  ; XREF IN: 0x1181330C(Code_Near_Jump)
  11813320  C782                      MV      .L2    B5, B4
  11813322  5DDC              ||      LDW     .D2    *-B15(8), A9
  11813324  6E6C                      NOP            4
  11813326  41AA                      SUB     .L2    B5, B4, B4
  11813328  4126                      ADD     .L2    1, B4, B4
  1181332A  6392                      EXTU    .S2    B4, 16, 16, B4
  1181332C  DAED1302                  NOT     .L2    B4, B4
  11813330  DE200002                  STH     .D2    B4, *B15(40h)
loc_11813334:
  ; XREF IN: 0x11813318(Code_Near_Jump)
  11813334  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11813336  DDBC                      LDW     .D2    *-B15(14h), A9
  11813338  6E6C                      NOP            4
  1181333A  09AE                      CMPLT   .L2    B5, B4, B0
  1181333C  0100E0EC          .fphead n, l, W, BU, nobr, nosat, 1100111b
  11813340  20A10720            [B0]  BNOP    .S1    loc_1181334E, 5  ; XREF OUT: 0x1181334E:loc_1181334E
  11813344  FAA01002                  SUB     .L2    B5, B4, B4
  11813348  DE210002                  STH     .D2    B4, *B15(42h)
  1181334C  8AA4                      BNOP    .S1    loc_11813364, 5  ; XREF OUT: 0x11813364:loc_11813364
loc_1181334E:
  ; XREF IN: 0x11813340(Code_Near_Jump)
  1181334E  C782                      MV      .L2    B5, B4
  11813350  5DFC              ||      LDW     .D2    *-B15(0Ch), A9
  11813352  41AA                      SUB     .L2    B5, B4, B4
  11813354  4126                      ADD     .L2    1, B4, B4
  11813356  6392                      EXTU    .S2    B4, 16, 16, B4
  11813358  DAED1302                  NOT     .L2    B4, B4
  1181335C  808010E7          .fphead p, l, W, BU, br, nosat, 0111000b
  11813360  DE210002                  STH     .D2    B4, *B15(42h)
loc_11813364:
  ; XREF IN: 0x1181334C(Code_Near_Jump)
  11813364  8E200002                  LDHU    .D2    *B15(40h), B4
  11813368  07A4                      MV      .L2    B8, B5
  1181336A  6E4C                      NOP            3
  1181336C  DAED1302                  NOT     .L2    B4, B4
  11813370  7A001102                  ADD     .L2    B8, B4, B4
  11813374  5A201002                  ADD     .L2    1, B4, B4
  11813378  DE220002                  STH     .D2    B4, *B15(44h)
  1181337C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11813380  8E210002                  LDHU    .D2    *B15(42h), B4
  11813384  DAED1302                  NOT     .L2    B4, B4
  11813388  41A2                      ADD     .L2    B5, B4, B4
  1181338A  4126                      ADD     .L2    1, B4, B4
  1181338C  DE230002                  STH     .D2    B4, *B15(46h)
  11813390  8E220002                  LDHU    .D2    *B15(44h), B4
  11813394  DE220002                  STH     .D2    B4, *B15(44h)
  11813398  8E230002                  LDHU    .D2    *B15(46h), B4
  1181339C  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  118133A0  DE230002                  STH     .D2    B4, *B15(46h)
  118133A4  28008801                  MVK     .S1    1000h, A3
  118133A8  68088001                  MVKH    .S1    100000h, A3
  118133AC  358D                      STW     .D2    A7, *-B15(20h)
  118133AE  4792                      MV      .L2X   A4, B4
  118133B0  45BD                      STW     .D2    A8, *-B15(24h)
  118133B2  C782                      MV      .L2    B5, B4
  118133B4  2332                      SET     .S2    B4, 17, 17, B4
  118133B6  45DD                      STW     .D2    A8, *-B15(28h)
  118133B8  4DDC                      LDW     .D2    *-B15(8), A8
  118133BA  45FD                      STW     .D2    A8, *-B15(2Ch)
  118133BC  000010EF          .fphead p, l, W, BU, nobr, nosat, 1111000b
  118133C0  8E200002                  LDHU    .D2    *B15(40h), B4
  118133C4  0316                      SHL     .S2    B4, 10h, B4
  118133C6  C59D                      STW     .D2    A8, *-B15(30h)
  118133C8  2A300202                  MVK     .S2    460h, B4
  118133CC  6A010002                  MVKH    .S2    20000h, B4
  118133D0  F6A23D02                  STW     .D2    B4, *B15(34h)
  118133D4  8E220002                  LDHU    .D2    *B15(44h), B4
  118133D8  A01C9201                  SHL     .S1X   B4, 10h, A3
  118133DC  000050E0          .fphead p, l, W, BU, nobr, nosat, 0000010b
  118133E0  C80F8C01                  CLR     .S1    A3, 0, 15, A3
  118133E4  B5CD                      STW     .D2    A7, *-B15(38h)
  118133E6  0795                      MV      .L2X   A10, B4
  118133E8  C5FD                      STW     .D2    A8, *-B15(3Ch)
  118133EA  5B1C                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  118133EC  2606              ||      MVK     .L1    0, A4
  118133EE  370E              ||      ADDAW   .D2    B15, 1, B4
  118133F0  5B1C                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  118133F2  3242              ||      MVK     .S1    34, A4
  118133F4  FE080012          ||      ADDAW   .D2    B15, 8, B4
  118133F8  28009001                  MVK     .S1    2000h, A3
  118133FC  6083C0E3          .fphead n, l, W, BU, br, nosat, 0011110b
  11813400  68088001                  MVKH    .S1    100000h, A3
  11813404  F402BD01                  STW     .D2    A3, *B15(20h)
  11813408  8E210002                  LDHU    .D2    *B15(42h), B4
  1181340C  0316                      SHL     .S2    B4, 10h, B4
  1181340E  C59D                      STW     .D2    A8, *-B15(30h)
  11813410  2A200202                  MVK     .S2    440h, B4
  11813414  6A010002                  MVKH    .S2    20000h, B4
  11813418  F6A23D02                  STW     .D2    B4, *B15(34h)
  1181341C  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  11813420  8E230002                  LDHU    .D2    *B15(46h), B4
  11813424  A20C1202                  SHL     .S2    B4, 10h, B4
  11813428  CA0F1002                  CLR     .S2    B4, 0, 15, B4
  1181342C  C5DD                      STW     .D2    A8, *-B15(38h)
  1181342E  4DFC                      LDW     .D2    *-B15(0Ch), A8
  11813430  45FD                      STW     .D2    A8, *-B15(2Ch)
  11813432  5B18                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  11813434  3262              ||      MVK     .S1    35, A4
  11813436  370E              ||      ADDAW   .D2    B15, 1, B4
loc_11813438:
  ; XREF IN: 0x118132D8(Code_Near_Jump), 0x118132E4(Code_Near_Jump), 0x118132EC(Code_Near_Jump), 0x118132F4(Code_Near_Jump), 0x11813300(Code_Near_Jump)
  11813438  E4623E05                  LDW     .D2    *B15(4Ch), A10
  1181343C  008610E7          .fphead p, l, W, BU, br, nosat, 0111000b
  11813440  E692BE01                  LDW     .D2    *++B15(50h), B3
  11813444  6E6C                      NOP            4
  11813446  EFA1                      BNOP    .S2    B3, 5
