; ============================================================================
; Function: sub_11807338
; Address:  0x11807338 - 0x11807F04 (size=3020 bytes, chunks=1)
; Callers (1):
;   <- 0x11807F64 (sub_11807F04) [Code_Near_Call]
; Callees (2):
;   -> 0x11815560 (sub_11815560) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11807338:
  ; XREF IN: 0x11807F64(Code_Near_Call)
  11807338  F6D4BC01                  STW     .D2    B3, *B15--(18h)
  1180733C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11807340  F4A23C05                  STW     .D2    A10, *B15(14h)
  11807344  2A06B002                  MVK     .S2    600Ch, B5
  11807348  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x1181600C:unk_1181600C
  1180734C  E6029404                  LDW     .D2    *B5, B9
  11807350  6E6C                      NOP            4
  11807352  8674                      MV      .L1X   B9, A3
  11807354  085A0F0D                  EXTU    .S1    A3, 26, 26, A26
  11807358  48138D0D                  EXT     .S1    A3, 8, 19, A27
  1180735C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11807360  D94A6900                  CMPLT   .L1    10, A26, A0
  11807364  2810B80C          ||      MVK     .S1    7020h, A25
  11807368  132000D0            [!A0] B       .S2    loc_11807460  ; XREF OUT: 0x11807460:loc_11807460
  1180736C  E8C0880C          ||      MVKH    .S1    11810000h, A25  ; XREF OUT: 0x11817020:unk_11817020
  11807370  460264DD            [!A0] LDH     .D1    *A25, B26
  11807374  5880670E                  SUB     .L1    A25, 4, A28
  11807378  5800E701                  SUB     .L1    A25, 8, A3
  1180737C  6602F0DC            [!A0] LDW     .D1    *A28, B25
  11807380  66020CDC            [!A0] LDW     .D1    *A3, B24
  11807384  280C0002                  MVK     .S1    18h, A4
  11807388  F84A1300                  CMPLT   .L1    A26, A4, A0
  1180738C  6AA8                [A0]  BNOP    .S1    loc_118073C2, 5  ; XREF OUT: 0x118073C2:loc_118073C2
  1180738E  12DA                      MVK     .S1    30, A4
  11807390  F84A1300                  CMPLT   .L1    A26, A4, A0
  11807394  5AA300D2            [!A0] MVK     .L2    0, B4
  11807398  3EEC01D2            [!A0] STB     .D2    B4, *B14(1ECh)  ; XREF OUT: 0x1182D6F4:byte_1182D6F4
  1180739C  008000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  118073A0  5AA300D2            [!A0] MVK     .L2    0, B4
  118073A4  8AFD12D2            [!A0] SET     .S2    B4, 23, 29, B4
  118073A8  7E7C00D2            [!A0] STW     .D2    B4, *B14(1F0h)  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  118073AC  5AA304C2            [A0]  MVK     .L2    1, B4
  118073B0  3EEC01C2            [A0]  STB     .D2    B4, *B14(1ECh)  ; XREF OUT: 0x1182D6F4:byte_1182D6F4
  118073B4  5AA300C2            [A0]  MVK     .L2    0, B4
  118073B8  8ADE13C2            [A0]  SET     .S2    B4, 30, 30, B4
  118073BC  7E7C00C2            [A0]  STW     .D2    B4, *B14(1F0h)  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
  118073C0  0AA2                      BNOP    .S1    loc_118073D0, 5  ; XREF OUT: 0x118073D0:loc_118073D0
loc_118073C2:
  ; XREF IN: 0x1180738C(Code_Near_Jump)
  118073C2  2746                      MVK     .L2    2, B4
  118073C4  3EEC0102                  STB     .D2    B4, *B14(1ECh)  ; XREF OUT: 0x1182D6F4:byte_1182D6F4
  118073C8  2706                      MVK     .L2    0, B4
  118073CA  23DA                      SET     .S2    B4, 30, 30, B4
  118073CC  7E7C0002                  STW     .D2    B4, *B14(1F0h)  ; XREF OUT: 0x1182D6F8:dword_1182D6F8
loc_118073D0:
  ; XREF IN: 0x118073C0(Code_Near_Jump)
  118073D0  1EEC0102                  LDBU    .D2    *B14(1ECh), B4  ; XREF OUT: 0x1182D6F4:byte_1182D6F4
  118073D4  2A841703                  MVK     .S2    2F08h, B6
  118073D8  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822F08:flt_11822F08
  118073DC  0080A0E0          .fphead n, l, W, BU, br, nosat, 0000101b
  118073E0  00200000                  NOP            2
  118073E4  E68A980C                  LDW     .D2    *B6[B4], B25
  118073E8  D81FE404                  MV      .L1X   B25, A9
  118073EC  272E                      MVK     .L2    9, B4
  118073EE  E70E                      SPLOOPD        6
  118073F0  A2039006          ||      MVC     .S2    B4, ILC
  118073F4  1EEC0102                  LDBU    .D2    *B14(1ECh), B4  ; XREF OUT: 0x1182D6F4:byte_1182D6F4
  118073F8  666C                      SPMASK         10h
  118073FA  3A96              ||      SHL     .S1X   B4, 4, A3
  118073FC  803010E9          .fphead p, l, W, BU, nobr, nosat, 1001000b
  11807400  67020C0C          ||      LDW     .D1    *A3, B24
  11807404  03C6              ||      SHL     .S2    B4, 6, B4
  11807406  662D                      SPMASK         4
  11807408  28540904          ||      MVK     .S1    12A8h, A8
  1180740C  672C                      SPMASK         1
  1180740E  A607              ||      MVK     .L1    0, A7
  11807410  3A72              ||      ADD     .S1X   A3, B4, A3
  11807412  662D                      SPMASK         4
  11807414  69C10804          ||      MVKH    .S1    11820000h, A8  ; XREF OUT: 0x118212A8:flt_118212A8
  11807418  78E08C01          ||      ADD     .L1    A7, A3, A3
  1180741C  C80240E3          .fphead n, l, W, BU, nobr, nosat, 0011010b
  11807420  78008D01                  ADD     .L1    A8, A3, A3
  11807424  672C                      SPMASK         1
  11807426  06DC              ||      MV      .L1X   B24, A6
  11807428  64030C02          ||      LDDW    .D1    *A3, A5:A4
  1180742C  6E2C                      NOP            2
  1180742E  F007                      ADD     .L1    8, A7, A7
  11807430  6E0C                      NOP
  11807432  661C                      SPKERNEL        0,0
  11807434  75379802          ||      STNDW   .D1    A5:A4, *A6++(8)
  11807438  6E0C              ||      NOP
  1180743A  6E0C              ||      NOP
  1180743C  0C1240EB          .fphead n, l, W, BU, nobr, nosat, 1011010b
  11807440  A6A4                      MVK     .L1    5, A1
  11807442  8E0C              ||      MV      .S1    A25, A0
  11807444  00000100                  NOP            9
  11807448  E7029404                  LDW     .D2    *B5, B9
  1180744C  5402C008          ||      STH     .D1    A17, *A16
  11807450  7402F004                  STW     .D1    A9, *A28
  11807454  5AA3140D                  MVK     .L2    5, B26
  11807458  00800000                  NOP            5
  1180745C  010028E0          .fphead n, h, W, BU, nobr, nosat, 0000001b
loc_11807460:
  ; XREF IN: 0x11807368(Code_Near_Jump)
  11807460  A9738001                  MVK     .S1    0E7h, A3
  11807464  D968E90E          ||      CMPGT   .L1    11, A26, A29
  11807468  0ADF2602          ||      EXTU    .S2    B9, 22, 31, B4
  1180746C  F96A8F01                  CMPLT   .L1    A27, A3, A3
  11807470  0ABF2609          ||      EXTU    .S2    B9, 21, 31, B18
  11807474  79AF0F00                  AND     .L1    A29, A3, A0
  11807478  A016100C          ||      MV      .S1X   B4, A24
  1180747C  20A120D1            [!A0] BNOP    .S1    loc_118078E0, 5  ; XREF OUT: 0x118078E0:loc_118078E0
  11807480  58C0EE01                  SUB     .L1    A27, 10, A3
  11807484  08188F01                  EXTU    .S1    A3, 24, 24, A3
  11807488  08186B02                  EXTU    .S1    A26, 24, 24, A4
  1180748C  6E0C                      NOP
  1180748E  47B2                      MV      .L2X   A4, B5
  11807490  0ABF2600                  EXTU    .S2    B9, 21, 31, B0
  11807494  20A13220            [B0]  BNOP    .S1    loc_118074E4, 5  ; XREF OUT: 0x118074E4:loc_118074E4
  11807498  2BB87603                  MVK     .S2    0FFFFED70h, B6
  1180749C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118074A0  A09C1402          ||      SHL     .S1X   B5, 4, A4
  118074A4  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181ED70:flt_1181ED70
  118074A8  DA1F1002                  MV      .L2X   A4, B4
  118074AC  42BE1002                  ADDAD   .D2    B4, B5, B4
  118074B0  429C1804                  ADDAW   .D2    B6, B4, B8
  118074B4  D81F9002                  MV      .L1X   B4, A5
  118074B8  28C87802                  MVK     .S1    0FFFFF190h, A4
  118074BC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181F190:flt_1181F190
  118074C0  40BC1002                  ADDAW   .D1    A4, A5, A4
  118074C4  2AD87A03                  MVK     .S2    0FFFFF5B0h, B6
  118074C8  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181F5B0:flt_1181F5B0
  118074CC  429C1808                  ADDAW   .D2    B6, B4, B16
  118074D0  2A9C1402                  MVK     .S2    2938h, B4
  118074D4  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822938:flt_11822938
  118074D8  E6AA900C                  LDW     .D2    *B4[B5], B25
  118074DC  2A308003                  MVK     .S2    60h, B7
  118074E0  20A11200                  BNOP    .S1    loc_11807528, 5  ; XREF OUT: 0x11807528:loc_11807528
loc_118074E4:
  ; XREF IN: 0x11807494(Code_Near_Jump)
  118074E4  A19C1402                  SHL     .S1X   B5, 4, A4
  118074E8  2A887003          ||      MVK     .S2    0FFFFE110h, B6
  118074EC  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181E110:flt_1181E110
  118074F0  DA1F1002                  MV      .L2X   A4, B4
  118074F4  42BE1002                  ADDAD   .D2    B4, B5, B4
  118074F8  429C1804                  ADDAW   .D2    B6, B4, B8
  118074FC  D81F9002                  MV      .L1X   B4, A5
  11807500  28987202                  MVK     .S1    0FFFFE530h, A4
  11807504  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181E530:flt_1181E530
  11807508  40BC1002                  ADDAW   .D1    A4, A5, A4
  1180750C  2AA87403                  MVK     .S2    0FFFFE950h, B6
  11807510  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181E950:flt_1181E950
  11807514  429C1808                  ADDAW   .D2    B6, B4, B16
  11807518  2A0C1402                  MVK     .S2    2818h, B4
  1180751C  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822818:flt_11822818
  11807520  E6AA900C                  LDW     .D2    *B4[B5], B25
  11807524  2A308003                  MVK     .S2    60h, B7
loc_11807528:
  ; XREF IN: 0x118074E0(Code_Near_Jump)
  11807528  0BDF2602                  EXTU    .S2    B9, 22, 31, B4
  1180752C  5AA38008          ||      MVK     .L2    0, B17
  11807530  8AFDC608                  SET     .S2    B17, 23, 29, B17
  11807534  461E                      MV      .L1X   B4, A24
  11807536  2707                      MVK     .L2    0, B6
  11807538  0ADF2600          ||      EXTU    .S2    B9, 22, 31, B0
  1180753C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11807540  6AC05F03                  MVKH    .S2    0BF800000h, B6
  11807544  DA0F4433            [!B0] MV      .L2    B17, B6
  11807548  A606                      MVK     .L1    0, A5
  1180754A  A2FA                      SET     .S1    A5, 31, 31, A5
  1180754C  00000000                  NOP
  11807550  FADD1402                  XOR     .L2X   B6, A5, B4
  11807554  38098C01                  INTSPU  .L1    A3, A3
  11807558  58A38004                  MVK     .L1    0, A9
  1180755C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11807560  889DA604                  SET     .S1    A9, 20, 29, A9
  11807564  28000004                  MVK     .S1    0, A8
  11807568  A0000C03                  SPDP    .S1    A3, A7:A6
  1180756C  00000000                  NOP
  11807570  18031903                  ADDDP   .L1    A9:A8, A7:A6, A7:A6
  11807574  00A00000                  NOP            6
  11807578  38C11C08                  DPSP    .L1    A7:A6, A16
  1180757C  DB699404                  CMPGTU  .L2    3, B5, B9
  11807580  A222C802          ||      XOR     .S2    1, B18, B5
  11807584  7A2F1500                  AND     .L2    B9, B5, B0
  11807588  20A17020            [B0]  BNOP    .S1    loc_11807740, 5  ; XREF OUT: 0x11807740:loc_11807740
  1180758C  2B600009                  MVK     .S2    0C0h, B18
  11807590  FB00610F          ||      SUB     .L2    B8, B24, B30
  11807594  C308E20F          ||      SUB     .D2    B24, B16, B31
  11807598  F8129301          ||      SUB     .L1X   B24, A4, A3
  1180759C  E305A302                  SUB     .S2    B24, B8, B5
  118075A0  C308C309          ||      SUB     .D2    B16, B24, B19
  118075A4  FBEA1F0A          ||      CMPLT   .L2    B31, B7, B20
  118075A8  F890E002          ||      SUB     .L1X   A4, B24, A5
  118075AC  D91F4803                  MV      .L1X   B18, A6
  118075B0  FAAA9C04          ||      CMPLT   .L2    B5, B7, B9
  118075B4  FBCACB02                  CMPLT   .L2    B30, B18, B5
  118075B8  F8D8CC03          ||      CMPGT   .L1X   A6, B19, A7
  118075BC  7BAFA402                  AND     .L2    B5, B9, B5
  118075C0  F8BAC802          ||      CMPLT   .L1X   A5, B18, A5
  118075C4  79FF5003                  AND     .L1X   A7, B20, A6
  118075C8  DA2D9402          ||      XOR     .L2    1, B5, B5
  118075CC  F87A9C01                  CMPLT   .L1X   A3, B7, A3
  118075D0  796F9402                  AND     .L1    A3, A5, A5
  118075D4  A0229801          ||      XOR     .S1    1, A6, A3
  118075D8  797F9401                  AND     .L1X   A3, B5, A3
  118075DC  A0229402          ||      XOR     .S1    1, A5, A5
  118075E0  78AF0C00                  AND     .L1    A5, A3, A0
  118075E4  218130C0            [A0]  BNOP    .S1    loc_118076A0, 4  ; XREF OUT: 0x118076A0:loc_118076A0
  118075E8  DB1F90D3          ||[!A0] MV      .L2X   A4, B7
  118075EC  A306C0D4          ||[!A0] MV      .S2    B16, B9
  118075F0  438081D2          ||[!A0] MVK     .D2    12, B5
  118075F4  D81FE0D3          ||[!A0] MV      .L1X   B24, A7
  118075F8  D81F20D3            [!A0] MV      .L1X   B8, A6
  118075FC  01400010                  DINT
  11807600  4636              ||      MV      .L1X   B4, A9
  11807602  81EE              ||      ADD     .L2    -1, B5, B0
  11807604  D74E              ||      MV      .D2    B5, B26
  11807606  0E64              ||      MV      .S1    A8, A3
  11807608  F0084004          ||      MV      .D1    A16, A8
  1180760C  DA0F4404                  MV      .L2    B17, B8
loc_11807610:
  ; XREF IN: 0x11807668(Code_Near_Jump)
  11807610  5C0D                      LDNDW   .D1    *A6++(2), A5:A4
  11807612  6E0C                      NOP
  11807614  DD1D                      LDNDW   .D2    *B7++(2), B5:B4
  11807616  6E2C                      NOP            2
  11807618  000E1102                  MPYSP   .M1    A8, A4, A4
  1180761C  0F0064E6          .fphead n, l, DW/NDW, W, nobr, nosat, 0110011b
  11807620  00000000                  NOP
  11807624  029E2002                  MPYSP   .M2X   B4, A8, B4
  11807628  00000000                  NOP
  1180762C  18A21002                  ADDSP   .L1    A5, A4, A4
  11807630  00000000                  NOP
  11807634  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807638  00000000                  NOP
  1180763C  002E9102                  MPYSP   .M1    A9, A4, A5
  11807640  00000000                  NOP
  11807644  88FF0F02                  SET     .S1    A3, 31, 31, A4
  11807648  F89D1002                  XOR     .L1X   A4, B4, A4
  1180764C  74579C02                  STNDW   .D1    A5:A4, *A7++(10h)
  11807650  A637A402                  LDNDW   .D2    *B9++(8), B5:B4
  11807654  029E2002                  MPYSP   .M2X   B4, A8, B4
  11807658  00400000                  NOP            3
  1180765C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11807660  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807664  00200000                  NOP            2
  11807668  22907D20            [B0]  BDEC    .S2    loc_11807610, B0  ; XREF OUT: 0x11807610:loc_11807610
  1180766C  02CE9002                  MPYSP   .M2    B6, B4, B5
  11807670  6E2C                      NOP            2
  11807672  0784                      MV      .L2    B8, B4
  11807674  77219C02                  STNDW   .D1    B5:B4, *-A7(8)
  11807678  6E0C              ||      NOP
  1180767A  6E0C              ||      NOP
  1180767C  001000EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11807680  11170000                  B       .S1    loc_11807738  ; XREF OUT: 0x11807738:loc_11807738
  11807684  079E              ||      MV      .L2X   A28, B4
  11807686  A68D              ||      MVK     .L1    12, A3
  11807688  01600010          ||      RINT
  1180768C  968C              ||      MV      .D1    A25, A4
  1180768E  3402                      STH     .D1    A3, *A4
  11807690  21813001          ||      BNOP    .S1    loc_118078E0, 4  ; XREF OUT: 0x118078E0:loc_118078E0
  11807694  F702900C          ||      STW     .D2    B25, *B4
  11807698  6E0C              ||      NOP
  1180769A  6E0C              ||      NOP
  1180769C  8C1042E9          .fphead n, l, W, BU, nobr, nosat, 1001010b
loc_118076A0:
  ; XREF IN: 0x118075E4(Code_Near_Jump)
  118076A0  07AC                      MV      .L2    B24, B5
  118076A2  5736              ||      MV      .D2X   A4, B9
  118076A4  D91F4004          ||      MV      .L1X   B16, A8
  118076A8  2A06000B          ||      MVK     .S2    0Ch, B22
  118076AC  5AE0DB03                  SUB     .L2    B22, 1, B7
  118076B0  670E                      SPLOOPD        5
  118076B2  EFDB              ||      MVC     .S2    B7, ILC
  118076B4  A637A40A                  LDNDW   .D2    *B9++(8), B21:B20
  118076B8  A637A009                  LDNDW   .D2    *B8++(8), B19:B18
  118076BC  030120E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  118076C0  2437A003                  LDNDW   .D1    *A8++(8), A7:A6
  118076C4  6E2C                      NOP            2
  118076C6  672C                      SPMASK         1
  118076C8  D91FC404          ||      MV      .L1X   B17, A9
  118076CC  029EC208          ||      MPYSP   .M2X   B20, A16, B17
  118076D0  025EC203                  MPYSP   .M2X   B18, A16, B7
  118076D4  000E1A02                  MPYSP   .M1    A16, A6, A4
  118076D8  00000000                  NOP
  118076DC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118076E0  1AA24609                  ADDSP   .L2    B21, B17, B18
  118076E4  1A629E03                  ADDSP   .L2    B19, B7, B7
  118076E8  E62C                      SPMASK         2
  118076EA  2704              ||      MVK     .L2    0, B0
  118076EC  18E21002          ||      ADDSP   .L1    A7, A4, A4
  118076F0  8AFFC308                  SET     .S2    B16, 31, 31, B17
  118076F4  672C                      SPMASK         1
  118076F6  0633              ||      MV      .L1X   B6, A1
  118076F8  E2424603          ||      XOR     .S2    B18, B17, B6
  118076FC  300C88E4          .fphead n, h, W, BU, nobr, nosat, 0100100b
  11807700  01003300                  SPMASK         S1,S2
  11807704  A306580D          ||      MV      .S2    B22, B26
  11807708  A1119501          ||      ADD     .S1X   8, B5, A3
  1180770C  028E9C03          ||      MPYSP   .M2    B4, B7, B7
  11807710  002E9202                  MPYSP   .M1    A17, A4, A5
  11807714  00200000                  NOP            2
  11807718  D90F2402                  MV      .L1    A9, A4
  1180771C  F6579403          ||      STNDW   .D2    B7:B6, *B5++(10h)
  11807720  0140030C                  SPKERNEL        3,0
  11807724  74578C02          ||      STNDW   .D1    A5:A4, *A3++(10h)
  11807728  2041E000                  BNOP    .S1    loc_118078E0, 2  ; XREF OUT: 0x118078E0:loc_118078E0
  1180772C  868C                      MV      .L1    A25, A4
  1180772E  079E              ||      MV      .L2X   A28, B4
  11807730  9289              ||      MVK     .S1    12, A3
  11807732  3402                      STH     .D1    A3, *A4
  11807734  F602900C          ||      STW     .D2    B25, *B4
loc_11807738:
  ; XREF IN: 0x11807680(Code_Near_Jump)
  11807738  00000000                  NOP
  1180773C  C00202E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
loc_11807740:
  ; XREF IN: 0x11807588(Code_Near_Jump)
  11807740  9206                      MVK     .S1    128, A5
  11807742  D303              ||      MVK     .S2    64, B7
  11807744  C308230F          ||      SUB     .D2    B8, B24, B30
  11807748  F9906003          ||      SUB     .L1X   A4, B24, A6
  1180774C  FA00C30F          ||      SUB     .L2    B24, B16, B31
  11807750  FB006209                  SUB     .L2    B16, B24, B18
  11807754  C308E102          ||      SUB     .D2    B24, B8, B5
  11807758  E3159304          ||      SUB     .S2X   B24, A4, B9
  1180775C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11807760  2820800F          ||      MVK     .S1    40h, A31
  11807764  FBAA9C09                  CMPLT   .L2    B5, B7, B19
  11807768  28408003          ||      MVK     .S1    80h, A7
  1180776C  FBDA9702                  CMPLT   .L2X   B30, A5, B5
  11807770  F8B8C801          ||      CMPGT   .L1X   A5, B18, A3
  11807774  FBEA9F03                  CMPLT   .L2    B31, B7, B7
  11807778  E3A7CC02          ||      AND     .S2    B5, B19, B5
  1180777C  F8F8A702          ||      CMPGT   .L1X   A31, B9, A5
  11807780  DA2D9402                  XOR     .L2    1, B5, B5
  11807784  E1771C03                  AND     .S1X   A3, B7, A6
  11807788  F8CA9C01          ||      CMPLT   .L1    A6, A7, A3
  1180778C  79AF8C02                  AND     .L1    A5, A3, A5
  11807790  A0229801          ||      XOR     .S1    1, A6, A3
  11807794  797F9402                  AND     .L1X   A3, B5, A5
  11807798  A0229401          ||      XOR     .S1    1, A5, A3
  1180779C  786F1400                  AND     .L1    A3, A5, A0
  118077A0  111800C0            [A0]  B       .S1    loc_11807860  ; XREF OUT: 0x11807860:loc_11807860
  118077A4  DB0FE0C2          ||[A0]  MV      .L2    B24, B5
  118077A8  2B0400CB          ||[A0]  MVK     .S2    8, B22
  118077AC  D91F40C4          ||[A0]  MV      .L1X   B16, A8
  118077B0  F21890C4          ||[A0]  MV      .D2X   A4, B9
  118077B4  D81F20D3            [!A0] MV      .L1X   B8, A6
  118077B8  DA1F90D3            [!A0] MV      .L2X   A4, B7
  118077BC  DA0FC0D4            [!A0] MV      .L2    B16, B9
  118077C0  5AA3A0D2            [!A0] MVK     .L2    8, B5
  118077C4  D81FE0D3            [!A0] MV      .L1X   B24, A7
  118077C8  01400010                  DINT
  118077CC  4636              ||      MV      .L1X   B4, A9
  118077CE  81EE              ||      ADD     .L2    -1, B5, B0
  118077D0  D74E              ||      MV      .D2    B5, B26
  118077D2  0E64              ||      MV      .S1    A8, A3
  118077D4  F0084004          ||      MV      .D1    A16, A8
  118077D8  DA0F4404                  MV      .L2    B17, B8
  118077DC  C00300E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
loc_118077E0:
  ; XREF IN: 0x11807834(Code_Near_Jump)
  118077E0  5C0D                      LDNDW   .D1    *A6++(2), A5:A4
  118077E2  6E0C                      NOP
  118077E4  DD1D                      LDNDW   .D2    *B7++(2), B5:B4
  118077E6  6E2C                      NOP            2
  118077E8  000E1102                  MPYSP   .M1    A8, A4, A4
  118077EC  00000000                  NOP
  118077F0  029E2002                  MPYSP   .M2X   B4, A8, B4
  118077F4  00000000                  NOP
  118077F8  18A21002                  ADDSP   .L1    A5, A4, A4
  118077FC  000064E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000011b
  11807800  00000000                  NOP
  11807804  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807808  00000000                  NOP
  1180780C  002E9102                  MPYSP   .M1    A9, A4, A5
  11807810  00000000                  NOP
  11807814  88FF0F02                  SET     .S1    A3, 31, 31, A4
  11807818  F89D1002                  XOR     .L1X   A4, B4, A4
  1180781C  74579C02                  STNDW   .D1    A5:A4, *A7++(10h)
  11807820  A637A402                  LDNDW   .D2    *B9++(8), B5:B4
  11807824  029E2002                  MPYSP   .M2X   B4, A8, B4
  11807828  00400000                  NOP            3
  1180782C  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807830  00200000                  NOP            2
  11807834  22107E20            [B0]  BDEC    .S2    loc_118077E0, B0  ; XREF OUT: 0x118077E0:loc_118077E0
  11807838  02CE9002                  MPYSP   .M2    B6, B4, B5
  1180783C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11807840  6E2C                      NOP            2
  11807842  0784                      MV      .L2    B8, B4
  11807844  76219C02                  STNDW   .D1    B5:B4, *-A7(8)
  11807848  21815000                  BNOP    .S1    loc_118078E0, 4  ; XREF OUT: 0x118078E0:loc_118078E0
  1180784C  079E              ||      MV      .L2X   A28, B4
  1180784E  A60D              ||      MVK     .L1    8, A3
  11807850  01600010          ||      RINT
  11807854  968C              ||      MV      .D1    A25, A4
  11807856  3402                      STH     .D1    A3, *A4
  11807858  F602900C          ||      STW     .D2    B25, *B4
  1180785C  C00822E5          .fphead n, l, W, BU, nobr, nosat, 0101001b
loc_11807860:
  ; XREF IN: 0x118077A0(Code_Near_Jump)
  11807860  5AE0DB03                  SUB     .L2    B22, 1, B7
  11807864  670E                      SPLOOPD        5
  11807866  EFDB              ||      MVC     .S2    B7, ILC
  11807868  A637A40A                  LDNDW   .D2    *B9++(8), B21:B20
  1180786C  A637A009                  LDNDW   .D2    *B8++(8), B19:B18
  11807870  2437A003                  LDNDW   .D1    *A8++(8), A7:A6
  11807874  6E2C                      NOP            2
  11807876  672C                      SPMASK         1
  11807878  D91FC404          ||      MV      .L1X   B17, A9
  1180787C  040840E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11807880  029EC208          ||      MPYSP   .M2X   B20, A16, B17
  11807884  025EC203                  MPYSP   .M2X   B18, A16, B7
  11807888  000E1A02                  MPYSP   .M1    A16, A6, A4
  1180788C  00000000                  NOP
  11807890  1AA24609                  ADDSP   .L2    B21, B17, B18
  11807894  1A629E03                  ADDSP   .L2    B19, B7, B7
  11807898  E62C                      SPMASK         2
  1180789A  2704              ||      MVK     .L2    0, B0
  1180789C  003008E8          .fphead n, h, W, BU, nobr, nosat, 1000000b
  118078A0  18E21002          ||      ADDSP   .L1    A7, A4, A4
  118078A4  8AFFC308                  SET     .S2    B16, 31, 31, B17
  118078A8  672C                      SPMASK         1
  118078AA  0633              ||      MV      .L1X   B6, A1
  118078AC  E2424603          ||      XOR     .S2    B18, B17, B6
  118078B0  662F                      SPMASK         0Ch
  118078B2  4F4F              ||      MV      .S2    B6, B26
  118078B4  A1119501          ||      ADD     .S1X   8, B5, A3
  118078B8  028E9C03          ||      MPYSP   .M2    B4, B7, B7
  118078BC  300388E2          .fphead n, h, W, BU, nobr, nosat, 0010100b
  118078C0  002E9202                  MPYSP   .M1    A17, A4, A5
  118078C4  6E2C                      NOP            2
  118078C6  8684                      MV      .L1    A9, A4
  118078C8  F53C              ||      STNDW   .D2    B7:B6, *B5++(4)
  118078CA  679C                      SPKERNEL        3,0
  118078CC  74578C02          ||      STNDW   .D1    A5:A4, *A3++(10h)
  118078D0  079E                      MV      .L2X   A28, B4
  118078D2  A60D              ||      MVK     .L1    8, A3
  118078D4  8E8C              ||      MV      .S1    A25, A4
  118078D6  3402                      STH     .D1    A3, *A4
  118078D8  F602900C          ||      STW     .D2    B25, *B4
  118078DC  280BC7E6          .fphead n, l, DW/NDW, NW, nobr, nosat, 0110110b
loc_118078E0:
  ; XREF IN: 0x1180747C(Code_Near_Jump), 0x11807690(Code_Near_Jump), 0x11807728(Code_Near_Jump), 0x11807848(Code_Near_Jump)
  118078E0  ABAF0002                  MVK     .S2    15Fh, B4
  118078E4  28738001          ||      MVK     .S1    0E6h, A3
  118078E8  FA986C02                  CMPGT   .L2X   B4, A27, B4
  118078EC  F8688F01                  CMPGT   .L1    A27, A3, A3
  118078F0  787F9001                  AND     .L1X   A3, B4, A3
  118078F4  78AF0F00                  AND     .L1    A29, A3, A0
  118078F8  20A1ACD0            [!A0] BNOP    .S1    loc_11807B90, 5  ; XREF OUT: 0x11807B90:loc_11807B90
  118078FC  10901B00                  B       .S1    sub_11815560  ; XREF OUT: 0x11815560:sub_11815560
  11807900  285F8001                  MVK     .S1    0BEh, A3
  11807904  F8600F02                  SUB     .L1    A27, A3, A4
  11807908  62218401                  ADDKPC  .S2    loc_11807910, B3, 1  ; XREF OUT: 0x11807910:loc_11807910
  1180790C  5AA31402                  MVK     .L2    5, B4
loc_11807910:
  ; XREF IN: 0x11807908(Code_Near_Jump)
  11807910  08189301                  EXTU    .S1    A4, 24, 24, A3
  11807914  0818EB04                  EXTU    .S1    A26, 24, 24, A9
  11807918  28CC1402                  MVK     .S1    2998h, A4
  1180791C  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822998:flt_11822998
  11807920  662A910C                  LDW     .D1    *A4[A9], B25
  11807924  2830800F                  MVK     .S1    60h, A31
  11807928  D206                      MVK     .S1    192, A5
  1180792A  6E2C                      NOP            2
  1180792C  DA0F640A                  MV      .L2    B25, B20
  11807930  2706                      MVK     .L2    0, B4
  11807932  9303              ||      MVK     .S2    0, B7
  11807934  D80F6000          ||      MV      .L1    A24, A0
  11807938  6AC05F02                  MVKH    .S2    0BF800000h, B4
  1180793C  000380E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  11807940  DB0F1004                  MV      .L2    B4, B8
  11807944  8AFD9E03          ||      SET     .S2    B7, 23, 29, B7
  11807948  DA0F1CD4            [!A0] MV      .L2    B7, B8
  1180794C  38098C01                  INTSPU  .L1    A3, A3
  11807950  00600000                  NOP            4
  11807954  1AF28C02                  ADDSP   .L2X   B7, A3, B5
  11807958  2B180302                  MVK     .S2    630h, B4
  1180795C  29F87E03          ||      MVK     .S1    0FFFFFDF0h, A6
  11807960  802EFD01          ||      MPYUS   .M1    A9, A31, A3
  11807964  6BC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11820630:flt_11820630
  11807968  E8C00803          ||      MVKH    .S1    11810000h, A6  ; XREF OUT: 0x1181FDF0:flt_1181FDF0
  1180796C  C3081303                  SUB     .D2    B4, B24, B6
  11807970  29088103          ||      MVK     .S1    210h, A7
  11807974  F9D06002          ||      SUB     .L1X   A6, B24, A4
  11807978  2A5E8004          ||      MVK     .S2    0BCh, B9
  1180797C  F9121B08                  SUB     .L1X   B24, A6, A16
  11807980  69C18803          ||      MVKH    .S1    11820000h, A7  ; XREF OUT: 0x11820210:flt_11820210
  11807984  41880C02          ||      ADD     .D1    A3, A4, A4
  11807988  FA00930F          ||      SUB     .L2    B24, B4, B31
  1180798C  E1719809                  ADD     .S1X   A3, B6, A19
  11807990  C168C008          ||      SUB     .D1    A16, A3, A17
  11807994  F98A1408          ||      CMPLT   .L1    A4, A5, A16
  11807998  FAF00F03          ||      SUB     .L2X   B31, A3, B6
  1180799C  71FD600F                  SUB     .S1X   A7, B24, A30
  118079A0  F96A1602          ||      CMPLT   .L1    A19, A5, A4
  118079A4  FACA2403          ||      CMPLT   .L2    B6, B9, B6
  118079A8  F8F06004                  SUB     .L1X   A7, B24, A8
  118079AC  F93AA608                  CMPLT   .L1X   A17, B9, A17
  118079B0  E1612004          ||      ADD     .S1    A3, A8, A8
  118079B4  C168F801          ||      SUB     .D1    A30, A3, A3
  118079B8  7ADF1003          ||      AND     .L2X   B6, A4, B6
  118079BC  E107C60B                  AND     .S1    A16, A17, A23
  118079C0  F90A1504          ||      CMPLT   .L1    A8, A5, A8
  118079C4  DA2D1803          ||      XOR     .L2    1, B6, B6
  118079C8  F97AA402                  CMPLT   .L1X   A3, B9, A5
  118079CC  A0225C02          ||      XOR     .S1    1, A23, A4
  118079D0  79AFA001                  AND     .L1    A5, A8, A3
  118079D4  CEA3              ||      MV      .S1    A7, A5
  118079D6  E6F9                      XOR     .L1    A3, 1, A3
  118079D8  7ADF1003          ||      AND     .L2X   B6, A4, B6
  118079DC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118079E0  4692                      MV      .L1X   B4, A4
  118079E2  89D5                      AND     .L2X   B6, A3, B0
  118079E4  A3BC2432            [!B0] SHL     .S2X   A9, 5, B4
  118079E8  A1CCA421          ||[B0]  SHL     .S1    A9, 6, A3
  118079EC  59A3803F          ||[!B0] MVK     .L1    0, A31
  118079F0  5BA3802F          ||[B0]  MVK     .L2    0, B31
  118079F4  F308E028          ||[B0]  MV      .D2    B24, B17
  118079F8  F0186038          ||[!B0] MV      .D1X   B24, A16
  118079FC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11807A00  A3BC2422            [B0]  SHL     .S2X   A9, 5, B4
  11807A04  A1CCA431          ||[!B0] SHL     .S1    A9, 6, A3
  11807A08  5AA3302F          ||[B0]  MVK     .L2    12, B30
  11807A0C  111F0020            [B0]  B       .S1    loc_11807AF8  ; XREF OUT: 0x11807AF8:loc_11807AF8
  11807A10  79709033          ||[!B0] ADD     .L1X   A3, B4, A7
  11807A14  5AA33032          ||[!B0] MVK     .L2    12, B4
  11807A18  79709023            [B0]  ADD     .L1X   A3, B4, A7
  11807A1C  41E89431          ||[!B0] ADD     .D1    A5, A7, A3
  11807A20  89FFFF32          ||[!B0] SET     .S1    A31, 31, 31, A5
  11807A24  8AFF7F22          ||[B0]  SET     .S2    B31, 31, 31, B4
  11807A28  79C09C21            [B0]  ADD     .L1    A6, A7, A3
  11807A2C  FB0D1129          ||[B0]  XOR     .L2    B8, B4, B18
  11807A30  E1819C2B          ||[B0]  ADD     .S1    A4, A7, A23
  11807A34  40E89423          ||[B0]  ADD     .D1    A5, A7, A7
  11807A38  F9BDA038            [!B0] XOR     .L1X   A5, B8, A17
  11807A3C  E1819C34          ||[!B0] ADD     .S1    A4, A7, A9
  11807A40  40E81839          ||[!B0] ADD     .D1    A6, A7, A18
  11807A44  DA1F0C33            [!B0] MV      .L2X   A3, B6
  11807A48  DA1F8C29            [B0]  MV      .L2X   A3, B19
  11807A4C  01400010                  DINT
  11807A50  59A30004          ||      MVK     .L1    0, A8
  11807A54  474E              ||      MV      .L2    B4, B26
  11807A56  0EF4              ||      MV      .S1X   B8, A7
  11807A58  C2291000          ||      SUB     .D2    B4, 1, B0
  11807A5C  000C00E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11807A60  C673                      MV      .L1X   B7, A3
  11807A62  C6D2                      MV      .L1X   B5, A6
loc_11807A64:
  ; XREF IN: 0x11807AC0(Code_Near_Jump)
  11807A64  64374802                  LDDW    .D1    *A18++(8), A5:A4
  11807A68  6E0C                      NOP
  11807A6A  4D1D                      LDDW    .D2    *B6++(8), B5:B4
  11807A6C  00200000                  NOP            2
  11807A70  00CE1002                  MPYSP   .M1    A6, A4, A4
  11807A74  00000000                  NOP
  11807A78  029E1802                  MPYSP   .M2X   B4, A6, B4
  11807A7C  0000A4E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000101b
  11807A80  00000000                  NOP
  11807A84  18A21002                  ADDSP   .L1    A5, A4, A4
  11807A88  00000000                  NOP
  11807A8C  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807A90  00000000                  NOP
  11807A94  002E9202                  MPYSP   .M1    A17, A4, A5
  11807A98  00000000                  NOP
  11807A9C  88FF2302                  SET     .S1    A8, 31, 31, A4
  11807AA0  F89D1002                  XOR     .L1X   A4, B4, A4
  11807AA4  7457C002                  STNDW   .D1    A5:A4, *A16++(10h)
  11807AA8  64372402                  LDDW    .D1    *A9++(8), A5:A4
  11807AAC  00CE1002                  MPYSP   .M1    A6, A4, A4
  11807AB0  00400000                  NOP            3
  11807AB4  18A21002                  ADDSP   .L1    A5, A4, A4
  11807AB8  00200000                  NOP            2
  11807ABC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11807AC0  22307D20            [B0]  BDEC    .S2    loc_11807A64, B0  ; XREF OUT: 0x11807A64:loc_11807A64
  11807AC4  00EE9002                  MPYSP   .M1    A7, A4, A5
  11807AC8  6E2C                      NOP            2
  11807ACA  C681                      MV      .L1    A3, A4
  11807ACC  7521C002                  STNDW   .D1    A5:A4, *-A16(8)
  11807AD0  6E0C              ||      NOP
  11807AD2  6E0C              ||      NOP
  11807AD4  6E0C              ||      NOP
  11807AD6  6E0C              ||      NOP
  11807AD8  6E0C              ||      NOP
  11807ADA  6E0C              ||      NOP
  11807ADC  001F80EE          .fphead n, l, W, BU, nobr, nosat, 1110100b
  11807AE0  21815800                  BNOP    .S1    loc_11807B90, 4  ; XREF OUT: 0x11807B90:loc_11807B90
  11807AE4  868C              ||      MV      .L1    A25, A4
  11807AE6  079E              ||      MV      .L2X   A28, B4
  11807AE8  41808101          ||      MVK     .D1    12, A3
  11807AEC  00600010          ||      RINT
  11807AF0  55029001                  STH     .D1    A3, *A4
  11807AF4  F602100A          ||      STW     .D2    B20, *B4
loc_11807AF8:
  ; XREF IN: 0x11807A0C(Code_Near_Jump)
  11807AF8  5AE07B02                  SUB     .L2    B30, 1, B4
  11807AFC  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11807B00  E70D                      SPLOOPD        4
  11807B02  6FDA              ||      MVC     .S2    B4, ILC
  11807B04  64375C09                  LDDW    .D1    *A23++(8), A19:A18
  11807B08  672C                      SPMASK         1
  11807B0A  C617              ||      MV      .L1X   B7, A8
  11807B0C  65371C0A          ||      LDDW    .D1    *A7++(8), A21:A20
  11807B10  E6374C03          ||      LDDW    .D2    *B19++(8), B7:B6
  11807B14  6E2C                      NOP            2
  11807B16  672C                      SPMASK         1
  11807B18  D81F9404          ||      MV      .L1X   B5, A9
  11807B1C  3108A0E4          .fphead n, l, W, BU, nobr, nosat, 0100101b
  11807B20  002E4903                  MPYSP   .M1    A9, A18, A6
  11807B24  03DEA404                  MPYSP   .M2X   B6, A9, B9
  11807B28  A006CC08          ||      MV      .S1    A19, A17
  11807B2C  002E5102                  MPYSP   .M1    A9, A20, A4
  11807B30  672C                      SPMASK         1
  11807B32  0614              ||      MV      .L1X   B8, A0
  11807B34  B3071C04          ||      ROTL    .M2    B7, 0, B8
  11807B38  B0075409          ||      ROTL    .M1    A21, 0, A18
  11807B3C  000308E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
  11807B40  00000000                  NOP
  11807B44  18229A01                  ADDSP   .L1    A17, A6, A3
  11807B48  19429201                  ADDSP   .L1    A18, A4, A3
  11807B4C  1A022503          ||      ADDSP   .L2    B8, B9, B6
  11807B50  6E2C                      NOP            2
  11807B52  662E                      SPMASK         8
  11807B54  010E8E02          ||      MPYSP   .M1    A16, A3, A5
  11807B58  1300              ||      MVK     .S2    0, B0
  11807B5A  66AD                      SPMASK         24h ; '$'
  11807B5C  002208EA          .fphead n, h, W, BU, nobr, nosat, 1010000b
  11807B60  A111450B          ||      ADD     .S1X   8, B17, A22
  11807B64  F308780D          ||      MV      .D2    B30, B26
  11807B68  8BFF4302          ||      SET     .S2    B16, 31, 31, B4
  11807B6C  024E9A02          ||      MPYSP   .M2    B18, B6, B5
  11807B70  FA9D0C02                  XOR     .L2X   B4, A3, B4
  11807B74  A0062002                  MV      .S1    A8, A4
  11807B78  7457D802                  STNDW   .D1    A5:A4, *A22++(10h)
  11807B7C  01400302                  SPKERNEL        4,0
  11807B80  F657C402          ||      STNDW   .D2    B5:B4, *B17++(10h)
  11807B84  079E                      MV      .L2X   A28, B4
  11807B86  A68D              ||      MVK     .L1    12, A3
  11807B88  8E8C              ||      MV      .S1    A25, A4
  11807B8A  3402                      STH     .D1    A3, *A4
  11807B8C  F602100A          ||      STW     .D2    B20, *B4
loc_11807B90:
  ; XREF IN: 0x118078F8(Code_Near_Jump), 0x11807AE0(Code_Near_Jump)
  11807B90  28AF8001                  MVK     .S1    15Eh, A3
  11807B94  F8688F01                  CMPGT   .L1    A27, A3, A3
  11807B98  78AF0F00                  AND     .L1    A29, A3, A0
  11807B9C  2C00C2E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11807BA0  20A1BDD0            [!A0] BNOP    .S1    loc_11807E94, 5  ; XREF OUT: 0x11807E94:loc_11807E94
  11807BA4  10381B00                  B       .S1    sub_11815560  ; XREF OUT: 0x11815560:sub_11815560
  11807BA8  28658001                  MVK     .S1    0CAh, A3
  11807BAC  F8600F02                  SUB     .L1    A27, A3, A4
  11807BB0  62218601                  ADDKPC  .S2    loc_11807BB8, B3, 1  ; XREF OUT: 0x11807BB8:loc_11807BB8
  11807BB4  5AA31402                  MVK     .L2    5, B4
loc_11807BB8:
  ; XREF IN: 0x11807BB0(Code_Near_Jump)
  11807BB8  08189301                  EXTU    .S1    A4, 24, 24, A3
  11807BBC  0818EB04                  EXTU    .S1    A26, 24, 24, A9
  11807BC0  28B41402                  MVK     .S1    2968h, A4
  11807BC4  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822968:flt_11822968
  11807BC8  662A910C                  LDW     .D1    *A4[A9], B25
  11807BCC  2A300009                  MVK     .S2    60h, B18
  11807BD0  329F                      MVK     .S1    188, A6
  11807BD2  D207                      MVK     .S1    192, A7
  11807BD4  00000000                  NOP
  11807BD8  7602F00C                  STW     .D1    B25, *A28
  11807BDC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11807BE0  2707                      MVK     .L2    0, B6
  11807BE2  060C              ||      MV      .L1    A24, A0
  11807BE4  2A000004          ||      MVK     .S2    0, B8
  11807BE8  8AFD2204                  SET     .S2    B8, 23, 29, B8
  11807BEC  6AC05F03                  MVKH    .S2    0BF800000h, B6
  11807BF0  DA0F20D3            [!A0] MV      .L2    B8, B6
  11807BF4  38098C01                  INTSPU  .L1    A3, A3
  11807BF8  2706                      MVK     .L2    0, B4
  11807BFA  A706                      MVK     .L2    0, B5
  11807BFC  030020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11807C00  8A9D9602                  SET     .S2    B5, 20, 29, B5
  11807C04  A0000C02                  SPDP    .S1    A3, A5:A4
  11807C08  00200000                  NOP            2
  11807C0C  1A931002                  ADDDP   .L2X   B5:B4, A5:A4, B5:B4
  11807C10  00A00000                  NOP            6
  11807C14  3A819409                  DPSP    .L2    B5:B4, B19
  11807C18  00400000                  NOP            3
  11807C1C  026E4E0A                  MPYSP   .M2    B19, B19, B20
  11807C20  A68D                      MVK     .L1    12, A3
  11807C22  8E8C              ||      MV      .S1    A25, A4
  11807C24  54029001                  STH     .D1    A3, *A4
  11807C28  2706                      MVK     .L2    0, B4
  11807C2A  23FA                      SET     .S2    B4, 31, 31, B4
  11807C2C  FACD900A                  XOR     .L2    B6, B4, B21
  11807C30  2B706D08                  MVK     .S2    0FFFFDAE0h, B16
  11807C34  835D2609          ||      MPYSU   .M2X   B18, A9, B18
  11807C38  28488001          ||      MVK     .S1    90h, A3
  11807C3C  0100A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11807C40  EBC00808                  MVKH    .S2    11810000h, B16  ; XREF OUT: 0x1181DAE0:flt_1181DAE0
  11807C44  29586A02          ||      MVK     .S1    0FFFFD4B0h, A4
  11807C48  802E8D08          ||      MPYUS   .M1    A9, A3, A17
  11807C4C  FB004302                  SUB     .L2    B24, B16, B4
  11807C50  E9C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181D4B0:flt_1181D4B0
  11807C54  2BE8FC08          ||      MVK     .S2    0FFFFF9D0h, B17
  11807C58  C208C30F          ||      SUB     .D2    B16, B24, B31
  11807C5C  F9906004                  SUB     .L1X   A4, B24, A8
  11807C60  EBC08808          ||      MVKH    .S2    11810000h, B17  ; XREF OUT: 0x1181F9D0:flt_1181F9D0
  11807C64  288E800F          ||      MVK     .S1    11Ch, A31
  11807C68  F9129301                  SUB     .L1X   B24, A4, A3
  11807C6C  E121220F          ||      ADD     .S1    A17, A8, A30
  11807C70  7BF0C703          ||      ADD     .L2X   B31, A17, B7
  11807C74  C308C702          ||      SUB     .D2    B17, B24, B5
  11807C78  2A8E000F          ||      MVK     .S2    11Ch, B30
  11807C7C  713D1208                  SUB     .S1X   A17, B4, A16
  11807C80  C1288E02          ||      SUB     .D1    A3, A17, A5
  11807C84  F9CA9F01          ||      CMPLT   .L1    A30, A7, A3
  11807C88  E305C70E          ||      SUB     .S2    B24, B17, B29
  11807C8C  FBFA9C03          ||      CMPLT   .L2X   B7, A7, B7
  11807C90  42A8C802          ||      ADD     .D2    B18, B5, B5
  11807C94  F9AAFC02                  CMPLT   .L1    A5, A31, A5
  11807C98  E3A54B02          ||      SUB     .S2    B29, B18, B4
  11807C9C  FBBA9C02          ||      CMPLT   .L2X   B5, A7, B5
  11807CA0  A016C403          ||      MV      .S1X   B17, A7
  11807CA4  FBD8430B                  CMPGT   .L2X   B30, A16, B22
  11807CA8  786F9401          ||      AND     .L1    A3, A5, A3
  11807CAC  7BEFD803                  AND     .L2    B7, B22, B7
  11807CB0  A1228C02          ||      XOR     .S1    1, A3, A5
  11807CB4  F8D89001          ||      CMPGT   .L1X   A6, B4, A3
  11807CB8  DB2D1C0E                  XOR     .L2    1, B7, B28
  11807CBC  787F9401          ||      AND     .L1X   A3, B5, A3
  11807CC0  7A9F1702                  AND     .L2X   B28, A5, B4
  11807CC4  E6F9                      XOR     .L1    A3, 1, A3
  11807CC6  0876                      AND     .L1X   A3, B4, A0
  11807CC8  132000C0            [A0]  B       .S2    loc_11807DC0  ; XREF OUT: 0x11807DC0:loc_11807DC0
  11807CCC  A1ECA4D1          ||[!A0] SHL     .S1    A9, 7, A3
  11807CD0  DB1FA4D3          ||[!A0] MV      .L2X   A9, B7
  11807CD4  D80FA4C1          ||[A0]  MV      .L1    A9, A3
  11807CD8  A39C24D2            [!A0] SHL     .S2X   A9, 4, B4
  11807CDC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11807CE0  A0EC24C3          ||[A0]  SHL     .S1    A9, 7, A6
  11807CE4  7B900CD2            [!A0] ADD     .L2X   B4, A3, B4
  11807CE8  A2CC9CD2          ||[!A0] SHL     .S2    B7, 6, B5
  11807CEC  A3AC9CD3            [!A0] SHL     .S2    B7, 5, B7
  11807CF0  7A0092D4          ||[!A0] ADD     .L2    B16, B4, B9
  11807CF4  7BE094D2            [!A0] ADD     .L2    B7, B5, B5
  11807CF8  799010D3          ||[!A0] ADD     .L1X   A4, B4, A6
  11807CFC  438001D2          ||[!A0] MVK     .D2    12, B4
  11807D00  A29C24C2          ||[A0]  SHL     .S2X   A9, 4, B4
  11807D04  7BB09CD3            [!A0] ADD     .L2X   B5, A7, B7
  11807D08  D81FE0D3          ||[!A0] MV      .L1X   B24, A7
  11807D0C  D91F5408                  MV      .L1X   B21, A16
  11807D10  01400010          ||      DINT
  11807D14  9201              ||      MVK     .S1    0, A3
  11807D16  474E              ||      MV      .L2    B4, B26
  11807D18  C2291000          ||      SUB     .D2    B4, 1, B0
  11807D1C  000C00E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11807D20  C615                      MV      .L1X   B3, A8
  11807D22  4636                      MV      .L1X   B4, A9
loc_11807D24:
  ; XREF IN: 0x11807DA0(Code_Near_Jump)
  11807D24  24831802                  LDNDW   .D1    *A6(4), A5:A4
  11807D28  64761802                  LDW     .D1    *A6++(0Ch), A4
  11807D2C  00400000                  NOP            3
  11807D30  000E1102                  MPYSP   .M1    A8, A4, A4
  11807D34  002E9108                  MPYSP   .M1    A9, A4, A17
  11807D38  E6371C02                  LDDW    .D2    *B7++(8), B5:B4
  11807D3C  000028E0          .fphead n, h, W, BU, nobr, nosat, 0000001b
  11807D40  00200000                  NOP            2
  11807D44  18824402                  ADDSP   .L1    A4, A17, A4
  11807D48  00000000                  NOP
  11807D4C  029E2002                  MPYSP   .M2X   B4, A8, B4
  11807D50  00000000                  NOP
  11807D54  18A21002                  ADDSP   .L1    A5, A4, A4
  11807D58  00000000                  NOP
  11807D5C  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807D60  00000000                  NOP
  11807D64  000E9202                  MPYSP   .M1    A16, A4, A5
  11807D68  00000000                  NOP
  11807D6C  88FF0F02                  SET     .S1    A3, 31, 31, A4
  11807D70  F89D1002                  XOR     .L1X   A4, B4, A4
  11807D74  74579C02                  STNDW   .D1    A5:A4, *A7++(10h)
  11807D78  A6832402                  LDNDW   .D2    *B9(4), B5:B4
  11807D7C  E6762402                  LDW     .D2    *B9++(0Ch), B4
  11807D80  00400000                  NOP            3
  11807D84  029E2008                  MPYSP   .M2X   B4, A8, B16
  11807D88  029E2402                  MPYSP   .M2X   B4, A9, B4
  11807D8C  00400000                  NOP            3
  11807D90  1A021202                  ADDSP   .L2    B16, B4, B4
  11807D94  00400000                  NOP            3
  11807D98  1AA21002                  ADDSP   .L2    B5, B4, B4
  11807D9C  00200000                  NOP            2
  11807DA0  22307C20            [B0]  BDEC    .S2    loc_11807D24, B0  ; XREF OUT: 0x11807D24:loc_11807D24
  11807DA4  02CE9002                  MPYSP   .M2    B6, B4, B5
  11807DA8  00200000                  NOP            2
  11807DAC  DA0F2002                  MV      .L2    B8, B4
  11807DB0  76219C02                  STNDW   .D1    B5:B4, *-A7(8)
  11807DB4  21A13D00                  BNOP    .S1    loc_11807E94, 5  ; XREF OUT: 0x11807E94:loc_11807E94
  11807DB8  01600010          ||      RINT
  11807DBC  00000000          ||      NOP
loc_11807DC0:
  ; XREF IN: 0x11807CC8(Code_Near_Jump)
  11807DC0  DAC5                      SHL     .S1    A3, 6, A5
  11807DC2  4193              ||      ADD     .L2X   B4, A6, B4
  11807DC4  D91FE008          ||      MV      .L1X   B24, A17
  11807DC8  2A06800F          ||      MVK     .S2    0Ch, B31
  11807DCC  7B009202                  ADD     .L2    B16, B4, B5
  11807DD0  82A5              ||      SHL     .S1    A3, 5, A3
  11807DD2  B062                      ADD     .L1    A3, A5, A3
  11807DD4  79E00C08                  ADD     .L1    A7, A3, A16
  11807DD8  E0919001          ||      ADD     .S1X   A4, B4, A3
  11807DDC  030020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11807DE0  5AE07F02                  SUB     .L2    B31, 1, B4
  11807DE4  E70E                      SPLOOPD        6
  11807DE6  6FDA              ||      MVC     .S2    B4, ILC
  11807DE8  58808C04          ||      ADD     .L1    4, A3, A9
  11807DEC  2497250B                  LDNDW   .D1    *A9++(0Ch), A23:A22
  11807DF0  E72C                      SPMASK         3
  11807DF2  C6F2              ||      MV      .L1X   B5, A7
  11807DF4  C739              ||      MV      .L2X   A3, B17
  11807DF6  E62C                      SPMASK         2
  11807DF8  DB0FA004          ||      MV      .L2    B8, B9
  11807DFC  0C0B40E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
  11807E00  65761C0B          ||      LDW     .D1    *A7++(0Ch), A22
  11807E04  E6764404          ||      LDW     .D2    *B17++(0Ch), B8
  11807E08  E72C                      SPMASK         3
  11807E0A  465A              ||      MV      .L1X   B4, A18
  11807E0C  5A801408          ||      ADD     .L2    4, B5, B16
  11807E10  672C                      SPMASK         1
  11807E12  C67A              ||      MV      .L1X   B5, A19
  11807E14  A697410A          ||      LDNDW   .D2    *B16++(0Ch), B21:B20
  11807E18  E62E                      SPMASK         0Ah
  11807E1A  CFC1              ||      MV      .S2    B3, B6
  11807E1C  303388EA          .fphead n, h, W, BU, nobr, nosat, 1010100b
  11807E20  DA0F9803          ||      MV      .L2    B6, B7
  11807E24  02DE5804                  MPYSP   .M2X   B6, A22, B8
  11807E28  004E5A0A                  MPYSP   .M1    A18, A22, A20
  11807E2C  F140DF01                  MVD     .M1    A23, A3
  11807E30  021EC902          ||      MPYSP   .M2X   B8, A18, B5
  11807E34  02CED002                  MPYSP   .M2    B6, B20, B5
  11807E38  F2405702                  MVD     .M2    B21, B4
  11807E3C  6437400A                  LDDW    .D1    *A16++(8), A21:A20
  11807E40  1A029509                  ADDSP   .L2    B8, B5, B19
  11807E44  00000000                  NOP
  11807E48  18921603                  ADDSP   .L1X   A20, B5, A6
  11807E4C  00000000                  NOP
  11807E50  009E1A02                  MPYSP   .M1X   A20, B6, A4
  11807E54  18724C02                  ADDSP   .L1X   A3, B19, A4
  11807E58  00000000                  NOP
  11807E5C  1A929802                  ADDSP   .L2X   B4, A6, B5
  11807E60  18AE9202                  ADDSP   .S1    A21, A4, A5
  11807E64  01000700                  SPMASK         L1
  11807E68  59A30004          ||      MVK     .L1    0, A8
  11807E6C  006E9202          ||      MPYSP   .M1    A19, A4, A5
  11807E70  88FF2302                  SET     .S1    A8, 31, 31, A4
  11807E74  E62E                      SPMASK         0Ah
  11807E76  A114              ||      ADD     .L2X   8, A1, B2
  11807E78  A3067C0D          ||      MV      .S2    B31, B26
  11807E7C  000C08E4          .fphead n, h, W, BU, nobr, nosat, 0100000b
  11807E80  02EE940B          ||      MPYSP   .M2    B7, B5, B23
  11807E84  F8AD1002                  XOR     .L1    A5, A4, A4
  11807E88  7457C402                  STNDW   .D1    A5:A4, *A17++(10h)
  11807E8C  87C4                      MV      .L2    B9, B6
  11807E8E  679E                      SPKERNEL        11,0
  11807E90  F657C80B          ||      STNDW   .D2    B23:B22, *B18++(10h)
loc_11807E94:
  ; XREF IN: 0x11807BA0(Code_Near_Jump), 0x11807DB4(Code_Near_Jump)
  11807E94  F642BC0C                  STW     .D2    B25, *B15(8)
  11807E98  F6223C0C                  STW     .D2    B24, *B15(4)
  11807E9C  800008E1          .fphead n, h, W, BU, nobr, nosat, 0001000b
  11807EA0  D6C23C0D                  STH     .D2    B26, *B15(0Ch)
  11807EA4  10C7F00F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11807EA8  28883705                  MVK     .S1    6F10h, A10
  11807EAC  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816F10:unk_11816F10
  11807EB0  D80F2802                  MV      .L1    A10, A4
  11807EB4  62018701                  ADDKPC  .S2    loc_11807EBC, B3, 0  ; XREF OUT: 0x11807EBC:loc_11807EBC
  11807EB8  5A803C02                  ADD     .L2    4, B15, B4
loc_11807EBC:
  ; XREF IN: 0x11807EB4(Code_Near_Jump)
  11807EBC  4402A801                  LDH     .D1    *A10, A3
  11807EC0  2A120003                  MVK     .S2    24h, B6
  11807EC4  7AD02803                  ADD     .L2X   B6, A10, B6
  11807EC8  A706                      MVK     .L2    0, B5
  11807ECA  2706                      MVK     .L2    0, B4
  11807ECC  A611                      CMPLT   .L1    0, A3, A0
  11807ECE  CE81              ||      MV      .S1    A3, A4
  11807ED0  21211AD0            [!A0] BNOP    .S1    loc_11807EF4, 1  ; XREF OUT: 0x11807EF4:loc_11807EF4
  11807ED4  E40298C1          ||[A0]  LDW     .D2    *B6, A3
  11807ED8  A21390C6            [A0]  MVC     .S2    A4, ILC
  11807EDC  400080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11807EE0  D81F94C2            [A0]  MV      .L1X   B5, A5
  11807EE4  6E2C                      NOP            2
  11807EE6  660C                      SPLOOP         1
  11807EE8  D81F1002          ||      MV      .L1X   B4, A4
  11807EEC  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  11807EF0  00400308                  SPKERNEL        1,0
loc_11807EF4:
  ; XREF IN: 0x11807ED0(Code_Near_Jump)
  11807EF4  E4A23C05                  LDW     .D2    *B15(14h), A10
  11807EF8  E6D2BC01                  LDW     .D2    *++B15(18h), B3
  11807EFC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11807F00  6E6C                      NOP            4
  11807F02  EFA1                      BNOP    .S2    B3, 5
