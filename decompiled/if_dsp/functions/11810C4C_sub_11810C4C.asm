; ============================================================================
; Function: sub_11810C4C
; Address:  0x11810C4C - 0x11810CC4 (size=120 bytes, chunks=1)
; ============================================================================

sub_11810C4C:
  11810C4C  D80F9001                  MV      .L1    A4, A3
  11810C50  64628C02                  LDW     .D1    *A3(0Ch), A5
  11810C54  64420C02                  LDW     .D1    *A3(8), A4
  11810C58  6E6C                      NOP            4
  11810C5A  08AE                      CMPLT   .L1    A5, A4, A0
  11810C5C  000060E8          .fphead n, l, W, BU, nobr, nosat, 1000011b
  11810C60  5AA300D2            [!A0] MVK     .L2    0, B4
  11810C64  36220FD2            [!A0] STB     .D1    B4, *A3(19h)
  11810C68  58A304C3            [A0]  MVK     .L1    1, A6
  11810C6C  34220FC3            [A0]  STB     .D1    A6, *A3(19h)
  11810C70  64220C03                  LDW     .D1    *A3(4), A6
  11810C74  6E6C                      NOP            4
  11810C76  70A3                      ADD     .L1    A5, A6, A7
  11810C78  28EE                      CMPGT   .L1    A7, A4, A0
  11810C7A  662A                [A0]  MVK     .L1    1, A4
  11810C7C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11810C80  34020FC2            [A0]  STB     .D1    A4, *A3(18h)
  11810C84  F9AA10D0            [!A0] CMPLT   .L1    A5, A4, A0
  11810C88  6E08              ||[A0]  MVK     .S1    0, A0
  11810C8A  660A                [A0]  MVK     .L1    0, A4
  11810C8C  20810A00          ||      BNOP    .S1    loc_11810C94, 4  ; XREF OUT: 0x11810C94:loc_11810C94
  11810C90  34020FC2            [A0]  STB     .D1    A4, *A3(18h)
loc_11810C94:
  ; XREF IN: 0x11810C8C(Code_Near_Jump)
  11810C94  64A28C03                  LDW     .D1    *A3(14h), A7
  11810C98  64020C02                  LDW     .D1    *A3, A4
  11810C9C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11810CA0  6E6C                      NOP            4
  11810CA2  4CE4                      LDW     .D1    *A4[A7], A4
  11810CA4  58209402                  ADD     .L1    1, A5, A5
  11810CA8  74628C02                  STW     .D1    A5, *A3(0Ch)
  11810CAC  D027                      ADD     .L1    1, A7, A5
  11810CAE  08AF                      CMPLT   .L1    A5, A6, A0
  11810CB0  F8A098D2            [!A0] SUB     .L1    A5, A6, A5
  11810CB4  74A28CD2            [!A0] STW     .D1    A5, *A3(14h)
  11810CB8  74A28CC2            [A0]  STW     .D1    A5, *A3(14h)
  11810CBC  000020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11810CC0  62A38C00                  BNOP    .S2    B3, 5
