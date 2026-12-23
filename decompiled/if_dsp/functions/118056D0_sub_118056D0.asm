; ============================================================================
; Function: sub_118056D0
; Address:  0x118056D0 - 0x11805808 (size=312 bytes, chunks=1)
; ============================================================================

sub_118056D0:
  ; XREF IN: 0x11816A20(Data_Offset), 0x1182B7D0(Data_Offset)
  118056D0  282CB001                  MVK     .S1    6058h, A3
  118056D4  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816058:unk_11816058
  118056D8  64028C02                  LDW     .D1    *A3, A5
  118056DC  000084E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000100b
  118056E0  2A783602                  MVK     .S2    6CF0h, B4
  118056E4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CF0:unk_11816CF0
  118056E8  6E2C                      NOP            2
  118056EA  5500                      STW     .D2    A5, *B4
  118056EC  74020C02                  STW     .D1    A4, *A3
  118056F0  58EF9101                  AND     .L1    15, A4, A3
  118056F4  E269                      EXT     .S1    A3, 24, 24, A3
  118056F6  CE01                      MV      .S1    A3, A0
  118056F8  D84A0D01          ||      CMPLT   .L1    10, A3, A2
  118056FC  000880E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11805700  910B00A0            [A2]  B       .S1    loc_1180575C  ; XREF OUT: 0x1180575C:loc_1180575C
  11805704  594A8D00          ||      CMPEQ   .L1    10, A3, A1
  11805708  5A7A0D00          ||      CMPEQ   .L2X   11, A3, B0
  1180570C  59A380A0            [A2]  MVK     .L1    0, A1
  11805710  5AA300B0          ||[!A2] MVK     .L2    0, B0
  11805714  110F0080            [A1]  B       .S1    loc_11805778  ; XREF OUT: 0x11805778:loc_11805778
  11805718  588A81A0          ||[A2]  CMPEQ   .L1    12, A0, A1
  1180571C  20411D20            [B0]  BNOP    .S1    loc_11805774, 2  ; XREF OUT: 0x11805774:loc_11805774
  11805720  6E2C                      NOP            2
  11805722  40EC                      ADD     .L1    -1, A0, A4
  11805724  100A00D0          ||[!A0] B       .S1    loc_11805770  ; XREF OUT: 0x11805770:loc_11805770
  11805728  D94B1001                  CMPLTU  .L1    2, A4, A2
  1180572C  A08103C2          ||[A0]  ADD     .S1    -4, A0, A4
  11805730  D94B90C0            [A0]  CMPLTU  .L1    2, A4, A1
  11805734  A80000D1          ||[!A0] MVK     .S1    1, A2
  11805738  20412CB0            [!A2] BNOP    .S1    loc_11805778, 2  ; XREF OUT: 0x11805778:loc_11805778
  1180573C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11805740  110800A0            [A2]  B       .S1    loc_11805780  ; XREF OUT: 0x11805780:loc_11805780
  11805744  592083A2          ||[A2]  SUB     .L1    A0, 7, A5
  11805748  40200092          ||[!A1] MVK     .D1    1, A4
  1180574C  D84B14A0            [A2]  CMPLTU  .L1    2, A5, A0
  11805750  58A30490            [!A1] MVK     .L1    1, A0
  11805754  58A308D2            [!A0] MVK     .L1    2, A4
  11805758  00200000                  NOP            2
loc_1180575C:
  ; XREF IN: 0x11805700(Code_Near_Jump)
  1180575C  58608232            [!B0] SUB     .L1    A0, 13, A5
  11805760  D84B1430            [!B0] CMPLTU  .L1    2, A5, A0
  11805764  58A30480            [A1]  MVK     .L1    1, A0
  11805768  59A30882            [A1]  MVK     .L1    2, A4
  1180576C  20A110C0          ||[A0]  BNOP    .S1    loc_11805780, 5  ; XREF OUT: 0x11805780:loc_11805780
loc_11805770:
  ; XREF IN: 0x11805724(Code_Near_Jump)
  11805770  2666                      MVK     .L1    3, A4
  11805772  0AA4                      BNOP    .S1    loc_11805780, 5  ; XREF OUT: 0x11805780:loc_11805780
loc_11805774:
  ; XREF IN: 0x1180571C(Code_Near_Jump)
  11805774  2626                      MVK     .L1    1, A4
  11805776  0AA4                      BNOP    .S1    loc_11805780, 5  ; XREF OUT: 0x11805780:loc_11805780
loc_11805778:
  ; XREF IN: 0x11805714(Code_Near_Jump), 0x11805738(Code_Near_Jump)
  11805778  58A30002                  MVK     .L1    0, A4
  1180577C  008000E6          .fphead n, l, W, BU, br, nosat, 0110000b
loc_11805780:
  ; XREF IN: 0x11805740(Code_Near_Jump), 0x1180576C(Code_Near_Jump), 0x11805772(Code_Near_Jump), 0x11805776(Code_Near_Jump)
  11805780  D92B0D00                  CMPLTU  .L1    9, A3, A0
  11805784  A0C18E02          ||      ADD     .S1    -0Ah, A3, A5
  11805788  130900D0            [!A0] B       .S2    loc_118057C8  ; XREF OUT: 0x118057C8:loc_118057C8
  1180578C  D96B9400          ||      CMPLTU  .L1    3, A5, A1
  11805790  29EEEE02          ||      MVK     .S1    0FFFFDDDCh, A5
  11805794  5640              ||      MV      .D1    A0, A2
  11805796  4710                      MV      .L2X   A0, B0
  11805798  69C18802          ||      MVKH    .S1    11820000h, A5  ; XREF OUT: 0x1182DDDC:off_1182DDDC
  1180579C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118057A0  412080B0          ||[!A2] MVK     .D1    1, A1
  118057A4  58CA0DC0          ||[A0]  CMPEQ   .L1    14, A3, A0
  118057A8  21611C90            [!A1] BNOP    .S1    loc_118057D8, 3  ; XREF OUT: 0x118057D8:loc_118057D8
  118057AC  646A9431          ||[!B0] LDW     .D1    *A5[A3], A3
  118057B0  91080080            [A1]  B       .S1    loc_118057E4  ; XREF OUT: 0x118057E4:loc_118057E4
  118057B4  5BFA0D80          ||[A1]  CMPEQ   .L2X   15, A3, B0
  118057B8  E609              ||[A0]  MVK     .L1    0, A3
  118057BA  6708                [A0]  MVK     .L2    0, B0
  118057BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118057C0  58A38821            [B0]  MVK     .L1    2, A3
  118057C4  00400000                  NOP            3
loc_118057C8:
  ; XREF IN: 0x11805788(Code_Near_Jump)
  118057C8  00000000                  NOP
  118057CC  62B38C00                  BNOP    .S2X   A3, 5  ; XREF OUT: 0x118057D0:loc_118057D0, 0x118057D4:loc_118057D4, 0x118057E0:loc_118057E0
loc_118057D0:
  ; XREF IN: 0x118057CC(Code_Near_Jump), 0x1182DDE8(Data_Offset), 0x1182DDF4(Data_Offset), 0x1182DE00(Data_Offset)
  118057D0  A645                      MVK     .L1    2, A3
  118057D2  8AA4                      BNOP    .S1    loc_118057E4, 5  ; XREF OUT: 0x118057E4:loc_118057E4
loc_118057D4:
  ; XREF IN: 0x118057CC(Code_Near_Jump), 0x1182DDE0(Data_Offset), 0x1182DDEC(Data_Offset), 0x1182DDF8(Data_Offset)
  118057D4  A605                      MVK     .L1    0, A3
  118057D6  8AA4                      BNOP    .S1    loc_118057E4, 5  ; XREF OUT: 0x118057E4:loc_118057E4
loc_118057D8:
  ; XREF IN: 0x118057A8(Code_Near_Jump)
  118057D8  A665                      MVK     .L1    3, A3
  118057DA  8AA4                      BNOP    .S1    loc_118057E4, 5  ; XREF OUT: 0x118057E4:loc_118057E4
  118057DC  008000EE          .fphead n, l, W, BU, br, nosat, 1110000b
loc_118057E0:
  ; XREF IN: 0x118057CC(Code_Near_Jump), 0x1182DDDC(Data_Offset), 0x1182DDE4(Data_Offset), 0x1182DDF0(Data_Offset), 0x1182DDFC(Data_Offset)
  118057E0  58A38401                  MVK     .L1    1, A3
loc_118057E4:
  ; XREF IN: 0x118057B0(Code_Near_Jump), 0x118057D2(Code_Near_Jump), 0x118057D6(Code_Near_Jump), 0x118057DA(Code_Near_Jump)
  118057E4  28709502                  MVK     .S1    2AE0h, A5
  118057E8  68C18802                  MVKH    .S1    11820000h, A5  ; XREF OUT: 0x11822AE0:flt_11822AE0
  118057EC  407C9401                  ADDAW   .D1    A5, A3, A3
  118057F0  648A1402                  LDW     .D1    *A5[A4], A4
  118057F4  64828C02                  LDW     .D1    *A3(10h), A5
  118057F8  2A604802                  MVK     .S2    0FFFF90C0h, B4
  118057FC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118190C0:unk_118190C0
  11805800  6E2C                      NOP            2
  11805802  4500                      STDW    .D2    A5:A4, *B4
  11805804  62A38C00                  BNOP    .S2    B3, 5
