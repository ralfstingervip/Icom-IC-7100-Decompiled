; ============================================================================
; Function: sub_11814FA0
; Address:  0x11814FA0 - 0x11815100 (size=352 bytes, chunks=1)
; Callers (3):
;   <- 0x11814F64 (sub_11814F60) [Code_Near_Jump]
;   <- 0x11814F84 (sub_11814F80) [Code_Near_Jump]
;   <- 0x118151A8 (sub_11815100) [Code_Near_Jump]
; ============================================================================

sub_11814FA0:
  ; XREF IN: 0x118151A8(Code_Near_Jump), 0x11815190(Data_Offset)
  11814FA0  A0001000                  SPDP    .S1    A4, A1:A0
  11814FA4  FA040000                  SUB     .L2    B0, B0, B1:B0
  11814FA8  600B0403                  RCPDP   .S1    A1:A0, A7:A6
  11814FAC  6AF89F00                  MVKH    .S2    3FF00000h, B1
  11814FB0  C8109C03                  CLR     .S1    A7, 0, 16, A7
loc_11814FB4:
  ; XREF IN: 0x11814F64(Code_Near_Jump), 0x11814F84(Code_Near_Jump)
  11814FB4  00071800                  MPYDP   .M1    A1:A0, A7:A6, A1:A0
  11814FB8  FA040003                  SUB     .L2    B0, B0, B7:B6
  11814FBC  2A219702                  MVK     .S2    2E42h, B5
  11814FC0  2AF61C02                  MVK     .S2    39ECh, B4
  11814FC4  08359C01                  EXTU    .S1    A7, 1, 21, A3
  11814FC8  D000FE01                  ADDK    .S1    -1023, A3
  11814FCC  39070C04                  INTDP   .L1    A3, A9:A8
  11814FD0  6A7D7F02          ||      MVKH    .S2    0FEFA0000h, B4
  11814FD4  6AF39F02                  MVKH    .S2    3FE60000h, B5
  11814FD8  6AF89F03                  MVKH    .S2    3FF00000h, B7
  11814FDC  BA131803                  SUBDP   .L2X   A1:A0, B7:B6, B7:B6
  11814FE0  01171104                  MPYDP   .M1X   A9:A8, A5:A4, A9:A8
  11814FE4  28906D00          ||      MVK     .S1    0FFFFDB20h, A0
  11814FE8  089D9D00                  EXTU    .S1    A7, 12, 29, A1
  11814FEC  C0298481            [A1]  SUB     .D1    A1, 1, A3
  11814FF0  68C10800                  MVKH    .S1    11820000h, A0  ; XREF OUT: 0x1182DB20:dbl_1182DB20
  11814FF4  646B0083            [A1]  LDDW    .D1    *A0[A3], A7:A6
  11814FF8  28C03200                  MVK     .S1    6580h, A0
  11814FFC  3AC19C02                  DPSP    .L2    B7:B6, B5
  11815000  F8040093            [!A1] SUB     .L1    A0, A0, A7:A6
  11815004  AA7D6801                  MVK     .S2    0FFFFD0FBh, B2
  11815008  E8211F00                  MVKH    .S1    3E430000h, A0
  1181500C  011E1400                  MPYSP   .M1X   A0, B5, A0
  11815010  02AE1402          ||      MPYSP   .M2    B5, B5, B4
  11815014  38C32003                  SUBDP   .L1    A7:A6, A9:A8, A7:A6
  11815018  AAB32604                  MVK     .S2    4D67h, B8
  1181501C  EA355F01                  MVKH    .S2    0BE6B0000h, B2
  11815020  6A405F04                  MVKH    .S2    0BE800000h, B8
  11815024  1B120101                  ADDSP   .L2X   B8, A0, B2
  11815028  024E1004          ||      MPYSP   .M2    B2, B4, B8
  1181502C  02AE9004                  MPYSP   .M2    B5, B4, B9
  11815030  2B3AD402                  MVK     .S2    0FFFFA874h, B5
  11815034  00D70003          ||      MPYDP   .M1X   A7:A6, A1:A0, A7:A6
  11815038  6B559F02                  MVKH    .S2    3EAA0000h, B5
  1181503C  00000000          ||      NOP
  11815040  038E1001                  MPYSP   .M2    B4, B4, B2
  11815044  1A422004          ||      ADDSP   .L2    B2, B8, B8
  11815048  08381000                  EXTU    .S1    A4, 1, 24, A0
  1181504C  287F8001                  MVK     .S1    0FEh, A3
  11815050  02AEA402                  MPYSP   .M2    B5, B9, B5
  11815054  020E0904                  MPYSP   .M2    B8, B2, B8
  11815058  02C70003                  MPYDP   .M2    B7:B6, B1:B0, B7:B6
  1181505C  A8018002                  MVK     .S1    3, A5
  11815060  6880DF02                  MVKH    .S1    0BF000000h, A5
  11815064  1BA22002                  ADDSP   .L2    B5, B8, B4
  11815068  00BE9002          ||      MPYSP   .M1X   A5, B4, A5
  1181506C  3B018404                  DPSP    .L2    B1:B0, B9
  11815070  580A0001          ||      CMPEQ   .L1    0, A0, A2
  11815074  28526604                  MVK     .S1    0FFFFCCA4h, A8
  11815078  E9C00804                  MVKH    .S1    11810000h, A8  ; XREF OUT: 0x1181CCA4:dword_1181CCA4
  1181507C  00000000          ||      NOP
  11815080  F9088C00                  CMPGT   .L1    A0, A3, A1
  11815084  1B921402          ||      ADDSP   .L2X   B4, A5, B4
  11815088  2A0C3984          ||[A1]  MVK     .S2    7218h, B8
  1181508C  A8008004                  MVK     .S1    1, A9
  11815090  EA582184            [A1]  MVKH    .S2    42B10000h, B8
  11815094  18D31803                  ADDDP   .L1X   A7:A6, B7:B6, A7:A6
  11815098  038E2402                  MPYSP   .M2    B4, B9, B4
  1181509C  00000000          ||      NOP
  118150A0  032E2184            [A1]  MPYSP   .M2    B9, B8, B8
  118150A4  2A28D6A0          ||[A2]  MVK     .S2    0FFFFAC50h, B1
  118150A8  6A57E1A0            [A2]  MVKH    .S2    0C2AE0000h, B1
  118150AC  022E05A4            [A2]  MPYSP   .M2    B9, B1, B8
  118150B0  A2001002                  SPDP    .S2    B4, B5:B4
  118150B4  18D31003                  ADDDP   .L1X   A7:A6, B5:B4, A7:A6
  118150B8  A3F91301                  SHRU    .S2X   A4, 1Fh, B2
  118150BC  00000000          ||      NOP
  118150C0  7502A064            [B2]  STW     .D1    A9, *A8
  118150C4  A9FFFF04          ||      MVK     .S1    0FFFFFFFFh, A9
  118150C8  5A1A1000          ||      CMPEQ   .L2X   0, A4, B0
  118150CC  A3010071            [!B2] MV      .S2    B0, B2
  118150D0  E8BFFF04          ||      MVKH    .S1    0FF7F0000h, A9
  118150D4  A3112464            [B2]  MV      .S2X   A9, B8
  118150D8  E1360800          ||      OR      .S1X   A1, B2, A0
  118150DC  00000000          ||      NOP
  118150E0  63030C00                  B       .S2    B3
  118150E4  28018024          ||[B0]  MVK     .S1    2, A9
  118150E8  E0068800                  OR      .S1    A0, A2, A1
  118150EC  38C11C92            [!A1] DPSP    .L1    A7:A6, A4
  118150F0  A011A002                  MV      .S1X   B8, A5
  118150F4  7402A024            [B0]  STW     .D1    A9, *A8
  118150F8  40091482            [A1]  MV      .D1    A5, A4
  118150FC  00000000                  NOP
