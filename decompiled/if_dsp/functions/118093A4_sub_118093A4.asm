; ============================================================================
; Function: sub_118093A4
; Address:  0x118093A4 - 0x11809470 (size=204 bytes, chunks=1)
; Callees (1):
;   -> 0x118068CC (sub_118068CC) [Code_Near_Call]
; ============================================================================

sub_118093A4:
  ; XREF IN: 0x11816898(Data_Offset), 0x1182B648(Data_Offset)
  118093A4  F654BC01                  STW     .D2    B3, *B15--(8)
  118093A8  2A00B004                  MVK     .S2    6000h, B9
  118093AC  EAC08804                  MVKH    .S2    11810000h, B9  ; XREF OUT: 0x11816000:unk_11816000
  118093B0  E6022402                  LDW     .D2    *B9, B4
  118093B4  2A4CB602                  MVK     .S2    6C98h, B5
  118093B8  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816C98:unk_11816C98
  118093BC  00200000                  NOP            2
  118093C0  C510                      STW     .D2    B4, *B5
  118093C2  4F92                      MV      .S2X   A4, B4
  118093C4  DA0F2408          ||      MV      .L2    B9, B16
  118093C8  F6024002                  STW     .D2    B4, *B16
  118093CC  9682BC02                  LDBU    .D2    *B15(4), B5
  118093D0  A0799101                  SHRU    .S1X   B4, 0Bh, A3
  118093D4  0A5F1203                  EXTU    .S2    B4, 18, 31, B6
  118093D8  584F8C01                  AND     .L1    2, A3, A3
  118093DC  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118093E0  00000000                  NOP
  118093E4  CA059402                  CLR     .S2    B5, 0, 5, B5
  118093E8  FACF9402                  OR      .L2    B6, B5, B5
  118093EC  00000000                  NOP
  118093F0  F87F9401                  OR      .L1X   A3, B5, A3
  118093F4  B582BC01                  STB     .D2    A3, *B15(4)
  118093F8  08188F01          ||      EXTU    .S1    A3, 24, 24, A3
  118093FC  2EB00100                  LDB     .D2    *B14(1B0h), B0  ; XREF OUT: 0x1182D6B8:byte_1182D6B8
  11809400  28B2B604                  MVK     .S1    6D64h, A9
  11809404  E8C08804                  MVKH    .S1    11810000h, A9  ; XREF OUT: 0x11816D64:unk_11816D64
  11809408  00200000                  NOP            2
  1180940C  14022432            [!B0] LDBU    .D1    *A9, A4
  11809410  6688                [B0]  MVK     .L1    0, A0
  11809412  6E4C                      NOP            3
  11809414  788A0C30            [!B0] CMPEQ   .L1    A4, A3, A0
  11809418  20A123C0            [A0]  BNOP    .S1    loc_11809446, 5  ; XREF OUT: 0x11809446:loc_11809446
  1180941C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11809420  9095FA0F                  B       .S1    sub_118068CC  ; XREF OUT: 0x118068CC:sub_118068CC
  11809424  62618301                  ADDKPC  .S2    loc_1180942C, B3, 3  ; XREF OUT: 0x1180942C:loc_1180942C
  11809428  58903C02                  ADD     .L1X   4, B15, A4
loc_1180942C:
  ; XREF IN: 0x11809424(Code_Near_Jump)
  1180942C  96823C02                  LDBU    .D2    *B15(4), B4
  11809430  00600000                  NOP            4
  11809434  36022402                  STB     .D1    B4, *A9
  11809438  E6024002                  LDW     .D2    *B16, B4
  1180943C  58A38001                  MVK     .L1    0, A3
  11809440  3CB08101                  STB     .D2    A3, *B14(1B0h)  ; XREF OUT: 0x1182D6B8:byte_1182D6B8
  11809444  6E2C                      NOP            2
loc_11809446:
  ; XREF IN: 0x11809418(Code_Near_Jump)
  11809446  03D2                      EXTU    .S2    B4, 22, 31, B0
  11809448  20A11630            [!B0] BNOP    .S1    loc_1180946C, 5  ; XREF OUT: 0x1180946C:loc_1180946C
  1180944C  5AA38402                  MVK     .L2    1, B5
  11809450  3E008002                  STB     .D2    B5, *B14
  11809454  CB299102                  CLR     .S2    B4, 9, 9, B5
  11809458  8784              ||      MV      .L2    B9, B4
  1180945A  5510                      STW     .D2    B5, *B4
  1180945C  000040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11809460  0A5F1700                  EXTU    .S2    B5, 26, 31, B0
  11809464  28188031            [!B0] MVK     .S1    30h, A3
  11809468  5C018031            [!B0] STH     .D2    A3, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
loc_1180946C:
  ; XREF IN: 0x11809448(Code_Near_Jump)
  1180946C  F771                      LDW     .D2    *++B15(8), B3
  1180946E  EFA1                      BNOP    .S2    B3, 5
