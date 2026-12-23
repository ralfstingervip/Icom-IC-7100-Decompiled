; ============================================================================
; Function: sub_1180D1D0
; Address:  0x1180D1D0 - 0x1180D844 (size=1652 bytes, chunks=1)
; Callees (1):
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
; ============================================================================

sub_1180D1D0:
  1180D1D0  F654BC01                  STW     .D2    B3, *B15--(8)
  1180D1D4  1E420200                  LDBU    .D2    *B14(242h), B0  ; XREF OUT: 0x1182D74A:byte_1182D74A
  1180D1D8  6E9B0002                  LDW     .D2    *B14(26Ch), B4  ; XREF OUT: 0x1182D774:dword_1182D774
  1180D1DC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180D1E0  6E9C0003                  LDW     .D2    *B14(270h), B6  ; XREF OUT: 0x1182D778:dword_1182D778
  1180D1E4  6E2C                      NOP            2
  1180D1E6  2728                      CMPEQ   .L2    1, B0, B1
  1180D1E8  10CB0030          ||[!B0] B       .S1    loc_1180D838  ; XREF OUT: 0x1180D838:loc_1180D838
  1180D1EC  5AA38030            [!B0] MVK     .L2    0, B1
  1180D1F0  2061C241            [B1]  BNOP    .S1    loc_1180D564, 3  ; XREF OUT: 0x1180D564:loc_1180D564
  1180D1F4  00200000                  NOP            2
  1180D1F8  2800B001                  MVK     .S1    6000h, A3
  1180D1FC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180D200  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180D204  64028C01                  LDW     .D1    *A3, A3
  1180D208  6E6C                      NOP            4
  1180D20A  8239                      EXTU    .S1    A3, 25, 31, A0
  1180D20C  20A11CC3            [A0]  BNOP    .S1    loc_1180D838, 5  ; XREF OUT: 0x1180D838:loc_1180D838
  1180D210  6E9E8002                  LDW     .D2    *B14(278h), B5  ; XREF OUT: 0x1182D780:dword_1182D780
  1180D214  2AB04102                  MVK     .S2    0FFFF8360h, B4
  1180D218  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818360:unk_11818360
  1180D21C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180D220  6E2C                      NOP            2
  1180D222  5DA4                      LDW     .D2    *B4[B5], A5
  1180D224  F4AA1002                  STW     .D2    A4, *B4[B5]
  1180D228  7C950002                  STW     .D2    A4, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180D22C  5A201402                  ADD     .L2    1, B5, B4
  1180D230  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  1180D234  7E9E0002                  STW     .D2    B4, *B14(278h)  ; XREF OUT: 0x1182D780:dword_1182D780
  1180D238  28704103                  MVK     .S1    0FFFF82E0h, A6
  1180D23C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180D240  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x118182E0:unk_118182E0
  1180D244  4087                      ADD     .L1    4, A6, A4
  1180D246  47D3                      MV      .L2X   A6, B6
  1180D248  13D2                      MVK     .S2    22, B4
  1180D24A  418E                      ADD     .L2    -4, B4, B4
  1180D24C  670C                      SPLOOPD        1
  1180D24E  6FDA              ||      MVC     .S2    B4, ILC
  1180D250  3C0C                      LDW     .D1    *A4++(4), A3
  1180D252  6E4C                      NOP            3
  1180D254  E62C                      SPMASK         2
  1180D256  47B3              ||      MV      .L2X   A6, B5
  1180D258  C791                      MV      .L2X   A3, B4
  1180D25A  66DC                      SPKERNEL        6,0
  1180D25C  4024C0EF          .fphead n, l, W, BU, nobr, nosat, 1111110b
  1180D260  C51C              ||      STW     .D2    B4, *B5++(4)
  1180D262  6E0C                      NOP
  1180D264  D81F9401                  MV      .L1X   B5, A3
  1180D268  74028C02                  STW     .D1    A5, *A3
  1180D26C  2B00800B                  MVK     .S2    0, B23
  1180D270  A707              ||      MVK     .L2    0, B7
  1180D272  46D3                      MV      .L1X   B6, A6
  1180D274  2A104102                  MVK     .S2    0FFFF8220h, B4
  1180D278  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818220:unk_11818220
  1180D27C  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  1180D280  6E0C                      NOP
  1180D282  469A                      MV      .L1X   B4, A20
  1180D284  93F2                      MVK     .S2    23, B5
  1180D286  D1EE                      ADD     .L2    -1, B5, B5
  1180D288  E70D                      SPLOOPD        4
  1180D28A  EFDA              ||      MVC     .S2    B5, ILC
  1180D28C  4C0D                      LDW     .D1    *A6++(4), A4
  1180D28E  5D1C              ||      LDW     .D2    *B4++(4), B5
  1180D290  009E9401                  MPYSP   .M1X   A4, B5, A3
  1180D294  6E0C                      NOP
  1180D296  672C                      SPMASK         1
  1180D298  C6B3              ||      MV      .L1X   B7, A5
  1180D29A  6E0C                      NOP
  1180D29C  5008F0ED          .fphead p, l, W, BU, nobr, nosat, 1101111b
  1180D2A0  01408308                  SPKERNEL        1,2
  1180D2A4  18629402          ||      ADDSP   .L1    A3, A5, A5
  1180D2A8  6E6C                      NOP            4
  1180D2AA  C7F2                      MV      .L2X   A5, B7
  1180D2AC  7E968003                  STW     .D2    B7, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180D2B0  6E950002                  LDW     .D2    *B14(254h), B4  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180D2B4  3A821C02                  SUBSP   .L2    B4, B7, B4
  1180D2B8  00400000                  NOP            3
  1180D2BC  000090E0          .fphead p, l, W, BU, nobr, nosat, 0000100b
  1180D2C0  7E930002                  STW     .D2    B4, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D2C4  AACCCC04                  MVK     .S2    0FFFF9999h, B9
  1180D2C8  2ACD4C04                  MVK     .S2    0FFFF999Ah, B8
  1180D2CC  EAD49F04                  MVKH    .S2    3FA90000h, B9
  1180D2D0  EACC4C04                  MVKH    .S2    99990000h, B8
  1180D2D4  B2852002                  MPYSPDP .M2    B4, B9:B8, B5:B4
  1180D2D8  00A00000                  NOP            6
  1180D2DC  3A811402                  DPSP    .L2    B5:B4, B4
  1180D2E0  00400000                  NOP            3
  1180D2E4  7E940002                  STW     .D2    B4, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D2E8  066A                      MV      .L1    A20, A3
  1180D2EA  13F2                      MVK     .S2    23, B4
  1180D2EC  41EE                      ADD     .L2    -1, B4, B4
  1180D2EE  E70E                      SPLOOPD        6
  1180D2F0  A2039006          ||      MVC     .S2    B4, ILC
  1180D2F4  64368C02                  LDW     .D1    *A3++(4), A5
  1180D2F8  E636180B                  LDW     .D2    *B6++(4), B22
  1180D2FC  800080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  1180D300  01001300                  SPMASK         S1
  1180D304  29C71D04          ||      MVK     .S1    3B8Eh, A8
  1180D308  6E940009          ||      LDW     .D2    *B14(250h), B18  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D30C  01001300                  SPMASK         S1
  1180D310  A8FAFF04          ||      MVK     .S1    0FFFFFFF5h, A9
  1180D314  01001300                  SPMASK         S1
  1180D318  E8F79F04          ||      MVKH    .S1    3FEF0000h, A9
  1180D31C  01001300                  SPMASK         S1
  1180D320  E8D24104          ||      MVKH    .S1    83A50000h, A8
  1180D324  B0A52008                  MPYSPDP .M1    A5, A9:A8, A17:A16
  1180D328  024E5A08                  MPYSP   .M2    B18, B22, B16
  1180D32C  00600000                  NOP            4
  1180D330  A2004008                  SPDP    .S2    B16, B17:B16
  1180D334  00000000                  NOP
  1180D338  1A134209                  ADDDP   .L2X   B17:B16, A17:A16, B19:B18
  1180D33C  00000100                  NOP            9
  1180D340  3A41CE03                  DPSP    .L2    B19:B18, B7
  1180D344  6E2C                      NOP            2
  1180D346  662E                      SPMASK         8
  1180D348  2AD6FF02          ||      MVK     .S2    0FFFFFFACh, B5
  1180D34C  01002300                  SPMASK         S2
  1180D350  AAFAFF0A          ||      MVK     .S2    0FFFFFFF5h, B21
  1180D354  672E                      SPMASK         9
  1180D356  06C4              ||      MV      .L1    A8, A6
  1180D358  EBF7DF0A          ||      MVKH    .S2    0BFEF0000h, B21
  1180D35C  080C40E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  1180D360  A0101C09          ||      SPDP    .S1X   B7, A19:A18
  1180D364  672C                      SPMASK         1
  1180D366  86E4              ||      MV      .L1    A9, A7
  1180D368  604A1A00                  CMPGTDP .S1    A19:A18, A7:A6, A0
  1180D36C  01002300                  SPMASK         S2
  1180D370  EABF9F02          ||      MVKH    .S2    3F7F0000h, B5
  1180D374  01001300                  SPMASK         S1
  1180D378  29D67F02          ||      MVK     .S1    0FFFFFFACh, A4
  1180D37C  040040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180D380  A3061CD2          ||[!A0] MV      .S2    B7, B4
  1180D384  F20814C2          ||[A0]  MV      .D2    B5, B4
  1180D388  01001300                  SPMASK         S1
  1180D38C  E9BF5F02          ||      MVKH    .S1    0BF7F0000h, A4
  1180D390  A2001004          ||      SPDP    .S2    B4, B9:B8
  1180D394  E62C                      SPMASK         2
  1180D396  0794              ||      MV      .L2X   A8, B4
  1180D398  00000000                  NOP
  1180D39C  000408E4          .fphead n, h, W, BU, nobr, nosat, 0100000b
  1180D3A0  A20A5100                  CMPLTDP .S2    B9:B8, B21:B20, B0
  1180D3A4  00000000                  NOP
  1180D3A8  D91F9032            [!B0] MV      .L1X   B4, A5
  1180D3AC  A0069022          ||[B0]  MV      .S1    A4, A5
  1180D3B0  0140430B                  SPKERNEL        45,0
  1180D3B4  7436D002          ||      STW     .D1    A5, *A20++(4)
  1180D3B8  6E9D8002                  LDW     .D2    *B14(274h), B5  ; XREF OUT: 0x1182D77C:dword_1182D77C
  1180D3BC  2AA04102                  MVK     .S2    0FFFF8340h, B4
  1180D3C0  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818340:unk_11818340
  1180D3C4  6E2C                      NOP            2
  1180D3C6  5DA4                      LDW     .D2    *B4[B5], A5
  1180D3C8  6E930003                  LDW     .D2    *B14(24Ch), B6  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D3CC  6E6C                      NOP            4
  1180D3CE  65B4                      STW     .D2    B6, *B4[B5]
  1180D3D0  7E950003                  STW     .D2    B6, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180D3D4  5A201402                  ADD     .L2    1, B5, B4
  1180D3D8  5AEF1002                  AND     .L2    7, B4, B4
  1180D3DC  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  1180D3E0  7E9D0002                  STW     .D2    B4, *B14(274h)  ; XREF OUT: 0x1182D77C:dword_1182D77C
  1180D3E4  28404103                  MVK     .S1    0FFFF8280h, A6
  1180D3E8  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818280:unk_11818280
  1180D3EC  4087                      ADD     .L1    4, A6, A4
  1180D3EE  47D3                      MV      .L2X   A6, B6
  1180D3F0  13D2                      MVK     .S2    22, B4
  1180D3F2  418E                      ADD     .L2    -4, B4, B4
  1180D3F4  670C                      SPLOOPD        1
  1180D3F6  6FDA              ||      MVC     .S2    B4, ILC
  1180D3F8  3C0C                      LDW     .D1    *A4++(4), A3
  1180D3FA  6E4C                      NOP            3
  1180D3FC  000400EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  1180D400  E62C                      SPMASK         2
  1180D402  47B3              ||      MV      .L2X   A6, B5
  1180D404  C791                      MV      .L2X   A3, B4
  1180D406  66DC                      SPKERNEL        6,0
  1180D408  C51C              ||      STW     .D2    B4, *B5++(4)
  1180D40A  6E0C                      NOP
  1180D40C  D81F9401                  MV      .L1X   B5, A3
  1180D410  74028C02                  STW     .D1    A5, *A3
  1180D414  D81F1803                  MV      .L1X   B6, A6
  1180D418  2AE04002                  MVK     .S2    0FFFF81C0h, B4
  1180D41C  0900E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  1180D420  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118181C0:unk_118181C0
  1180D424  6E0C                      NOP
  1180D426  469A                      MV      .L1X   B4, A20
  1180D428  93F2                      MVK     .S2    23, B5
  1180D42A  D1EE                      ADD     .L2    -1, B5, B5
  1180D42C  E70D                      SPLOOPD        4
  1180D42E  EFDA              ||      MVC     .S2    B5, ILC
  1180D430  4C0D                      LDW     .D1    *A6++(4), A4
  1180D432  5D1C              ||      LDW     .D2    *B4++(4), B5
  1180D434  009E9401                  MPYSP   .M1X   A4, B5, A3
  1180D438  6E0C                      NOP
  1180D43A  672C                      SPMASK         1
  1180D43C  4021D0EB          .fphead p, l, W, BU, nobr, nosat, 1011110b
  1180D440  86BB              ||      MV      .L1X   B23, A5
  1180D442  6E0C                      NOP
  1180D444  01408308                  SPKERNEL        1,2
  1180D448  18629402          ||      ADDSP   .L1    A3, A5, A5
  1180D44C  6E6C                      NOP            4
  1180D44E  C7FA                      MV      .L2X   A5, B23
  1180D450  7E96800B                  STW     .D2    B23, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180D454  6E930002                  LDW     .D2    *B14(24Ch), B4  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D458  3A825C02                  SUBSP   .L2    B4, B23, B4
  1180D45C  000030E1          .fphead p, l, W, BU, nobr, nosat, 0001001b
  1180D460  00400000                  NOP            3
  1180D464  7E930002                  STW     .D2    B4, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D468  6E988002                  LDW     .D2    *B14(260h), B5  ; XREF OUT: 0x1182D768:dword_1182D768
  1180D46C  028E1402                  MPYSP   .M2    B4, B5, B4
  1180D470  00400000                  NOP            3
  1180D474  7E940002                  STW     .D2    B4, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D478  D80FD001                  MV      .L1    A20, A3
  1180D47C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180D480  2A0B800F                  MVK     .S2    16h, B31
  1180D484  01A08302                  SPLOOPD        6
  1180D488  A203FC06          ||      MVC     .S2    B31, ILC
  1180D48C  64368C02                  LDW     .D1    *A3++(4), A5
  1180D490  E636180B                  LDW     .D2    *B6++(4), B22
  1180D494  6E940009                  LDW     .D2    *B14(250h), B18  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D498  662E                      SPMASK         8
  1180D49A  53DA              ||      MVK     .S2    94, B4
  1180D49C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180D4A0  01001300                  SPMASK         S1
  1180D4A4  A8C72904          ||      MVK     .S1    538Fh, A8
  1180D4A8  01001700                  SPMASK         L1,S1
  1180D4AC  693A1204          ||      MVKH    .S1    24740000h, A8
  1180D4B0  F8F09004          ||      SUB     .L1X   A7, B4, A9
  1180D4B4  B0A52008                  MPYSPDP .M1    A5, A9:A8, A17:A16
  1180D4B8  024E5A08                  MPYSP   .M2    B18, B22, B16
  1180D4BC  00600000                  NOP            4
  1180D4C0  A2004008                  SPDP    .S2    B16, B17:B16
  1180D4C4  00000000                  NOP
  1180D4C8  1A134209                  ADDDP   .L2X   B17:B16, A17:A16, B19:B18
  1180D4CC  6EAC                      NOP            6
  1180D4CE  662E                      SPMASK         8
  1180D4D0  AA5CFE03          ||      MVK     .S2    0FFFFFCB9h, B7
  1180D4D4  01002300                  SPMASK         S2
  1180D4D8  EABFDF03          ||      MVKH    .S2    0BF7F0000h, B7
  1180D4DC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180D4E0  6E0C                      NOP
  1180D4E2  672C                      SPMASK         1
  1180D4E4  3B41CE03          ||      DPSP    .L2    B19:B18, B7
  1180D4E8  C693              ||      MV      .L1X   B7, A4
  1180D4EA  6E4C                      NOP            3
  1180D4EC  672C                      SPMASK         1
  1180D4EE  70FA              ||      SUB     .L1X   A7, B4, A7
  1180D4F0  01002300                  SPMASK         S2
  1180D4F4  AB5CFE02          ||      MVK     .S2    0FFFFFCB9h, B5
  1180D4F8  A0101C09          ||      SPDP    .S1X   B7, A19:A18
  1180D4FC  4200A0E1          .fphead n, l, W, BU, nobr, nosat, 0001101b
  1180D500  67AC                      SPMASK         21h ; '!'
  1180D502  06C4              ||      MV      .L1    A8, A6
  1180D504  C288D40A          ||      SUB     .D2    B21, B4, B21
  1180D508  604A1A00                  CMPGTDP .S1    A19:A18, A7:A6, A0
  1180D50C  01002300                  SPMASK         S2
  1180D510  EABF9F02          ||      MVKH    .S2    3F7F0000h, B5
  1180D514  A3061CD2            [!A0] MV      .S2    B7, B4
  1180D518  F20814C2          ||[A0]  MV      .D2    B5, B4
  1180D51C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180D520  A2001004                  SPDP    .S2    B4, B9:B8
  1180D524  E62C                      SPMASK         2
  1180D526  0794              ||      MV      .L2X   A8, B4
  1180D528  00000000                  NOP
  1180D52C  A20A5100                  CMPLTDP .S2    B9:B8, B21:B20, B0
  1180D530  00000000                  NOP
  1180D534  D91F9032            [!B0] MV      .L1X   B4, A5
  1180D538  A0069022          ||[B0]  MV      .S1    A4, A5
  1180D53C  040048E0          .fphead n, h, W, BU, nobr, nosat, 0000010b
  1180D540  0140430B                  SPKERNEL        45,0
  1180D544  7436D002          ||      STW     .D1    A5, *A20++(4)
  1180D548  6E930002                  LDW     .D2    *B14(24Ch), B4  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D54C  6E978002                  LDW     .D2    *B14(25Ch), B5  ; XREF OUT: 0x1182D764:dword_1182D764
  1180D550  6C968001                  LDW     .D2    *B14(258h), A3  ; XREF OUT: 0x1182D760:dword_1182D760
  1180D554  00400000                  NOP            3
  1180D558  2181BE00                  BNOP    .S1    loc_1180D838, 4  ; XREF OUT: 0x1180D838:loc_1180D838
  1180D55C  02AE1002          ||      MPYSP   .M2    B5, B4, B4
  1180D560  18721002                  ADDSP   .L1X   A3, B4, A4
loc_1180D564:
  ; XREF IN: 0x1180D1F0(Code_Near_Jump)
  1180D564  28A0C001                  MVK     .S1    0FFFF8140h, A3
  1180D568  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818140:unk_11818140
  1180D56C  6E0C                      NOP
  1180D56E  C7B1                      MV      .L2X   A3, B5
  1180D570  FDD4                      LDW     .D2    *B5[B6], B7
  1180D572  C5C4                      STW     .D2    A4, *B5[B6]
  1180D574  7C950002                  STW     .D2    A4, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180D578  10801000                  B       .S1    sub_11815960  ; XREF OUT: 0x11815960:sub_11815960
  1180D57C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  1180D580  62618201                  ADDKPC  .S2    loc_1180D588, B3, 3  ; XREF OUT: 0x1180D588:loc_1180D588
  1180D584  58301802                  ADD     .L1X   1, B6, A4
loc_1180D588:
  ; XREF IN: 0x1180D580(Code_Near_Jump)
  1180D588  7C9C0002                  STW     .D2    A4, *B14(270h)  ; XREF OUT: 0x1182D778:dword_1182D778
  1180D58C  2A604002                  MVK     .S2    0FFFF80C0h, B4
  1180D590  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118180C0:unk_118180C0
  1180D594  47C2                      MV      .L2    B4, B6
  1180D596  4096                      ADD     .L1X   4, B4, A4
  1180D598  13FA                      MVK     .S2    31, B4
  1180D59A  418E                      ADD     .L2    -4, B4, B4
  1180D59C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180D5A0  670C                      SPLOOPD        1
  1180D5A2  6FDA              ||      MVC     .S2    B4, ILC
  1180D5A4  3C0C                      LDW     .D1    *A4++(4), A3
  1180D5A6  6E6C                      NOP            4
  1180D5A8  662E                      SPMASK         8
  1180D5AA  4FA3              ||      MV      .S2    B6, B5
  1180D5AC  C791              ||      MV      .L2X   A3, B4
  1180D5AE  66DC                      SPKERNEL        6,0
  1180D5B0  C51C              ||      STW     .D2    B4, *B5++(4)
  1180D5B2  F510                      STW     .D2    B7, *B5
  1180D5B4  47CB                      MV      .L2    B6, B22
  1180D5B6  4617              ||      MV      .L1X   B6, A8
  1180D5B8  2A204004                  MVK     .S2    0FFFF8040h, B8
  1180D5BC  B104E0E7          .fphead n, l, W, BU, nobr, nosat, 0111111b
  1180D5C0  EAC00804                  MVKH    .S2    11810000h, B8  ; XREF OUT: 0x11818040:unk_11818040
  1180D5C4  00000000                  NOP
  1180D5C8  D81F200C                  MV      .L1X   B8, A24
  1180D5CC  5AA31C02                  MVK     .L2    7, B4
  1180D5D0  01A08301                  SPLOOPD        4
  1180D5D4  A3039006          ||      MVC     .S2    B4, ILC
  1180D5D8  01000000          ||      NOP
  1180D5DC  00000000          ||      NOP
  1180D5E0  01000F00                  SPMASK         L1,L2
  1180D5E4  5900A101          ||      ADD     .L1    8, A8, A3
  1180D5E8  5B00A104          ||      ADD     .L2    8, B8, B9
  1180D5EC  65572002          ||      LDDW    .D1    *A8++(10h), A5:A4
  1180D5F0  E6572002          ||      LDDW    .D2    *B8++(10h), B5:B4
  1180D5F4  65570C02                  LDDW    .D1    *A3++(10h), A5:A4
  1180D5F8  E6572402          ||      LDDW    .D2    *B9++(10h), B5:B4
  1180D5FC  00400000                  NOP            3
  1180D600  039E1008                  MPYSP   .M2X   B4, A4, B16
  1180D604  00BE9404          ||      MPYSP   .M1X   A5, B5, A9
  1180D608  E72C                      SPMASK         3
  1180D60A  2707              ||      MVK     .L2    0, B6
  1180D60C  01BE1403          ||      MPYSP   .M1X   A5, B5, A6
  1180D610  039E1003          ||      MPYSP   .M2X   B4, A4, B6
  1180D614  2607              ||      MVK     .L1    0, A6
  1180D616  E72C                      SPMASK         3
  1180D618  A707              ||      MVK     .L2    0, B7
  1180D61A  A607              ||      MVK     .L1    0, A7
  1180D61C  301880EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  1180D620  00000000                  NOP
  1180D624  1B021A03                  ADDSP   .L2    B16, B6, B6
  1180D628  18221903          ||      ADDSP   .L1    A9, A6, A6
  1180D62C  0140C308                  SPKERNEL        49,0
  1180D630  1BC29C03          ||      ADDSP   .L2    B6, B7, B7
  1180D634  18C29C03          ||      ADDSP   .L1    A6, A7, A7
  1180D638  6E6C                      NOP            4
  1180D63A  C6B3                      MV      .L1X   B7, A5
  1180D63C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180D640  D81F9801                  MV      .L1X   B6, A3
  1180D644  18629801                  ADDSP   .L1    A3, A6, A3
  1180D648  00400000                  NOP            3
  1180D64C  18E20C02                  ADDSP   .L1    A7, A3, A4
  1180D650  00400000                  NOP            3
  1180D654  18A29001                  ADDSP   .L1    A5, A4, A3
  1180D658  00400000                  NOP            3
  1180D65C  7C968001                  STW     .D2    A3, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180D660  6E950002                  LDW     .D2    *B14(254h), B4  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180D664  3A928C02                  SUBSP   .L2X   B4, A3, B5
  1180D668  00400000                  NOP            3
  1180D66C  7E938002                  STW     .D2    B5, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D670  6E980002                  LDW     .D2    *B14(260h), B4  ; XREF OUT: 0x1182D768:dword_1182D768
  1180D674  02AE1003                  MPYSP   .M2    B5, B4, B6
  1180D678  00400000                  NOP            3
  1180D67C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180D680  7E940003                  STW     .D2    B6, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D684  DA0FD802                  MV      .L2    B22, B5
  1180D688  5800E301                  SUB     .L1    A24, 8, A3
  1180D68C  5AA32002                  MVK     .L2    8, B4
  1180D690  01A00302                  SPLOOPD        5
  1180D694  59A38004          ||      MVK     .L1    0, A9
  1180D698  A3039006          ||      MVC     .S2    B4, ILC
  1180D69C  00000000          ||      NOP
  1180D6A0  672C                      SPMASK         1
  1180D6A2  D005              ||      ADD     .L1    8, A3, A5
  1180D6A4  88FF2709          ||      SET     .S1    A9, 31, 31, A18
  1180D6A8  6537140A                  LDDW    .D1    *A5++(8), A21:A20
  1180D6AC  E637140A          ||      LDDW    .D2    *B5++(8), B21:B20
  1180D6B0  E72C                      SPMASK         3
  1180D6B2  F115              ||      ADD     .L2X   8, A3, B7
  1180D6B4  59800D04          ||      ADD     .L1    0Ch, A3, A8
  1180D6B8  F140CB01          ||      MVD     .M1    A18, A3
  1180D6BC  030320E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  1180D6C0  6E9A8008          ||      LDW     .D2    *B14(268h), B17  ; XREF OUT: 0x1182D770:dword_1182D770
  1180D6C4  6E940003                  LDW     .D2    *B14(250h), B6  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D6C8  00200000                  NOP            2
  1180D6CC  F1400F0B                  MVD     .M1    A3, A22
  1180D6D0  02CE5004          ||      MPYSP   .M2    B6, B20, B8
  1180D6D4  023E5202                  MPYSP   .M2X   B17, A20, B4
  1180D6D8  F240470A                  MVD     .M2    B17, B20
  1180D6DC  D81F4402                  MV      .L1X   B17, A4
  1180D6E0  018E5409                  MPYSP   .M1    A4, A21, A18
  1180D6E4  02CE5408          ||      MPYSP   .M2    B6, B21, B16
  1180D6E8  1A021109                  ADDSP   .L2    B8, B4, B18
  1180D6EC  00000000                  NOP
  1180D6F0  B08BD803                  XOR     .D1    A4, A22, A7
  1180D6F4  F140930B                  MVD     .M1    A4, A23
  1180D6F8  F240D309          ||      MVD     .M2    B20, B19
  1180D6FC  18524203                  ADDSP   .L1X   A18, B16, A6
  1180D700  6E0C                      NOP
  1180D702  4639                      MV      .L1X   B2, A17
  1180D704  88FFA709          ||      SET     .S1    A9, 31, 31, A19
  1180D708  F1401F08                  MVD     .M1    A7, A16
  1180D70C  4725              ||      MV      .L2    B2, B9
  1180D70E  6E0C                      NOP
  1180D710  A27E1A00                  CMPLTSP .S2X   B19, A6, B0
  1180D714  E3724E04                  XOR     .S2X   B19, A19, B8
  1180D718  D90F9831          ||[!B0] MV      .L1    A6, A3
  1180D71C  020028E1          .fphead n, h, W, BU, nobr, nosat, 0001001b
  1180D720  602E5E00          ||      CMPGTSP .S1    A17, A23, A0
  1180D724  F108DC21            [B0]  MV      .D1    A23, A3
  1180D728  DB0F24D2          ||[!A0] MV      .L2    B9, B4
  1180D72C  A2064CC2          ||[A0]  MV      .S2    B19, B4
  1180D730  A38E2000                  CMPLTSP .S2    B4, B8, B0
  1180D734  A06E4000          ||      CMPLTSP .S1    A3, A16, A0
  1180D738  A3062022            [B0]  MV      .S2    B8, B4
  1180D73C  A006C0C1          ||[A0]  MV      .S1    A16, A3
  1180D740  01404302                  SPKERNEL        36,0
  1180D744  F7561C02          ||      STW     .D2    B4, *B7++(8)
  1180D748  7456A001          ||      STW     .D1    A3, *A8++(8)
  1180D74C  C01EE101                  ADDAD   .D1    A24, 8, A3
  1180D750  C23ED902                  ADDAD   .D2    B22, 9, B5
  1180D754  5BA31802                  MVK     .L2    6, B4
  1180D758  01000000          ||      NOP
  1180D75C  00000000          ||      NOP
  1180D760  670E                      SPLOOPD        5
  1180D762  6FDA              ||      MVC     .S2    B4, ILC
  1180D764  58A38004          ||      MVK     .L1    0, A9
  1180D768  672C                      SPMASK         1
  1180D76A  D005              ||      ADD     .L1    8, A3, A5
  1180D76C  88FF2709          ||      SET     .S1    A9, 31, 31, A18
  1180D770  6537140A                  LDDW    .D1    *A5++(8), A21:A20
  1180D774  E637140A          ||      LDDW    .D2    *B5++(8), B21:B20
  1180D778  E72C                      SPMASK         3
  1180D77A  F115              ||      ADD     .L2X   8, A3, B7
  1180D77C  3330A0E8          .fphead n, l, W, BU, nobr, nosat, 1000101b
  1180D780  59800D04          ||      ADD     .L1    0Ch, A3, A8
  1180D784  F140CB01          ||      MVD     .M1    A18, A3
  1180D788  6E9A8008          ||      LDW     .D2    *B14(268h), B17  ; XREF OUT: 0x1182D770:dword_1182D770
  1180D78C  6E940003                  LDW     .D2    *B14(250h), B6  ; XREF OUT: 0x1182D758:dword_1182D758
  1180D790  00200000                  NOP            2
  1180D794  F1400F0B                  MVD     .M1    A3, A22
  1180D798  02CE5004          ||      MPYSP   .M2    B6, B20, B8
  1180D79C  023E5202                  MPYSP   .M2X   B17, A20, B4
  1180D7A0  F240470A                  MVD     .M2    B17, B20
  1180D7A4  D81F4402                  MV      .L1X   B17, A4
  1180D7A8  018E5409                  MPYSP   .M1    A4, A21, A18
  1180D7AC  02CE5408          ||      MPYSP   .M2    B6, B21, B16
  1180D7B0  1A021109                  ADDSP   .L2    B8, B4, B18
  1180D7B4  00000000                  NOP
  1180D7B8  B08BD803                  XOR     .D1    A4, A22, A7
  1180D7BC  F140930B                  MVD     .M1    A4, A23
  1180D7C0  F240D309          ||      MVD     .M2    B20, B19
  1180D7C4  18524203                  ADDSP   .L1X   A18, B16, A6
  1180D7C8  6E0C                      NOP
  1180D7CA  4639                      MV      .L1X   B2, A17
  1180D7CC  88FFA709          ||      SET     .S1    A9, 31, 31, A19
  1180D7D0  F1401F08                  MVD     .M1    A7, A16
  1180D7D4  4725              ||      MV      .L2    B2, B9
  1180D7D6  6E0C                      NOP
  1180D7D8  A27E1A00                  CMPLTSP .S2X   B19, A6, B0
  1180D7DC  200088E4          .fphead n, h, W, BU, nobr, nosat, 0100100b
  1180D7E0  E3724E04                  XOR     .S2X   B19, A19, B8
  1180D7E4  D90F9831          ||[!B0] MV      .L1    A6, A3
  1180D7E8  602E5E00          ||      CMPGTSP .S1    A17, A23, A0
  1180D7EC  F108DC21            [B0]  MV      .D1    A23, A3
  1180D7F0  DB0F24D2          ||[!A0] MV      .L2    B9, B4
  1180D7F4  A2064CC2          ||[A0]  MV      .S2    B19, B4
  1180D7F8  A38E2000                  CMPLTSP .S2    B4, B8, B0
  1180D7FC  A06E4000          ||      CMPLTSP .S1    A3, A16, A0
  1180D800  A3062022            [B0]  MV      .S2    B8, B4
  1180D804  A006C0C1          ||[A0]  MV      .S1    A16, A3
  1180D808  E65C                      SPKERNEL        36,0
  1180D80A  C53D              ||      STW     .D2    B4, *B7++(8)
  1180D80C  7456A001          ||      STW     .D1    A3, *A8++(8)
  1180D810  6E978002                  LDW     .D2    *B14(25Ch), B5  ; XREF OUT: 0x1182D764:dword_1182D764
  1180D814  6E910000                  LDW     .D2    *B14(244h), B0  ; XREF OUT: 0x1182D74C:dword_1182D74C
  1180D818  6E930002                  LDW     .D2    *B14(24Ch), B4  ; XREF OUT: 0x1182D754:dword_1182D754
  1180D81C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180D820  6E960003                  LDW     .D2    *B14(258h), B6  ; XREF OUT: 0x1182D760:dword_1182D760
  1180D824  00400000                  NOP            3
  1180D828  02AE1022            [B0]  MPYSP   .M2    B5, B4, B4
  1180D82C  00400000                  NOP            3
  1180D830  1A821822            [B0]  ADDSP   .L2    B4, B6, B4
  1180D834  6E6C                      NOP            4
  1180D836  4692                      MV      .L1X   B4, A4
loc_1180D838:
  ; XREF IN: 0x1180D1E8(Code_Near_Jump), 0x1180D20C(Code_Near_Jump), 0x1180D558(Code_Near_Jump)
  1180D838  F771                      LDW     .D2    *++B15(8), B3
  1180D83A  6E6C                      NOP            4
  1180D83C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180D840  62A38C00                  BNOP    .S2    B3, 5
