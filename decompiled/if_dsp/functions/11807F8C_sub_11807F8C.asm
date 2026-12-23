; ============================================================================
; Function: sub_11807F8C
; Address:  0x11807F8C - 0x118092F8 (size=4972 bytes, chunks=1)
; Callers (1):
;   <- 0x1180935C (sub_118092F8) [Code_Near_Call]
; Callees (1):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11807F8C:
  ; XREF IN: 0x1180935C(Code_Near_Call)
  11807F8C  7735                      STW     .D2    B10, *B15--(8)
  11807F8E  F731                      STW     .D2    B3, *B15--(8)
  11807F90  F4D43E05                  STW     .D2    A10, *B15--(58h)
  11807F94  2804B001                  MVK     .S1    6008h, A3
  11807F98  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816008:unk_11816008
  11807F9C  0000C0E1          .fphead n, l, W, BU, nobr, nosat, 0001110b
  11807FA0  64028C01                  LDW     .D1    *A3, A3
  11807FA4  3396                      MVK     .S2    180, B4
  11807FA6  6E4C                      NOP            3
  11807FA8  08D70D02                  EXTU    .S1    A3, 14, 23, A4
  11807FAC  00000000                  NOP
  11807FB0  FA921002                  SUB     .L2X   A4, B4, B4
  11807FB4  08F70E02                  EXTU    .S1    A3, 23, 23, A4
  11807FB8  2ABA7F03                  MVK     .S2    0FFFFFF74h, B6
  11807FBC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11807FC0  FA929002                  SUB     .L2X   A4, B4, B5
  11807FC4  29AF                      CMPGT   .L2    B5, B6, B0
  11807FC6  E6CA                [!B0] MVK     .L1    0, A5
  11807FC8  E7CA              ||[!B0] MVK     .L2    0, B5
  11807FCA  EFCB              ||[!B0] MVK     .S2    0, B7
  11807FCC  88FD9632            [!B0] SET     .S1    A5, 23, 29, A5
  11807FD0  7E7A8032            [!B0] STW     .D2    B5, *B14(1E8h)  ; XREF OUT: 0x1182D6F0:dword_1182D6F0
  11807FD4  DA1F9439            [!B0] MV      .L2X   A5, B19
  11807FD8  5AA38023            [B0]  MVK     .L2    0, B7
  11807FDC  1800C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11807FE0  8AFD9E23            [B0]  SET     .S2    B7, 23, 29, B7
  11807FE4  DA0F9C29            [B0]  MV      .L2    B7, B19
  11807FE8  7E7A8029            [B0]  STW     .D2    B19, *B14(1E8h)  ; XREF OUT: 0x1182D6F0:dword_1182D6F0
  11807FEC  081F0D00                  EXTU    .S1    A3, 8, 31, A0
  11807FF0  20A1E0C2            [A0]  BNOP    .S1    loc_11808B60, 5  ; XREF OUT: 0x11808B60:loc_11808B60
  11807FF4  F8929002                  SUB     .L1X   B4, A4, A5
  11807FF8  D8881700                  CMPGT   .L1    -4, A5, A0
  11807FFC  20A17DC1            [A0]  BNOP    .S1    loc_118085D4, 5  ; XREF OUT: 0x118085D4:loc_118085D4
  11808000  5A099002                  INTSP   .L2    B4, B5
  11808004  5AA30002                  MVK     .L2    0, B4
  11808008  6AC01D02                  MVKH    .S2    3B800000h, B4
  1180800C  00000000                  NOP
  11808010  028E140A                  MPYSP   .M2    B4, B5, B20
  11808014  00400000                  NOP            3
  11808018  7E7D000A                  STW     .D2    B20, *B14(1F4h)  ; XREF OUT: 0x1182D6FC:dword_1182D6FC
  1180801C  58091002                  INTSP   .L1    A4, A4
  11808020  00400000                  NOP            3
  11808024  009E100B                  MPYSP   .M1X   A4, B4, A22
  11808028  00400000                  NOP            3
  1180802C  7C7E000B                  STW     .D2    A22, *B14(1F8h)  ; XREF OUT: 0x1182D700:dword_1182D700
  11808030  028E5204                  MPYSP   .M2    B20, B20, B8
  11808034  00400000                  NOP            3
  11808038  028EA202                  MPYSP   .M2    B20, B8, B5
  1180803C  020E2102                  MPYSP   .M2    B8, B8, B4
  11808040  00CEDA0B                  MPYSP   .M1    A22, A22, A23
  11808044  00400000                  NOP            3
  11808048  00CEDE02                  MPYSP   .M1    A22, A23, A5
  1180804C  00EE5E02                  MPYSP   .M1    A23, A23, A4
  11808050  B8925A03                  SUBSP   .L1X   B20, A22, A6
  11808054  00400000                  NOP            3
  11808058  200F1803                  ABSSP   .S1    A6, A6
  1180805C  7C800003                  STW     .D2    A6, *B14(200h)  ; XREF OUT: 0x1182D708:dword_1182D708
  11808060  2607                      MVK     .L1    0, A6
  11808062  8229              ||      EXTU    .S1    A3, 9, 31, A0
  11808064  68C05F03                  MVKH    .S1    0BF800000h, A6
  11808068  D81F4CD3            [!A0] MV      .L1X   B19, A6
  1180806C  290D0C09                  MVK     .S1    181Ah, A18
  11808070  2A59C908          ||      MVK     .S2    0FFFF92B2h, B17
  11808074  29CFA009                  MVK     .S1    419Eh, A19
  11808078  AA341808          ||      MVK     .S2    3069h, B16
  1180807C  010020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11808080  E9437309                  MVKH    .S1    0E6870000h, A18
  11808084  EAC49F08          ||      MVKH    .S2    3F890000h, B17
  11808088  E9D19F09                  MVKH    .S1    3FA30000h, A19
  1180808C  6AA42208          ||      MVKH    .S2    45480000h, B16
  11808090  ABE8410B                  MVK     .S2    0FFFF83D1h, B22
  11808094  284CBB04          ||      MVK     .S1    7698h, A9
  11808098  B3B5480C                  MPYSPDP .M2X   B5, A19:A18, B25:B24
  1180809C  2B0BE30B          ||      MVK     .S2    0FFFFC616h, B23
  118080A0  A8CF7A04          ||      MVK     .S1    0FFFFF59Fh, A8
  118080A4  6B87400B                  MVKH    .S2    810E0000h, B22
  118080A8  E8D19F04          ||      MVKH    .S1    3FA30000h, A9
  118080AC  EBC89F0B                  MVKH    .S2    3F910000h, B23
  118080B0  E87C2F04          ||      MVKH    .S1    5EF90000h, A8
  118080B4  A968BC08                  MVK     .S1    78D1h, A17
  118080B8  B1852004          ||      MPYSPDP .M1    A4, A9:A8, A9:A8
  118080BC  AA3FD002          ||      MVK     .S2    0FFFFA07Fh, B5
  118080C0  B3854008                  MPYSPDP .M2    B4, B17:B16, B17:B16
  118080C4  29D30708          ||      MVK     .S1    0FA6h, A16
  118080C8  EAC79F02          ||      MVKH    .S2    3F8F0000h, B5
  118080CC  AA3F5502                  MVK     .S2    0FFFFAA7Fh, B4
  118080D0  E8D39F08                  MVKH    .S1    3FA70000h, A17
  118080D4  B0B55802                  MPYSPDP .M1X   A5, B23:B22, A5:A4
  118080D8  68534808                  MVKH    .S1    90A60000h, A16
  118080DC  6AA02902                  MVKH    .S2    53400000h, B4
  118080E0  B215410B                  MPYSPDP .M2X   B8, A17:A16, B23:B22
  118080E4  3A036208                  SUBDP   .L2    B17:B16, B25:B24, B17:B16
  118080E8  AA3E0D0C                  MVK     .S2    1A7Dh, B24
  118080EC  AA5BF80C                  MVK     .S2    0FFFFF0B7h, B25
  118080F0  EB9B5C0C                  MVKH    .S2    0B9370000h, B24
  118080F4  38031108          ||      SUBDP   .L1    A9:A8, A5:A4, A17:A16
  118080F8  B0F51202                  MPYSPDP .M1X   A23, B5:B4, A5:A4
  118080FC  6ACE9F0C                  MVKH    .S2    3F9C0000h, B25
  11808100  B2856202                  MPYSPDP .M2    B20, B25:B24, B5:B4
  11808104  1AC34208                  ADDDP   .L2    B23:B22, B17:B16, B17:B16
  11808108  281DEC04                  MVK     .S1    0FFFFD83Ah, A9
  1180810C  281B5804                  MVK     .S1    0FFFFB036h, A8
  11808110  E8B39F04                  MVKH    .S1    3F670000h, A9
  11808114  E8D05104                  MVKH    .S1    0A3A10000h, A8
  11808118  19834004                  ADDDP   .L1    A5:A4, A17:A16, A9:A8
  1180811C  B0C52202          ||      MPYSPDP .M1    A22, A9:A8, A5:A4
  11808120  A8E2E708                  MVK     .S1    0FFFFCFC5h, A17
  11808124  3A031202                  SUBDP   .L2    B17:B16, B5:B4, B5:B4
  11808128  28366608                  MVK     .S1    0FFFFCC6Ch, A16
  1180812C  E8BF9F08                  MVKH    .S1    3F7F0000h, A17
  11808130  E8410A08                  MVKH    .S1    14830000h, A16
  11808134  280E380C                  MVK     .S1    701Ch, A24
  11808138  18832002                  ADDDP   .L1    A5:A4, A9:A8, A5:A4
  1180813C  E8C0080C                  MVKH    .S1    11810000h, A24  ; XREF OUT: 0x1181701C:unk_1181701C
  11808140  00000000                  NOP
  11808144  18131204                  ADDDP   .L1X   A17:A16, B5:B4, A9:A8
  11808148  AA9D9202                  MVK     .S2    253Bh, B5
  1180814C  2AE46902                  MVK     .S2    0FFFFD3C8h, B4
  11808150  6AA89F02                  MVKH    .S2    3F500000h, B5
  11808154  6AFC1F02                  MVKH    .S2    3FF80000h, B4
  11808158  1A931002                  ADDDP   .L2X   B5:B4, A5:A4, B5:B4
  1180815C  00000000                  NOP
  11808160  3801A501                  DPSP    .L1    A9:A8, A3
  11808164  00600000                  NOP            4
  11808168  3B819402                  DPSP    .L2    B5:B4, B5
  1180816C  02FE0C02          ||      MPYSP   .M2X   B7, A3, B4
  11808170  00400000                  NOP            3
  11808174  02AE9000                  MPYSP   .M2    B5, B4, B1
  11808178  00400000                  NOP            3
  1180817C  7602E000                  STW     .D1    B1, *A24
  11808180  5980E301                  SUB     .L1    A24, 4, A3
  11808184  2B700D03          ||      MVK     .S2    1AE0h, B6
  11808188  28C88C0A          ||      MVK     .S1    1990h, A21
  1180818C  67020C0F                  LDW     .D1    *A3, B30
  11808190  6BC10803          ||      MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11821AE0:flt_11821AE0
  11808194  68C1880A          ||      MVKH    .S1    11820000h, A21  ; XREF OUT: 0x11821990:flt_11821990
  11808198  D29A                      MVK     .S1    92, A5
  1180819A  47CB              ||      MV      .L2    B6, B22
  1180819C  003000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118081A0  2B1C8D03          ||      MVK     .S2    1A38h, B7
  118081A4  D80FD40C          ||      MV      .L1    A21, A25
  118081A8  6BC18803                  MVKH    .S2    11820000h, B7  ; XREF OUT: 0x11821A38:flt_11821A38
  118081AC  F213              ||      MVK     .S1    112, A7
  118081AE  7312                      MVK     .S2    112, B4
  118081B0  292E800F          ||      MVK     .S1    5Ch, A31
  118081B4  C7EB              ||      MV      .L2    B7, B23
  118081B6  C7FE                      MV      .L2X   A5, B31
  118081B8  FBC09B08                  SUB     .L2    B30, B6, B17
  118081BC  800000E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  118081C0  F9B07A02          ||      SUB     .L1X   A21, B30, A4
  118081C4  E3C5F80E          ||      SUB     .S2    B6, B30, B29
  118081C8  C2E8F804          ||      SUB     .D2    B30, B7, B9
  118081CC  F9D2D701                  SUB     .L1X   B30, A21, A3
  118081D0  FAE0780E          ||      SUB     .L2    B7, B30, B28
  118081D4  FB981008                  CMPGT   .L2X   B4, A4, B16
  118081D8  F8B8C402          ||      CMPGT   .L1X   A5, B17, A5
  118081DC  FBF88F02                  CMPGT   .L2X   B31, A3, B5
  118081E0  F8F8A701          ||      CMPGT   .L1X   A31, B9, A3
  118081E4  FBBA9F08                  CMPLT   .L2X   B29, A7, B17
  118081E8  E3079602          ||      AND     .S2    B16, B5, B5
  118081EC  570B              ||      MV      .D2    B6, B16
  118081EE  EFFA                      XOR     .S2    B5, 1, B5
  118081F0  FA9A1F02          ||      CMPLT   .L2X   B28, A7, B4
  118081F4  79BF4402                  AND     .L1X   A5, B17, A4
  118081F8  DA0FF808          ||      MV      .L2    B30, B17
  118081FC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11808200  41E08001                  MVK     .D1    7, A3
  11808204  E1779002          ||      AND     .S1X   A3, B4, A5
  11808208  66FA              ||      XOR     .L1    A4, 1, A4
  1180820A  C7A3                      MV      .L2    B7, B5
  1180820C  A1221402          ||      XOR     .S1    1, A5, A4
  11808210  789F9402          ||      AND     .L1X   A4, B5, A5
  11808214  8886                      AND     .L1    A4, A5, A0
  11808216  8E8A              ||      MV      .S1    A21, A4
  11808218  C791              ||      MV      .L2X   A3, B4
  1180821A  2ADC                [A0]  BNOP    .S1    loc_118082E0, 5  ; XREF OUT: 0x118082E0:loc_118082E0
  1180821C  20AC80EC          .fphead n, l, W, BU, br, nosat, 1100100b
  11808220  58E08FC1          ||[A0]  SUB     .L1    A3, 1, A3
  11808224  00FE                      ADD     .L1X   -1, B4, A0
  11808226  07EA              ||      MV      .L2    B20, B7
  11808228  01400010          ||      DINT
  1180822C  5737              ||      MV      .D2X   A6, B9
  1180822E  475A                      MV      .L2X   A4, B18
  11808230  C672              ||      MV      .L1X   B5, A3
  11808232  8FC9              ||      MV      .S2    B19, B6
loc_11808234:
  ; XREF IN: 0x118082BC(Code_Near_Jump)
  11808234  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  11808238  E6764802                  LDW     .D2    *B18++(0Ch), B4
  1180823C  8C0140E3          .fphead n, l, W, BU, nobr, nosat, 0011010b
  11808240  00000000                  NOP
  11808244  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  11808248  64760C02                  LDW     .D1    *A3++(0Ch), A4
  1180824C  02EE1002                  MPYSP   .M2    B7, B4, B4
  11808250  020E9109                  MPYSP   .M2    B8, B4, B19
  11808254  00000000                  NOP
  11808258  009E1C03                  MPYSP   .M1X   A4, B7, A6
  1180825C  009E2002                  MPYSP   .M1X   A4, B8, A4
  11808260  1A824C02                  ADDSP   .L2    B4, B19, B4
  11808264  00200000                  NOP            2
  11808268  18C21003                  ADDSP   .L1    A6, A4, A6
  1180826C  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808270  2606                      MVK     .L1    0, A4
  11808272  22FA                      SET     .S1    A4, 31, 31, A4
  11808274  18A21802                  ADDSP   .L1    A5, A6, A4
  11808278  FA9D1002                  XOR     .L2X   B4, A4, B4
  1180827C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11808280  022E9102                  MPYSP   .M2    B9, B4, B5
  11808284  2706                      MVK     .L2    0, B4
  11808286  23FA                      SET     .S2    B4, 31, 31, B4
  11808288  FA9D1002                  XOR     .L2X   B4, A4, B4
  1180828C  F657C402                  STNDW   .D2    B5:B4, *B17++(10h)
  11808290  A6834002                  LDNDW   .D2    *B16(4), B5:B4
  11808294  E6764002                  LDW     .D2    *B16++(0Ch), B4
  11808298  00400000                  NOP            3
  1180829C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118082A0  02EE9009                  MPYSP   .M2    B7, B4, B19
  118082A4  020E1102                  MPYSP   .M2    B8, B4, B4
  118082A8  00400000                  NOP            3
  118082AC  1A621202                  ADDSP   .L2    B19, B4, B4
  118082B0  00400000                  NOP            3
  118082B4  1AA21002                  ADDSP   .L2    B5, B4, B4
  118082B8  00200000                  NOP            2
  118082BC  20B07CC0            [A0]  BDEC    .S1    loc_11808234, A0  ; XREF OUT: 0x11808234:loc_11808234
  118082C0  022E9102                  MPYSP   .M2    B9, B4, B5
  118082C4  00200000                  NOP            2
  118082C8  DA0F1802                  MV      .L2    B6, B4
  118082CC  F621C402                  STNDW   .D2    B5:B4, *-B17(8)
  118082D0  21A14000                  BNOP    .S1    loc_118083C0, 5  ; XREF OUT: 0x118083C0:loc_118083C0
  118082D4  DB0F9809          ||      MV      .L2    B6, B19
  118082D8  01600010          ||      RINT
  118082DC  D81F2403          ||      MV      .L1X   B9, A6
loc_118082E0:
  ; XREF IN: 0x1180821A(Code_Near_Jump)
  118082E0  01A00303                  SPLOOPD        7
  118082E4  59909804          ||      ADD     .L1X   4, B6, A9
  118082E8  A2138C06          ||      MVC     .S2    A3, ILC
  118082EC  672C                      SPMASK         1
  118082EE  0633              ||      MV      .L1X   B6, A1
  118082F0  24972509          ||      LDNDW   .D1    *A9++(0Ch), A19:A18
  118082F4  E62C                      SPMASK         2
  118082F6  A196              ||      ADD     .L2X   4, A5, B2
  118082F8  64764402          ||      LDW     .D1    *A17++(0Ch), A4
  118082FC  C00C08E5          .fphead n, h, W, BU, nobr, nosat, 0101000b
  11808300  A6974902                  LDNDW   .D2    *B18++(0Ch), B5:B4
  11808304  6476D402                  LDW     .D1    *A21++(0Ch), A5
  11808308  01000B00                  SPMASK         L2
  1180830C  DA0FD004          ||      MV      .L2    B20, B9
  11808310  672C                      SPMASK         1
  11808312  F097              ||      ADD     .L1X   4, B7, A7
  11808314  E62C                      SPMASK         2
  11808316  471B              ||      MV      .L2X   A6, B16
  11808318  25971D09          ||      LDNDW   .D1    *A7++(0Ch), A19:A18
  1180831C  000D00E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11808320  005E2603          ||      MPYSP   .M1X   A18, B9, A6
  11808324  672C                      SPMASK         1
  11808326  0614              ||      MV      .L1X   B8, A0
  11808328  022E1103          ||      MPYSP   .M2    B9, B4, B6
  1180832C  E7761C02                  LDW     .D2    *B7++(0Ch), B4
  11808330  000E1602          ||      MPYSP   .M1    A16, A5, A4
  11808334  F3401703                  MVD     .M2    B5, B6
  11808338  000E9202          ||      MPYSP   .M1    A16, A4, A5
  1180833C  0C0048E0          .fphead n, h, W, BU, nobr, nosat, 0000010b
  11808340  F0404F09                  MVD     .M1    A19, A18
  11808344  672C                      SPMASK         1
  11808346  C615              ||      MV      .L1X   B3, A8
  11808348  F140CF01          ||      MVD     .M1    A19, A3
  1180834C  023EC909          ||      MPYSP   .M2X   B9, A18, B19
  11808350  18929802                  ADDSP   .L1X   A4, B6, A5
  11808354  039EC002                  MPYSP   .M2X   B4, A16, B5
  11808358  18C21402          ||      ADDSP   .L1    A6, A5, A4
  1180835C  0C0048E0          .fphead n, h, W, BU, nobr, nosat, 0000010b
  11808360  00400000                  NOP            3
  11808364  1B6E9609                  ADDSP   .S2    B19, B5, B19
  11808368  19429202          ||      ADDSP   .L1    A18, A4, A5
  1180836C  1AD2140A          ||      ADDSP   .L2X   B6, A5, B20
  11808370  E72C                      SPMASK         3
  11808372  C014              ||      ADD     .L1X   8, B1, A4
  11808374  5AA30004          ||      MVK     .L2    0, B8
  11808378  8AFFA30A                  SET     .S2    B8, 31, 31, B21
  1180837C  000308E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
  11808380  00000000                  NOP
  11808384  1B728E02                  ADDSP   .L2X   B19, A3, B5
  11808388  01BEC002          ||      MPYSP   .M1X   A5, B16, A5
  1180838C  E2825602          ||      XOR     .S2    B20, B21, B4
  11808390  020E9202                  MPYSP   .M2    B16, B4, B5
  11808394  8AFF2302                  SET     .S2    B8, 31, 31, B4
  11808398  A0062002                  MV      .S1    A8, A4
  1180839C  FBAD1002                  XOR     .L2    B5, B4, B4
  118083A0  7457D002          ||      STNDW   .D1    A5:A4, *A20++(10h)
  118083A4  01404301                  SPKERNEL        40,0
  118083A8  F657C402          ||      STNDW   .D2    B5:B4, *B17++(10h)
  118083AC  6E0C                      NOP
  118083AE  4ED0                      MV      .S1X   B0, A6
  118083B0  6EEC                      NOP            8
  118083B2  0774                      MV      .L2X   A8, B3
  118083B4  6E6C                      NOP            4
  118083B6  6E0C              ||      NOP
  118083B8  00000000          ||      NOP
  118083BC  000C08E7          .fphead n, h, W, BU, nobr, nosat, 0111000b
loc_118083C0:
  ; XREF IN: 0x118082D0(Code_Near_Jump)
  118083C0  29468002                  MVK     .S1    8Ch, A5
  118083C4  FBC0DB02          ||      SUB     .L2    B30, B22, B5
  118083C8  E3C57A02          ||      SUB     .S2    B22, B30, B4
  118083CC  F9D2E701          ||      SUB     .L1X   B30, A25, A3
  118083D0  C3C8DF0F          ||      SUB     .D2    B23, B30, B31
  118083D4  40E00000          ||      MVK     .D1    7, A0
  118083D8  29208003                  MVK     .S1    40h, A7
  118083DC  F9307B02          ||      SUB     .L1X   A25, B30, A4
  118083E0  FBC0DF0E          ||      SUB     .L2    B30, B23, B29
  118083E4  42BD5A08          ||      ADDAW   .D2    B22, 15h, B16
  118083E8  FB9A1403                  CMPLT   .L2X   B4, A5, B6
  118083EC  F88A1402          ||      CMPLT   .L1    A4, A5, A4
  118083F0  DA1F1C02                  MV      .L2X   A7, B4
  118083F4  FB988C02                  CMPGT   .L2X   B4, A3, B5
  118083F8  F9F89401          ||      CMPGT   .L1X   A7, B5, A3
  118083FC  42BD5E02          ||      ADDAW   .D2    B23, 15h, B4
  11808400  797F9801                  AND     .L1X   A3, B6, A3
  11808404  C7F3              ||      MV      .L2X   A7, B7
  11808406  E6F9                      XOR     .L1    A3, 1, A3
  11808408  FBFA1703          ||      CMPLT   .L2X   B31, A5, B6
  1180840C  40BDE602          ||      ADDAW   .D1    A25, 15h, A5
  11808410  E3B79003                  AND     .S2X   B5, A4, B7
  11808414  FBAA9F02          ||      CMPLT   .L2    B29, B7, B5
  11808418  40BD6602          ||      ADDAW   .D1    A25, 15h, A4
  1180841C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11808420  7BAF1803                  AND     .L2    B5, B6, B6
  11808424  A3229C02          ||      XOR     .S2    1, B7, B5
  11808428  42BDDA03          ||      ADDAW   .D2    B22, 15h, B7
  1180842C  7BBF0C03                  AND     .L2X   B5, A3, B6
  11808430  A3229802          ||      XOR     .S2    1, B6, B5
  11808434  4660              ||      MV      .L1    A0, A3
  11808436  09A7                      AND     .L2    B5, B6, B0
  11808438  42BDDE02          ||      ADDAW   .D2    B23, 15h, B5
  1180843C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11808440  20A16020            [B0]  BNOP    .S1    loc_11808500, 5  ; XREF OUT: 0x11808500:loc_11808500
  11808444  80ED                      ADD     .L1    -1, A3, A0
  11808446  CE72              ||      MV      .S1X   B5, A3
  11808448  01400010          ||      DINT
  1180844C  C70B              ||      MV      .L2    B7, B16
  1180844E  17FB              ||      MV      .D2X   A22, B7
  11808450  C75A                      MV      .L2X   A5, B18
  11808452  8FC9              ||      MV      .S2    B19, B6
  11808454  DA1F5C04                  MV      .L2X   A23, B8
  11808458  DA1F9804                  MV      .L2X   A6, B9
  1180845C  4C0140E3          .fphead n, l, W, BU, nobr, nosat, 0011010b
loc_11808460:
  ; XREF IN: 0x118084E4(Code_Near_Jump)
  11808460  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  11808464  E6764802                  LDW     .D2    *B18++(0Ch), B4
  11808468  00000000                  NOP
  1180846C  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  11808470  64760C02                  LDW     .D1    *A3++(0Ch), A4
  11808474  02EE1002                  MPYSP   .M2    B7, B4, B4
  11808478  020E9109                  MPYSP   .M2    B8, B4, B19
  1180847C  00000000                  NOP
  11808480  009E1C03                  MPYSP   .M1X   A4, B7, A6
  11808484  009E2002                  MPYSP   .M1X   A4, B8, A4
  11808488  1A824C02                  ADDSP   .L2    B4, B19, B4
  1180848C  00200000                  NOP            2
  11808490  18C21003                  ADDSP   .L1    A6, A4, A6
  11808494  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808498  2606                      MVK     .L1    0, A4
  1180849A  22FA                      SET     .S1    A4, 31, 31, A4
  1180849C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118084A0  18A21802                  ADDSP   .L1    A5, A6, A4
  118084A4  FA9D1002                  XOR     .L2X   B4, A4, B4
  118084A8  022E9102                  MPYSP   .M2    B9, B4, B5
  118084AC  2706                      MVK     .L2    0, B4
  118084AE  23FA                      SET     .S2    B4, 31, 31, B4
  118084B0  FA9D1002                  XOR     .L2X   B4, A4, B4
  118084B4  F657C402                  STNDW   .D2    B5:B4, *B17++(10h)
  118084B8  A6834002                  LDNDW   .D2    *B16(4), B5:B4
  118084BC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118084C0  E6764002                  LDW     .D2    *B16++(0Ch), B4
  118084C4  00400000                  NOP            3
  118084C8  02EE9009                  MPYSP   .M2    B7, B4, B19
  118084CC  020E1102                  MPYSP   .M2    B8, B4, B4
  118084D0  00400000                  NOP            3
  118084D4  1A621202                  ADDSP   .L2    B19, B4, B4
  118084D8  00400000                  NOP            3
  118084DC  1AA21002                  ADDSP   .L2    B5, B4, B4
  118084E0  00200000                  NOP            2
  118084E4  20107CC0            [A0]  BDEC    .S1    loc_11808460, A0  ; XREF OUT: 0x11808460:loc_11808460
  118084E8  022E9102                  MPYSP   .M2    B9, B4, B5
  118084EC  6E2C                      NOP            2
  118084EE  4783                      MV      .L2    B6, B4
  118084F0  F621C402                  STNDW   .D2    B5:B4, *-B17(8)
  118084F4  21A17000                  BNOP    .S1    loc_118085C0, 5  ; XREF OUT: 0x118085C0:loc_118085C0
  118084F8  00600010          ||      RINT
  118084FC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_11808500:
  ; XREF IN: 0x11808440(Code_Near_Jump)
  11808500  07FB                      MV      .L2X   A22, B7
  11808502  97C9              ||      MV      .D2    B19, B6
  11808504  00EC              ||      ADD     .L1    -1, A0, A0
  11808506  4E72              ||      MV      .S1X   B4, A3
  11808508  00400010          ||      DINT
  1180850C  DA1F1009                  MV      .L2X   A4, B18
  11808510  DA1F5C04                  MV      .L2X   A23, B8
  11808514  DA1F9804                  MV      .L2X   A6, B9
loc_11808518:
  ; XREF IN: 0x118085A0(Code_Near_Jump)
  11808518  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  1180851C  0F0060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11808520  E6764802                  LDW     .D2    *B18++(0Ch), B4
  11808524  00000000                  NOP
  11808528  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  1180852C  64760C02                  LDW     .D1    *A3++(0Ch), A4
  11808530  02EE1002                  MPYSP   .M2    B7, B4, B4
  11808534  020E9109                  MPYSP   .M2    B8, B4, B19
  11808538  00000000                  NOP
  1180853C  009E1C03                  MPYSP   .M1X   A4, B7, A6
  11808540  009E2002                  MPYSP   .M1X   A4, B8, A4
  11808544  1A824C02                  ADDSP   .L2    B4, B19, B4
  11808548  00200000                  NOP            2
  1180854C  18C21003                  ADDSP   .L1    A6, A4, A6
  11808550  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808554  2606                      MVK     .L1    0, A4
  11808556  22FA                      SET     .S1    A4, 31, 31, A4
  11808558  18A21802                  ADDSP   .L1    A5, A6, A4
  1180855C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11808560  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808564  022E9102                  MPYSP   .M2    B9, B4, B5
  11808568  2706                      MVK     .L2    0, B4
  1180856A  23FA                      SET     .S2    B4, 31, 31, B4
  1180856C  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808570  F657C402                  STNDW   .D2    B5:B4, *B17++(10h)
  11808574  A6834002                  LDNDW   .D2    *B16(4), B5:B4
  11808578  E6764002                  LDW     .D2    *B16++(0Ch), B4
  1180857C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11808580  00400000                  NOP            3
  11808584  02EE9009                  MPYSP   .M2    B7, B4, B19
  11808588  020E1102                  MPYSP   .M2    B8, B4, B4
  1180858C  00400000                  NOP            3
  11808590  1A621202                  ADDSP   .L2    B19, B4, B4
  11808594  00400000                  NOP            3
  11808598  1AA21002                  ADDSP   .L2    B5, B4, B4
  1180859C  00200000                  NOP            2
  118085A0  20D07BC0            [A0]  BDEC    .S1    loc_11808518, A0  ; XREF OUT: 0x11808518:loc_11808518
  118085A4  022E9102                  MPYSP   .M2    B9, B4, B5
  118085A8  00200000                  NOP            2
  118085AC  DA0F1802                  MV      .L2    B6, B4
  118085B0  F621C402                  STNDW   .D2    B5:B4, *-B17(8)
  118085B4  01600010                  RINT
  118085B8  01000000          ||      NOP
  118085BC  00000000          ||      NOP
loc_118085C0:
  ; XREF IN: 0x118084F4(Code_Near_Jump)
  118085C0  21816606                  BNOP    .S1    loc_1180928C, 4  ; XREF OUT: 0x1180928C:loc_1180928C
  118085C4  5980E001          ||      ADD     .L1    4, A24, A3
  118085C8  41C00102          ||      MVK     .D1    14, A4
  118085CC  5AA33802          ||      MVK     .L2    14, B4
  118085D0  54020C02                  STH     .D1    A4, *A3
loc_118085D4:
  ; XREF IN: 0x11807FFC(Code_Near_Jump)
  118085D4  5A091003                  INTSP   .L2    B4, B6
  118085D8  2706                      MVK     .L2    0, B4
  118085DA  A706                      MVK     .L2    0, B5
  118085DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118085E0  6AE8DF02                  MVKH    .S2    0BFD00000h, B5
  118085E4  B2C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  118085E8  58A30003                  MVK     .L1    0, A6
  118085EC  2800C003                  MVK     .S1    0FFFF8000h, A7
  118085F0  E820A003                  MVKH    .S1    40410000h, A7
  118085F4  00600000                  NOP            4
  118085F8  18D31003                  ADDDP   .L1X   A7:A6, B5:B4, A7:A6
  118085FC  00A00000                  NOP            6
  11808600  38C19C02                  DPSP    .L1    A7:A6, A5
  11808604  00400000                  NOP            3
  11808608  7C7D8002                  STW     .D2    A5, *B14(1F4h)  ; XREF OUT: 0x1182D6FC:dword_1182D6FC
  1180860C  5B191002                  INTSP   .L2X   A4, B4
  11808610  2607              ||      MVK     .L1    0, A6
  11808612  A607                      MVK     .L1    0, A7
  11808614  68E89F03                  MVKH    .S1    3FD00000h, A7
  11808618  00000000                  NOP
  1180861C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11808620  B2951802                  MPYSPDP .M2X   B4, A7:A6, B5:B4
  11808624  00A00000                  NOP            6
  11808628  3A811401                  DPSP    .L2    B5:B4, B2
  1180862C  00400000                  NOP            3
  11808630  7E7E0001                  STW     .D2    B2, *B14(1F8h)  ; XREF OUT: 0x1182D700:dword_1182D700
  11808634  00AE9403                  MPYSP   .M1    A5, A5, A7
  11808638  00400000                  NOP            3
  1180863C  00AE9C01                  MPYSP   .M1    A5, A7, A3
  11808640  024E8801                  MPYSP   .M2    B2, B2, B3
  11808644  00400000                  NOP            3
  11808648  024E0C05                  MPYSP   .M2    B2, B3, B10
  1180864C  2B801602                  MVK     .S2    2D00h, B4
  11808650  01EE1C03          ||      MPYSP   .M1    A7, A7, A6
  11808654  026E8C02          ||      MPYSP   .M2    B3, B3, B5
  11808658  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822D00:flt_11822D00
  1180865C  DB0F1008                  MV      .L2    B4, B16
  11808660  E6031004          ||      LDDW    .D2    *B4, B9:B8
  11808664  E602C008                  LDW     .D2    *B16, B17
  11808668  7D90                      LDNDW   .D2    *B4(8), B7:B6
  1180866A  120A                      MVK     .S1    8, A4
  1180866C  78904002                  ADD     .L1X   A4, B16, A4
  11808670  017E2402                  MPYSP   .M1X   A3, B9, A4
  11808674  67029004          ||      LDW     .D1    *A4, B9
  11808678  02AE2004          ||      MPYSP   .M2    B5, B8, B8
  1180867C  000084E0          .fphead n, l, DW/NDW, W, nobr, nosat, 0000100b
  11808680  00DE4403                  MPYSP   .M1X   A6, B17, A6
  11808684  024E1903                  MPYSP   .M2    B10, B6, B6
  11808688  A6831102                  LDNDW   .D2    *B4(0Ch), B5:B4
  1180868C  026E9C03                  MPYSP   .M2    B3, B7, B7
  11808690  19821802                  ADDSP   .L1    A4, A6, A4
  11808694  023E9D04          ||      MPYSP   .M2X   B9, A7, B9
  11808698  1AC22004                  ADDSP   .L2    B6, B8, B8
  1180869C  280EB809                  MVK     .S1    701Ch, A19
  118086A0  029E1403                  MPYSP   .M2X   B4, A5, B6
  118086A4  E8C08809                  MVKH    .S1    11810000h, A19  ; XREF OUT: 0x1181701C:unk_1181701C
  118086A8  1BE22002                  ADDSP   .L2    B7, B8, B4
  118086AC  034E9003          ||      MPYSP   .M2    B2, B4, B7
  118086B0  1A3E1104          ||      ADDSP   .S2X   B9, A4, B8
  118086B4  00400000                  NOP            3
  118086B8  1BC22003                  ADDSP   .L2    B6, B8, B6
  118086BC  1AEE1002          ||      ADDSP   .S2    B7, B4, B4
  118086C0  00400000                  NOP            3
  118086C4  1BA21002                  ADDSP   .L2    B5, B4, B4
  118086C8  1AAE9802          ||      ADDSP   .S2    B5, B6, B5
  118086CC  00400000                  NOP            3
  118086D0  028E9400                  MPYSP   .M2    B4, B5, B1
  118086D4  00400000                  NOP            3
  118086D8  7602CC00                  STW     .D1    B1, *A19
  118086DC  59804F02                  SUB     .L1    A19, 4, A4
  118086E0  29149104          ||      MVK     .S1    2228h, A9
  118086E4  2B541103          ||      MVK     .S2    22A8h, B6
  118086E8  40800000          ||      MVK     .D1    4, A0
  118086EC  6702100F                  LDW     .D1    *A4, B30
  118086F0  6BC10803          ||      MVKH    .S2    11820000h, B6  ; XREF OUT: 0x118222A8:flt_118222A8
  118086F4  5202              ||      MVK     .S1    64, A4
  118086F6  46C2                      MV      .L1    A4, A6
  118086F8  2B349102          ||      MVK     .S2    2268h, B5
  118086FC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11808700  69C18804          ||      MVKH    .S1    11820000h, A9  ; XREF OUT: 0x11822228:flt_11822228
  11808704  470B              ||      MV      .L2    B6, B16
  11808706  5703              ||      MV      .D2    B6, B0
  11808708  2926000F                  MVK     .S1    4Ch, A30
  1180870C  6BC18802          ||      MVKH    .S2    11820000h, B5  ; XREF OUT: 0x11822268:flt_11822268
  11808710  4716              ||      MV      .L2X   A4, B8
  11808712  D38B                      MVK     .S2    76, B7
  11808714  D81F140A                  MV      .L1X   B5, A20
  11808718  F930F90F                  SUB     .L1X   A9, B30, A31
  1180871C  040040E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11808720  FBC01B02          ||      SUB     .L2    B30, B6, B4
  11808724  E3C5F80F          ||      SUB     .S2    B6, B30, B31
  11808728  C2C8970E          ||      SUB     .D2    B5, B30, B29
  1180872C  FB8A9C08                  CMPLT   .L2    B4, B7, B17
  11808730  E3C5170E          ||      SUB     .S2    B30, B5, B28
  11808734  F9D2A70E          ||      SUB     .L1X   B30, A9, A29
  11808738  F2087809          ||      MV      .D2    B30, B18
  1180873C  FA18FD03                  CMPGT   .L2X   B8, A31, B7
  11808740  FBFA1302                  CMPLT   .L2X   B31, A4, B4
  11808744  F8AA7B02          ||      CMPLT   .L1    A29, A30, A4
  11808748  E3874404                  AND     .S2    B4, B17, B8
  1180874C  FB9A7B02          ||      CMPLT   .L2X   B28, A30, B4
  11808750  799F1C02          ||      AND     .L1X   A4, B7, A4
  11808754  D72A              ||      MV      .D2    B5, B17
  11808756  66FA                      XOR     .L1    A4, 1, A4
  11808758  A322A003          ||      XOR     .S2    1, B8, B7
  1180875C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11808760  FABA9B04          ||      CMPLT   .L2X   B29, A6, B9
  11808764  7B8F2402                  AND     .L2    B4, B9, B4
  11808768  A216A40F          ||      MV      .S2X   A9, B31
  1180876C  DA2D1002                  XOR     .L2    1, B4, B4
  11808770  789F1C02                  AND     .L1X   A4, B7, A4
  11808774  1896                      AND     .L1X   A4, B4, A1
  11808776  4E80              ||      MV      .S1    A0, A4
  11808778  C782              ||      MV      .L2    B5, B4
  1180877A  8FB4              ||      MV      .S2X   A9, B5
  1180877C  001C00EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11808780  21A16A80            [A1]  BNOP    .S1    loc_11808854, 5  ; XREF OUT: 0x11808854:loc_11808854
  11808784  DB1F1C8E          ||[A1]  MV      .L2X   A7, B28
  11808788  58E01382          ||[A1]  SUB     .L1    A4, 1, A4
  1180878C  C715                      MV      .L2X   A3, B8
  1180878E  C662              ||      MV      .L1    A5, A3
  11808790  6E78              ||      SUB     .S1    A0, 1, A0
  11808792  D6D2              ||      MV      .D1X   B5, A6
  11808794  00400010          ||      DINT
  11808798  DA1F9C04                  MV      .L2X   A7, B9
  1180879C  C00300E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
loc_118087A0:
  ; XREF IN: 0x11808830(Code_Near_Jump)
  118087A0  65571802                  LDDW    .D1    *A6++(10h), A5:A4
  118087A4  E6574402          ||      LDDW    .D2    *B17++(10h), B5:B4
  118087A8  00400000                  NOP            3
  118087AC  E6214402                  LDDW    .D2    *-B17(8), B5:B4
  118087B0  030E1103                  MPYSP   .M2    B8, B4, B6
  118087B4  00BEA402          ||      MPYSP   .M1X   A5, B9, A5
  118087B8  67211803                  LDDW    .D1    *-A6(8), B7:B6
  118087BC  032E1502          ||      MPYSP   .M2    B9, B5, B4
  118087C0  009E2002          ||      MPYSP   .M1X   A4, B8, A4
  118087C4  00200000                  NOP            2
  118087C8  007E9002                  MPYSP   .M1X   A3, B4, A5
  118087CC  1B821802                  ADDSP   .L2    B4, B6, B4
  118087D0  18A21002          ||      ADDSP   .L1    A5, A4, A4
  118087D4  02DE0C02                  MPYSP   .M2X   B6, A3, B4
  118087D8  00200000                  NOP            2
  118087DC  1A921402                  ADDSP   .L2X   B4, A5, B4
  118087E0  1A921002                  ADDSP   .L2X   B4, A4, B4
  118087E4  00200000                  NOP            2
  118087E8  1AA21002                  ADDSP   .L2    B5, B4, B4
  118087EC  1BE29002                  ADDSP   .L2    B7, B4, B5
  118087F0  2606              ||      MVK     .L1    0, A4
  118087F2  22FA                      SET     .S1    A4, 31, 31, A4
  118087F4  00000000                  NOP
  118087F8  E2921002                  XOR     .S2X   B4, A4, B4
  118087FC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11808800  F657C802                  STNDW   .D2    B5:B4, *B18++(10h)
  11808804  E6574002                  LDDW    .D2    *B16++(10h), B5:B4
  11808808  00400000                  NOP            3
  1180880C  E6214002                  LDDW    .D2    *-B16(8), B5:B4
  11808810  020E1103                  MPYSP   .M2    B8, B4, B6
  11808814  022E1502                  MPYSP   .M2    B9, B5, B4
  11808818  00200000                  NOP            2
  1180881C  007E1002                  MPYSP   .M1X   A3, B4, A4
  11808820  1A821802                  ADDSP   .L2    B4, B6, B4
  11808824  00400000                  NOP            3
  11808828  1A921002                  ADDSP   .L2X   B4, A4, B4
  1180882C  00400000                  NOP            3
  11808830  21107CC0            [A0]  BDEC    .S1    loc_118087A0, A0  ; XREF OUT: 0x118087A0:loc_118087A0
  11808834  1AA29002          ||      ADDSP   .L2    B5, B4, B5
  11808838  6E0C                      NOP
  1180883A  2706                      MVK     .L2    0, B4
  1180883C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11808840  23FA                      SET     .S2    B4, 31, 31, B4
  11808842  8789                      MV      .L2    B19, B4
  11808844  E2A29002          ||      XOR     .S2    B5, B4, B5
  11808848  F621C802                  STNDW   .D2    B5:B4, *-B18(8)
  1180884C  21A18000                  BNOP    .S1    loc_11808940, 5  ; XREF OUT: 0x11808940:loc_11808940
  11808850  00600010          ||      RINT
loc_11808854:
  ; XREF IN: 0x11808780(Code_Near_Jump)
  11808854  670F                      SPLOOPD        7
  11808856  461A              ||      MV      .L1X   B4, A16
  11808858  A2139006          ||      MVC     .S2    A4, ILC
  1180885C  020C20E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  11808860  E62C                      SPMASK         2
  11808862  C77E              ||      MV      .L2X   A5, B27
  11808864  64574002          ||      LDDW    .D1    *A16++(10h), A5:A4
  11808868  E72C                      SPMASK         3
  1180886A  4617              ||      MV      .L1X   B6, A8
  1180886C  5B10250C          ||      ADD     .L2X   8, A9, B24
  11808870  64572403          ||      LDDW    .D1    *A9++(10h), A7:A6
  11808874  01000B00                  SPMASK         L2
  11808878  5B00910C          ||      ADD     .L2    8, B4, B25
  1180887C  3300A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11808880  64572002          ||      LDDW    .D1    *A8++(10h), A5:A4
  11808884  E6576404                  LDDW    .D2    *B25++(10h), B9:B8
  11808888  00000000                  NOP
  1180888C  006E9002                  MPYSP   .M1    A3, A4, A5
  11808890  E62C                      SPMASK         2
  11808892  4105              ||      ADD     .L2    8, B2, B4
  11808894  00BE7003          ||      MPYSP   .M1X   A5, B28, A6
  11808898  E72E                      SPMASK         0Bh
  1180889A  CFAD              ||      MV      .S2    B3, B29
  1180889C  003308EA          .fphead n, h, W, BU, nobr, nosat, 1010000b
  118088A0  5B00990A          ||      ADD     .L2    8, B6, B21
  118088A4  D91FC808          ||      MV      .L1X   B18, A17
  118088A8  E7576009          ||      LDDW    .D2    *B24++(10h), B19:B18
  118088AC  039E1F02          ||      MPYSP   .M2X   B28, A7, B4
  118088B0  006E1009          ||      MPYSP   .M1    A3, A4, A18
  118088B4  E7575408                  LDDW    .D2    *B21++(10h), B17:B16
  118088B8  039E1703          ||      MPYSP   .M2X   B28, A5, B6
  118088BC  006E1803          ||      MPYSP   .M1    A3, A6, A6
  118088C0  026EA304                  MPYSP   .M2    B27, B8, B9
  118088C4  F340A702                  MVD     .M2    B9, B5
  118088C8  18C21409          ||      ADDSP   .L1    A6, A5, A18
  118088CC  00000000                  NOP
  118088D0  036ECB03                  MPYSP   .M2    B27, B18, B7
  118088D4  18D21002          ||      ADDSP   .L1X   A6, B4, A4
  118088D8  036E4303                  MPYSP   .M2    B27, B16, B6
  118088DC  1AD24802          ||      ADDSP   .L2X   B6, A18, B4
  118088E0  1852A603                  ADDSP   .L1X   A18, B9, A7
  118088E4  00200000                  NOP            2
  118088E8  1BFE1004                  ADDSP   .S2X   B7, A4, B8
  118088EC  1AC21003          ||      ADDSP   .L2    B6, B4, B6
  118088F0  DB0FC403                  MV      .L2    B17, B7
  118088F4  B2074C02          ||      ROTL    .M2    B19, 0, B4
  118088F8  1AB21C03                  ADDSP   .L2X   B5, A7, B6
  118088FC  01008300                  SPMASK         D2
  11808900  4200000D          ||      MVK     .D2    0, B26
  11808904  1B8EA00B                  ADDSP   .S2    B4, B8, B23
  11808908  1AE21803          ||      ADDSP   .L2    B7, B6, B6
  1180890C  8AFF6B02                  SET     .S2    B26, 31, 31, B4
  11808910  8BFF6B04                  SET     .S2    B26, 31, 31, B8
  11808914  B2CB100B          ||      XOR     .D2    B6, B4, B22
  11808918  00000000                  NOP
  1180891C  A3067404                  MV      .S2    B29, B8
  11808920  7757C40B          ||      STNDW   .D1    B23:B22, *A17++(10h)
  11808924  B2CBA004          ||      XOR     .D2    B6, B8, B9
  11808928  01404309                  SPKERNEL        41,0
  1180892C  F657D004          ||      STNDW   .D2    B9:B8, *B20++(10h)
  11808930  8F6E                      MV      .S2    B29, B3
  11808932  6ECC                      NOP            7
  11808934  C758                      MV      .L2X   A1, B18
  11808936  6E0C              ||      NOP
  11808938  00000000          ||      NOP
  1180893C  000C08E6          .fphead n, h, W, BU, nobr, nosat, 0110000b
loc_11808940:
  ; XREF IN: 0x1180884C(Code_Near_Jump)
  11808940  2B408004                  MVK     .S2    80h, B9
  11808944  FB00780E          ||      SUB     .L2    B0, B30, B28
  11808948  C308F80E          ||      SUB     .D2    B30, B0, B29
  1180894C  F890FA01          ||      SUB     .L1X   A20, B30, A3
  11808950  E3C57F02                  SUB     .S2    B30, B31, B4
  11808954  C3C87F03          ||      SUB     .D2    B31, B30, B6
  11808958  DA88F502          ||      CMPGT   .L2    12, B29, B5
  1180895C  D91FA402                  MV      .L1X   B9, A5
  11808960  DB889103          ||      CMPGT   .L2    12, B4, B7
  11808964  E2D55304          ||      SUB     .S2X   B30, A20, B8
  11808968  FBCA2403                  CMPLT   .L2    B6, B9, B6
  1180896C  F8B87003          ||      CMPGT   .L1X   A5, B28, A6
  11808970  7BCF9C0D                  AND     .L2    B6, B7, B27
  11808974  F96A940F          ||      CMPLT   .L1    A3, A5, A31
  11808978  E1D79401          ||      AND     .S1X   A6, B5, A3
  1180897C  F008D002          ||      MV      .D1    A20, A5
  11808980  DB2D6C02                  XOR     .L2    1, B27, B4
  11808984  D9982102          ||      CMPGT   .L1X   12, B8, A4
  11808988  A2060004          ||      MV      .S2    B0, B8
  1180898C  D92D0C02                  XOR     .L1    1, A3, A4
  11808990  E087FC01          ||      AND     .S1    A4, A31, A3
  11808994  E6F9                      XOR     .L1    A3, 1, A3
  11808996  878F              ||      MV      .L2    B31, B4
  11808998  E0971002          ||      AND     .S1X   A4, B4, A4
  1180899C  000C00E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118089A0  0866                      AND     .L1    A3, A4, A0
  118089A2  9281              ||      MVK     .S1    4, A3
  118089A4  F0085002          ||      MV      .D1    A20, A4
  118089A8  208170C0            [A0]  BNOP    .S1    loc_11808A80, 4  ; XREF OUT: 0x11808A80:loc_11808A80
  118089AC  C711                      MV      .L2X   A3, B0
  118089AE  C615                      MV      .L1X   B3, A8
  118089B0  01400010          ||      DINT
  118089B4  F3084C08          ||      MV      .D2    B19, B16
  118089B8  4729              ||      MV      .L2    B2, B17
  118089BA  4636                      MV      .L1X   B4, A9
  118089BC  832020E9          .fphead n, l, W, BU, nobr, nosat, 1001001b
  118089C0  01EC              ||      ADD     .L2    -1, B0, B0
  118089C2  4F36              ||      MV      .S2X   A4, B9
  118089C4  D81F4808                  MV      .L1X   B18, A16
  118089C8  D81FA801                  MV      .L1X   B10, A3
loc_118089CC:
  ; XREF IN: 0x11808A64(Code_Near_Jump)
  118089CC  64572403                  LDDW    .D1    *A9++(10h), A7:A6
  118089D0  E4572402                  LDDW    .D2    *B9++(10h), A5:A4
  118089D4  00400000                  NOP            3
  118089D8  67212402                  LDDW    .D1    *-A9(8), B5:B4
  118089DC  010020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118089E0  006E1802          ||      MPYSP   .M1    A3, A6, A4
  118089E4  006E1003                  MPYSP   .M1    A3, A4, A6
  118089E8  E5212402                  LDDW    .D2    *-B9(8), A5:A4
  118089EC  000E9D02          ||      MPYSP   .M1    A8, A7, A5
  118089F0  000E9503                  MPYSP   .M1    A8, A5, A7
  118089F4  00000000                  NOP
  118089F8  022E1202                  MPYSP   .M2    B17, B4, B4
  118089FC  18AE1002                  ADDSP   .S1    A5, A4, A4
  11808A00  019E4403                  MPYSP   .M1X   A4, B17, A6
  11808A04  18E21802          ||      ADDSP   .L1    A7, A6, A4
  11808A08  00200000                  NOP            2
  11808A0C  189E1002                  ADDSP   .S1X   A4, B4, A4
  11808A10  18C21002                  ADDSP   .L1    A6, A4, A4
  11808A14  00200000                  NOP            2
  11808A18  18929402                  ADDSP   .L1X   A4, B5, A5
  11808A1C  18A21002                  ADDSP   .L1    A5, A4, A4
  11808A20  2606                      MVK     .L1    0, A4
  11808A22  2706              ||      MVK     .L2    0, B4
  11808A24  22FA                      SET     .S1    A4, 31, 31, A4
  11808A26  23FA              ||      SET     .S2    B4, 31, 31, B4
  11808A28  E0A29002                  XOR     .S1    A5, A4, A5
  11808A2C  F89D1002                  XOR     .L1X   A4, B4, A4
  11808A30  7457C002                  STNDW   .D1    A5:A4, *A16++(10h)
  11808A34  E6572002                  LDDW    .D2    *B8++(10h), B5:B4
  11808A38  E6212003                  LDDW    .D2    *-B8(8), B7:B6
  11808A3C  050060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11808A40  00400000                  NOP            3
  11808A44  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11808A48  02BEA002                  MPYSP   .M2X   B5, A8, B5
  11808A4C  022E1A02                  MPYSP   .M2    B17, B6, B4
  11808A50  00200000                  NOP            2
  11808A54  1AA29002                  ADDSP   .L2    B5, B4, B5
  11808A58  00400000                  NOP            3
  11808A5C  1A821402                  ADDSP   .L2    B4, B5, B4
  11808A60  00200000                  NOP            2
  11808A64  22707B20            [B0]  BDEC    .S2    loc_118089CC, B0  ; XREF OUT: 0x118089CC:loc_118089CC
  11808A68  1AE29002                  ADDSP   .L2    B7, B4, B5
  11808A6C  6E2C                      NOP            2
  11808A6E  0F88                      MV      .S2    B16, B4
  11808A70  7621C002                  STNDW   .D1    B5:B4, *-A16(8)
  11808A74  21A17600                  BNOP    .S1    loc_11808B4C, 5  ; XREF OUT: 0x11808B4C:loc_11808B4C
  11808A78  00600010          ||      RINT
  11808A7C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_11808A80:
  ; XREF IN: 0x118089A8(Code_Near_Jump)
  11808A80  0675                      MV      .L1X   B10, A3
  11808A82  81FD              ||      ADD     .L2X   -1, A3, B0
  11808A84  01400010          ||      DINT
  11808A88  F2084C08          ||      MV      .D2    B19, B16
  11808A8C  C615                      MV      .L1X   B3, A8
  11808A8E  C736              ||      MV      .L2X   A5, B9
  11808A90  A2068808          ||      MV      .S2    B2, B17
  11808A94  D81F4808                  MV      .L1X   B18, A16
  11808A98  D81FFC04                  MV      .L1X   B31, A9
  11808A9C  C30020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
loc_11808AA0:
  ; XREF IN: 0x11808B34(Code_Near_Jump)
  11808AA0  64572403                  LDDW    .D1    *A9++(10h), A7:A6
  11808AA4  E4572402                  LDDW    .D2    *B9++(10h), A5:A4
  11808AA8  00400000                  NOP            3
  11808AAC  67212402                  LDDW    .D1    *-A9(8), B5:B4
  11808AB0  006E1802          ||      MPYSP   .M1    A3, A6, A4
  11808AB4  006E1003                  MPYSP   .M1    A3, A4, A6
  11808AB8  E5212402                  LDDW    .D2    *-B9(8), A5:A4
  11808ABC  000E9D02          ||      MPYSP   .M1    A8, A7, A5
  11808AC0  000E9503                  MPYSP   .M1    A8, A5, A7
  11808AC4  00000000                  NOP
  11808AC8  022E1202                  MPYSP   .M2    B17, B4, B4
  11808ACC  18AE1002                  ADDSP   .S1    A5, A4, A4
  11808AD0  019E4403                  MPYSP   .M1X   A4, B17, A6
  11808AD4  18E21802          ||      ADDSP   .L1    A7, A6, A4
  11808AD8  00200000                  NOP            2
  11808ADC  189E1002                  ADDSP   .S1X   A4, B4, A4
  11808AE0  18C21002                  ADDSP   .L1    A6, A4, A4
  11808AE4  00200000                  NOP            2
  11808AE8  18929402                  ADDSP   .L1X   A4, B5, A5
  11808AEC  18A21002                  ADDSP   .L1    A5, A4, A4
  11808AF0  2606                      MVK     .L1    0, A4
  11808AF2  2706              ||      MVK     .L2    0, B4
  11808AF4  22FA                      SET     .S1    A4, 31, 31, A4
  11808AF6  23FA              ||      SET     .S2    B4, 31, 31, B4
  11808AF8  E0A29002                  XOR     .S1    A5, A4, A5
  11808AFC  000500E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11808B00  F89D1002                  XOR     .L1X   A4, B4, A4
  11808B04  7457C002                  STNDW   .D1    A5:A4, *A16++(10h)
  11808B08  E6572002                  LDDW    .D2    *B8++(10h), B5:B4
  11808B0C  E6212003                  LDDW    .D2    *-B8(8), B7:B6
  11808B10  00400000                  NOP            3
  11808B14  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11808B18  02BEA002                  MPYSP   .M2X   B5, A8, B5
  11808B1C  022E1A02                  MPYSP   .M2    B17, B6, B4
  11808B20  00200000                  NOP            2
  11808B24  1AA29002                  ADDSP   .L2    B5, B4, B5
  11808B28  00400000                  NOP            3
  11808B2C  1A821402                  ADDSP   .L2    B4, B5, B4
  11808B30  00200000                  NOP            2
  11808B34  22107C20            [B0]  BDEC    .S2    loc_11808AA0, B0  ; XREF OUT: 0x11808AA0:loc_11808AA0
  11808B38  1AE29002                  ADDSP   .L2    B7, B4, B5
  11808B3C  00200000                  NOP            2
  11808B40  A2064002                  MV      .S2    B16, B4
  11808B44  7621C002                  STNDW   .D1    B5:B4, *-A16(8)
  11808B48  00600010                  RINT
loc_11808B4C:
  ; XREF IN: 0x11808A74(Code_Near_Jump)
  11808B4C  5980CC01                  ADD     .L1    4, A19, A3
  11808B50  120A              ||      MVK     .S1    8, A4
  11808B52  270E              ||      MVK     .L2    8, B4
  11808B54  54020C02                  STH     .D1    A4, *A3
  11808B58  20A1A603                  BNOP    .S1    loc_1180928C, 5  ; XREF OUT: 0x1180928C:loc_1180928C
  11808B5C  000100E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
loc_11808B60:
  ; XREF IN: 0x11807FF0(Code_Near_Jump)
  11808B60  5A091003                  INTSP   .L2    B4, B6
  11808B64  5AA38002                  MVK     .L2    0, B5
  11808B68  6AC09D02                  MVKH    .S2    3B800000h, B5
  11808B6C  00000000                  NOP
  11808B70  02AE180A                  MPYSP   .M2    B5, B6, B20
  11808B74  00400000                  NOP            3
  11808B78  7E7D000A                  STW     .D2    B20, *B14(1F4h)  ; XREF OUT: 0x1182D6FC:dword_1182D6FC
  11808B7C  58099002                  INTSP   .L1    A4, A5
  11808B80  00400000                  NOP            3
  11808B84  00BE140B                  MPYSP   .M1X   A5, B5, A22
  11808B88  00400000                  NOP            3
  11808B8C  7C7E000B                  STW     .D2    A22, *B14(1F8h)  ; XREF OUT: 0x1182D700:dword_1182D700
  11808B90  78901002                  ADD     .L1X   A4, B4, A4
  11808B94  58091002                  INTSP   .L1    A4, A4
  11808B98  58A38002                  MVK     .L1    0, A5
  11808B9C  68E4A002                  MVKH    .S1    41C80000h, A5
  11808BA0  2800E00F                  MVK     .S1    0FFFFC000h, A31
  11808BA4  00AE1002                  MPYSP   .M1    A5, A4, A4
  11808BA8  68ADA20F                  MVKH    .S1    455A0000h, A31
  11808BAC  5AA30002                  MVK     .L2    0, B4
  11808BB0  8A1D1302                  SET     .S2    B4, 24, 29, B4
  11808BB4  38827C02                  SUBSP   .L1    A4, A31, A4
  11808BB8  00400000                  NOP            3
  11808BBC  009E900B                  MPYSP   .M1X   A4, B4, A23
  11808BC0  028ED204                  MPYSP   .M2    B20, B20, B9
  11808BC4  00400000                  NOP            3
  11808BC8  028E2602                  MPYSP   .M2    B20, B9, B4
  11808BCC  00CE5A0C                  MPYSP   .M1    A22, A22, A24
  11808BD0  00400000                  NOP            3
  11808BD4  00CE6202                  MPYSP   .M1    A22, A24, A4
  11808BD8  3A92DA02                  SUBSP   .L2X   B20, A22, B5
  11808BDC  00400000                  NOP            3
  11808BE0  220F9402                  ABSSP   .S2    B5, B5
  11808BE4  7E808002                  STW     .D2    B5, *B14(200h)  ; XREF OUT: 0x1182D708:dword_1182D708
  11808BE8  59A38004                  MVK     .L1    0, A9
  11808BEC  083F0D00          ||      EXTU    .S1    A3, 9, 31, A0
  11808BF0  68C0DF04                  MVKH    .S1    0BF800000h, A9
  11808BF4  D81FCCD4            [!A0] MV      .L1X   B19, A9
  11808BF8  A909A602                  MVK     .S1    4C13h, A5
  11808BFC  2A0EA102          ||      MVK     .S2    421Ch, B5
  11808C00  A9499B01                  MVK     .S1    3693h, A3
  11808C04  6AB79E02          ||      MVKH    .S2    3D6E0000h, B5
  11808C08  E95DDE01                  MVKH    .S1    0BCBB0000h, A3
  11808C0C  2B12E70F          ||      MVK     .S2    0FFFFCE24h, B31
  11808C10  02BE1003          ||      MPYSP   .M2X   B5, A4, B6
  11808C14  69B19E02                  MVKH    .S1    3D620000h, A5
  11808C18  017E9001          ||      MPYSP   .M1X   A3, B4, A3
  11808C1C  EA169E0F          ||      MVKH    .S2    3C2D0000h, B31
  11808C20  03FE6302                  MPYSP   .M2X   B31, A24, B4
  11808C24  2B3B790F          ||      MVK     .S2    0FFFFF276h, B30
  11808C28  00BEA402          ||      MPYSP   .M1X   A5, B9, A5
  11808C2C  287E2603                  MVK     .S1    4CFCh, A6
  11808C30  68A41E03                  MVKH    .S1    3D480000h, A6
  11808C34  00DE5002                  MPYSP   .M1X   A6, B20, A4
  11808C38  18A28C01                  ADDSP   .L1    A5, A3, A3
  11808C3C  EA331E0F                  MVKH    .S2    3C670000h, B30
  11808C40  02DEDB02                  MPYSP   .M2X   B30, A22, B5
  11808C44  3AC21002                  SUBSP   .L2    B6, B4, B4
  11808C48  38629001                  SUBSP   .L1    A3, A4, A3
  11808C4C  A8E9470F                  MVK     .S1    0FFFF8FD3h, A30
  11808C50  AAE9910E                  MVK     .S2    23D3h, B29
  11808C54  6A459E0E                  MVKH    .S2    3C8A0000h, B29
  11808C58  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808C5C  1AB28F02                  ADDSP   .L2X   B29, A3, B5
  11808C60  E89D1D0F                  MVKH    .S1    3B3B0000h, A30
  11808C64  285DA30E                  MVK     .S1    46BAh, A29
  11808C68  1A927802                  ADDSP   .L2X   B4, A30, B4
  11808C6C  02EE9402                  MPYSP   .M2    B7, B5, B5
  11808C70  68219E0E                  MVKH    .S1    3C420000h, A29
  11808C74  2A0E380B                  MVK     .S2    701Ch, B22
  11808C78  EAC0080B                  MVKH    .S2    11810000h, B22  ; XREF OUT: 0x1181701C:unk_1181701C
  11808C7C  028E1402                  MPYSP   .M2    B4, B5, B4
  11808C80  00400000                  NOP            3
  11808C84  029EF400                  MPYSP   .M2X   B4, A29, B1
  11808C88  00400000                  NOP            3
  11808C8C  F602D800                  STW     .D2    B1, *B22
  11808C90  5B805B02                  SUB     .L2    B22, 4, B4
  11808C94  296C0E0A          ||      MVK     .S1    1CD8h, A20
  11808C98  2AC40D09          ||      MVK     .S2    1B88h, B18
  11808C9C  E702100F                  LDW     .D2    *B4, B30
  11808CA0  69C1080A          ||      MVKH    .S1    11820000h, A20  ; XREF OUT: 0x11821CD8:flt_11821CD8
  11808CA4  6AC10809          ||      MVKH    .S2    11820000h, B18  ; XREF OUT: 0x11821B88:flt_11821B88
  11808CA8  2B188E03                  MVK     .S2    1C30h, B7
  11808CAC  5212              ||      MVK     .S1    80, A4
  11808CAE  F201                      MVK     .S1    96, A3
  11808CB0  6BC18803          ||      MVKH    .S2    11820000h, B7  ; XREF OUT: 0x11821C30:flt_11821C30
  11808CB4  DB1FD00B          ||      MV      .L2X   A20, B23
  11808CB8  D81F480D          ||      MV      .L1X   B18, A26
  11808CBC  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11808CC0  5213                      MVK     .S1    80, A6
  11808CC2  C63F                      MV      .L1X   B7, A25
  11808CC4  FB407A03                  SUB     .L2    B18, B30, B6
  11808CC8  C348FA02          ||      SUB     .D2    B30, B18, B5
  11808CCC  73DD5302          ||      SUB     .S2X   B30, A20, B4
  11808CD0  F8D2530E          ||      SUB     .L1X   B30, A20, A28
  11808CD4  FB9A0C02                  CMPLT   .L2X   B4, A3, B4
  11808CD8  E3C59F0D          ||      SUB     .S2    B30, B7, B27
  11808CDC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11808CE0  C3C81F0E          ||      SUB     .D2    B7, B30, B28
  11808CE4  06FF              ||      MV      .L1X   B30, A7
  11808CE6  0FC9                      MV      .S2    B18, B6
  11808CE8  F9789802          ||      CMPGT   .L1X   A3, B6, A5
  11808CEC  FABA1004          ||      CMPLT   .L2X   B5, A4, B8
  11808CF0  FB9A0F08                  CMPLT   .L2X   B28, A3, B16
  11808CF4  F88A9B01          ||      CMPLT   .L1    A28, A6, A3
  11808CF8  FB7A9B02                  CMPLT   .L2X   B27, A6, B5
  11808CFC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11808D00  787F9001          ||      AND     .L1X   A3, B4, A3
  11808D04  79BF2002                  AND     .L1X   A5, B8, A4
  11808D08  7BAF4002          ||      AND     .L2    B5, B16, B4
  11808D0C  EEF9              ||      XOR     .S1    A3, 1, A3
  11808D0E  CFA3              ||      MV      .S2    B7, B5
  11808D10  66FA                      XOR     .L1    A4, 1, A4
  11808D12  67FA              ||      XOR     .L2    B4, 1, B4
  11808D14  798F8C01                  AND     .L1    A4, A3, A3
  11808D18  0E8A              ||      MV      .S1    A20, A4
  11808D1A  1876                      AND     .L1X   A3, B4, A1
  11808D1C  402100EB          .fphead n, l, W, BU, nobr, nosat, 1011000b
  11808D20  5AA31802          ||      MVK     .L2    6, B4
  11808D24  20616680            [A1]  BNOP    .S1    loc_11808DEC, 3  ; XREF OUT: 0x11808DEC:loc_11808DEC
  11808D28  D81F1000                  MV      .L1X   B4, A0
  11808D2C  5AE01382            [A1]  SUB     .L2    B4, 1, B4
  11808D30  C672                      MV      .L1X   B5, A3
  11808D32  6E78              ||      SUB     .S1    A0, 1, A0
  11808D34  01400010          ||      DINT
  11808D38  C7D3              ||      MV      .L2X   A7, B6
  11808D3A  97E9              ||      MV      .D2    B19, B7
  11808D3C  001300EA          .fphead n, l, W, BU, nobr, nosat, 1010000b
  11808D40  0732                      MV      .L2X   A4, B1
  11808D42  4F06              ||      MV      .S2    B4, B8
  11808D44  DA1F2408                  MV      .L2X   A9, B16
loc_11808D48:
  ; XREF IN: 0x11808DCC(Code_Near_Jump)
  11808D48  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  11808D4C  E6764802                  LDW     .D2    *B18++(0Ch), B4
  11808D50  00000000                  NOP
  11808D54  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  11808D58  64760C02                  LDW     .D1    *A3++(0Ch), A4
  11808D5C  010028E0          .fphead n, h, W, BU, nobr, nosat, 0000001b
  11808D60  020E1102                  MPYSP   .M2    B8, B4, B4
  11808D64  022E9109                  MPYSP   .M2    B9, B4, B19
  11808D68  00000000                  NOP
  11808D6C  009E2003                  MPYSP   .M1X   A4, B8, A6
  11808D70  009E2402                  MPYSP   .M1X   A4, B9, A4
  11808D74  1A824C02                  ADDSP   .L2    B4, B19, B4
  11808D78  00200000                  NOP            2
  11808D7C  18C21003                  ADDSP   .L1    A6, A4, A6
  11808D80  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808D84  2606                      MVK     .L1    0, A4
  11808D86  22FA                      SET     .S1    A4, 31, 31, A4
  11808D88  18A21802                  ADDSP   .L1    A5, A6, A4
  11808D8C  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808D90  020E9202                  MPYSP   .M2    B16, B4, B5
  11808D94  2706                      MVK     .L2    0, B4
  11808D96  23FA                      SET     .S2    B4, 31, 31, B4
  11808D98  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808D9C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11808DA0  F6579802                  STNDW   .D2    B5:B4, *B6++(10h)
  11808DA4  A6834402                  LDNDW   .D2    *B17(4), B5:B4
  11808DA8  E6764402                  LDW     .D2    *B17++(0Ch), B4
  11808DAC  00400000                  NOP            3
  11808DB0  020E9109                  MPYSP   .M2    B8, B4, B19
  11808DB4  022E1102                  MPYSP   .M2    B9, B4, B4
  11808DB8  00400000                  NOP            3
  11808DBC  1A621202                  ADDSP   .L2    B19, B4, B4
  11808DC0  00400000                  NOP            3
  11808DC4  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808DC8  00200000                  NOP            2
  11808DCC  20507CC0            [A0]  BDEC    .S1    loc_11808D48, A0  ; XREF OUT: 0x11808D48:loc_11808D48
  11808DD0  020E9202                  MPYSP   .M2    B16, B4, B5
  11808DD4  6E2C                      NOP            2
  11808DD6  C783                      MV      .L2    B7, B4
  11808DD8  F6219802                  STNDW   .D2    B5:B4, *-B6(8)
  11808DDC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11808DE0  21A17400                  BNOP    .S1    loc_11808EC8, 5  ; XREF OUT: 0x11808EC8:loc_11808EC8
  11808DE4  C76B              ||      MV      .L2    B7, B19
  11808DE6  46F3              ||      MV      .L1X   B6, A7
  11808DE8  00600010          ||      RINT
loc_11808DEC:
  ; XREF IN: 0x11808D24(Code_Near_Jump)
  11808DEC  670F                      SPLOOPD        7
  11808DEE  6FDA              ||      MVC     .S2    B4, ILC
  11808DF0  DB1F2408          ||      MV      .L2X   A9, B16
  11808DF4  5880D004          ||      ADD     .L1    4, A20, A9
  11808DF8  24972509                  LDNDW   .D1    *A9++(0Ch), A19:A18
  11808DFC  CC0040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  11808E00  01000B00                  SPMASK         L2
  11808E04  5B809808          ||      ADD     .L2    4, B6, B17
  11808E08  64765002          ||      LDW     .D1    *A20++(0Ch), A4
  11808E0C  672C                      SPMASK         1
  11808E0E  06B3              ||      MV      .L1X   B6, A5
  11808E10  A6974502          ||      LDNDW   .D2    *B17++(0Ch), B5:B4
  11808E14  6476D402                  LDW     .D1    *A21++(0Ch), A5
  11808E18  E72C                      SPMASK         3
  11808E1A  8634              ||      MV      .L1X   B9, A1
  11808E1C  C03008E9          .fphead n, h, W, BU, nobr, nosat, 1001000b
  11808E20  DA0FD004          ||      MV      .L2    B20, B9
  11808E24  E72D                      SPMASK         7
  11808E26  C75B              ||      MV      .L2X   A7, B18
  11808E28  59001D08          ||      ADD     .L1    8, A7, A16
  11808E2C  A0919C03          ||      ADD     .S1X   4, B7, A7
  11808E30  25971D09                  LDNDW   .D1    *A7++(0Ch), A19:A18
  11808E34  005E2603          ||      MPYSP   .M1X   A18, B9, A6
  11808E38  022E1103                  MPYSP   .M2    B9, B4, B6
  11808E3C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11808E40  E7761C02                  LDW     .D2    *B7++(0Ch), B4
  11808E44  002E1602          ||      MPYSP   .M1    A17, A5, A4
  11808E48  F3401703                  MVD     .M2    B5, B6
  11808E4C  002E9202          ||      MPYSP   .M1    A17, A4, A5
  11808E50  F0404F09                  MVD     .M1    A19, A18
  11808E54  672C                      SPMASK         1
  11808E56  C615              ||      MV      .L1X   B3, A8
  11808E58  F140CF01          ||      MVD     .M1    A19, A3
  11808E5C  000C08E4          .fphead n, h, W, BU, nobr, nosat, 0100000b
  11808E60  023EC909          ||      MPYSP   .M2X   B9, A18, B19
  11808E64  18929802                  ADDSP   .L1X   A4, B6, A5
  11808E68  039EC402                  MPYSP   .M2X   B4, A17, B5
  11808E6C  18C21402          ||      ADDSP   .L1    A6, A5, A4
  11808E70  00400000                  NOP            3
  11808E74  1B6E9609                  ADDSP   .S2    B19, B5, B19
  11808E78  19429202          ||      ADDSP   .L1    A18, A4, A5
  11808E7C  1AD2140A          ||      ADDSP   .L2X   B6, A5, B20
  11808E80  01000B00                  SPMASK         L2
  11808E84  5AA30004          ||      MVK     .L2    0, B8
  11808E88  8AFFA30A                  SET     .S2    B8, 31, 31, B21
  11808E8C  00000000                  NOP
  11808E90  1B728E02                  ADDSP   .L2X   B19, A3, B5
  11808E94  01BEC002          ||      MPYSP   .M1X   A5, B16, A5
  11808E98  E2825602          ||      XOR     .S2    B20, B21, B4
  11808E9C  020E9202                  MPYSP   .M2    B16, B4, B5
  11808EA0  8AFF2302                  SET     .S2    B8, 31, 31, B4
  11808EA4  A0062002                  MV      .S1    A8, A4
  11808EA8  FBAD1002                  XOR     .L2    B5, B4, B4
  11808EAC  7457C002          ||      STNDW   .D1    A5:A4, *A16++(10h)
  11808EB0  01400304                  SPKERNEL        2,0
  11808EB4  F657C802          ||      STNDW   .D2    B5:B4, *B18++(10h)
  11808EB8  6E0C                      NOP
  11808EBA  0774                      MV      .L2X   A8, B3
  11808EBC  000008E8          .fphead n, h, W, BU, nobr, nosat, 1000000b
  11808EC0  6E6C                      NOP            4
  11808EC2  6E0C                      NOP
  11808EC4  D81FC803                  MV      .L1X   B18, A7
loc_11808EC8:
  ; XREF IN: 0x11808DE0(Code_Near_Jump)
  11808EC8  FBC05F02                  SUB     .L2    B30, B23, B4
  11808ECC  C3C8DF02          ||      SUB     .D2    B23, B30, B5
  11808ED0  B31B              ||      MVK     .S2    56, B7
  11808ED2  721B              ||      MVK     .S1    120, A6
  11808ED4  F8D26B02          ||      SUB     .L1X   B30, A26, A4
  11808ED8  C33EDD08                  ADDAD   .D2    B23, 9, B17
  11808EDC  000320E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11808EE0  FB8A9C0F          ||      CMPLT   .L2    B4, B7, B31
  11808EE4  E155FB02          ||      SUB     .S1X   A26, B30, A5
  11808EE8  73DDE70E          ||      SUB     .S2X   B30, A25, B29
  11808EEC  D80F9801          ||      MV      .L1    A6, A3
  11808EF0  F9D81404                  CMPGT   .L1X   A6, B5, A8
  11808EF4  FAF89002          ||      CMPGT   .L2X   B7, A4, B5
  11808EF8  A1161C02                  MV      .S1X   B7, A4
  11808EFC  F9AA980F          ||      CMPLT   .L1    A5, A6, A31
  11808F00  FBBA0F02          ||      CMPLT   .L2X   B29, A3, B4
  11808F04  C03E6903          ||      ADDAD   .D1    A26, 9, A6
  11808F08  F9D2670F                  SUB     .L1X   B30, A25, A30
  11808F0C  C03EE902          ||      ADDAD   .D1    A26, 9, A5
  11808F10  F9CA9301                  CMPLT   .L1    A30, A4, A3
  11808F14  E1177D02          ||      AND     .S1X   A8, B31, A4
  11808F18  7ABFFC02          ||      AND     .L2X   B5, A31, B5
  11808F1C  D82D1002                  XOR     .L1    1, A4, A4
  11808F20  DB2D1402                  XOR     .L2    1, B5, B4
  11808F24  E3978C02          ||      AND     .S2X   B4, A3, B5
  11808F28  C03EE501          ||      ADDAD   .D1    A25, 9, A3
  11808F2C  7B9F1003                  AND     .L2X   B4, A4, B6
  11808F30  A322140E          ||      XOR     .S2    1, B5, B28
  11808F34  43C00002          ||      MVK     .D2    6, B4
  11808F38  C03E6502          ||      ADDAD   .D1    A25, 9, A4
  11808F3C  7B8F1B00                  AND     .L2    B28, B6, B0
  11808F40  C23EDD02          ||      ADDAD   .D2    B23, 9, B5
  11808F44  21A16820            [B0]  BNOP    .S1    loc_11809010, 5  ; XREF OUT: 0x11809010:loc_11809010
  11808F48  4612              ||      MV      .L1X   B4, A0
  11808F4A  4662                      MV      .L1    A4, A3
  11808F4C  A1F11300          ||      ADD     .S1X   -1, B4, A0
  11808F50  01400010          ||      DINT
  11808F54  DB1F5804          ||      MV      .L2X   A22, B8
  11808F58  D72A              ||      MV      .D2    B5, B17
  11808F5A  C7D3                      MV      .L2X   A7, B6
  11808F5C  202080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11808F60  A206CC03          ||      MV      .S2    B19, B7
  11808F64  DA1FE004                  MV      .L2X   A24, B9
  11808F68  DA1F1809                  MV      .L2X   A6, B18
loc_11808F6C:
  ; XREF IN: 0x11808FEC(Code_Near_Jump)
  11808F6C  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  11808F70  E6764802                  LDW     .D2    *B18++(0Ch), B4
  11808F74  00000000                  NOP
  11808F78  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  11808F7C  64760C02                  LDW     .D1    *A3++(0Ch), A4
  11808F80  020E1102                  MPYSP   .M2    B8, B4, B4
  11808F84  022E9109                  MPYSP   .M2    B9, B4, B19
  11808F88  00000000                  NOP
  11808F8C  009E2003                  MPYSP   .M1X   A4, B8, A6
  11808F90  009E2402                  MPYSP   .M1X   A4, B9, A4
  11808F94  1A824C02                  ADDSP   .L2    B4, B19, B4
  11808F98  00200000                  NOP            2
  11808F9C  18C21003                  ADDSP   .L1    A6, A4, A6
  11808FA0  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808FA4  2606                      MVK     .L1    0, A4
  11808FA6  22FA                      SET     .S1    A4, 31, 31, A4
  11808FA8  18A21802                  ADDSP   .L1    A5, A6, A4
  11808FAC  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808FB0  020E9202                  MPYSP   .M2    B16, B4, B5
  11808FB4  2706                      MVK     .L2    0, B4
  11808FB6  23FA                      SET     .S2    B4, 31, 31, B4
  11808FB8  FA9D1002                  XOR     .L2X   B4, A4, B4
  11808FBC  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11808FC0  F6579802                  STNDW   .D2    B5:B4, *B6++(10h)
  11808FC4  A6834402                  LDNDW   .D2    *B17(4), B5:B4
  11808FC8  E6764402                  LDW     .D2    *B17++(0Ch), B4
  11808FCC  00400000                  NOP            3
  11808FD0  020E9109                  MPYSP   .M2    B8, B4, B19
  11808FD4  022E1102                  MPYSP   .M2    B9, B4, B4
  11808FD8  00400000                  NOP            3
  11808FDC  1A621202                  ADDSP   .L2    B19, B4, B4
  11808FE0  00400000                  NOP            3
  11808FE4  1AA21002                  ADDSP   .L2    B5, B4, B4
  11808FE8  00200000                  NOP            2
  11808FEC  20707CC0            [A0]  BDEC    .S1    loc_11808F6C, A0  ; XREF OUT: 0x11808F6C:loc_11808F6C
  11808FF0  020E9202                  MPYSP   .M2    B16, B4, B5
  11808FF4  6E2C                      NOP            2
  11808FF6  C783                      MV      .L2    B7, B4
  11808FF8  F6219802                  STNDW   .D2    B5:B4, *-B6(8)
  11808FFC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11809000  21816600                  BNOP    .S1    loc_118090CC, 4  ; XREF OUT: 0x118090CC:loc_118090CC
  11809004  C76B              ||      MV      .L2    B7, B19
  11809006  46F3              ||      MV      .L1X   B6, A7
  11809008  00600010          ||      RINT
  1180900C  D81FC004                  MV      .L1X   B16, A9
loc_11809010:
  ; XREF IN: 0x11808F44(Code_Near_Jump)
  11809010  DB1F5804                  MV      .L2X   A22, B8
  11809014  97E9              ||      MV      .D2    B19, B7
  11809016  00EC              ||      ADD     .L1    -1, A0, A0
  11809018  00400010          ||      DINT
  1180901C  0C0C40E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11809020  DA1F1C03                  MV      .L2X   A7, B6
  11809024  DA1FE004                  MV      .L2X   A24, B9
  11809028  DA1F1409                  MV      .L2X   A5, B18
loc_1180902C:
  ; XREF IN: 0x118090AC(Code_Near_Jump)
  1180902C  A6834802                  LDNDW   .D2    *B18(4), B5:B4
  11809030  E6764802                  LDW     .D2    *B18++(0Ch), B4
  11809034  00000000                  NOP
  11809038  24830C02                  LDNDW   .D1    *A3(4), A5:A4
  1180903C  64760C02                  LDW     .D1    *A3++(0Ch), A4
  11809040  020E1102                  MPYSP   .M2    B8, B4, B4
  11809044  022E9109                  MPYSP   .M2    B9, B4, B19
  11809048  00000000                  NOP
  1180904C  009E2003                  MPYSP   .M1X   A4, B8, A6
  11809050  009E2402                  MPYSP   .M1X   A4, B9, A4
  11809054  1A824C02                  ADDSP   .L2    B4, B19, B4
  11809058  00200000                  NOP            2
  1180905C  18C21003                  ADDSP   .L1    A6, A4, A6
  11809060  1AA21002                  ADDSP   .L2    B5, B4, B4
  11809064  2606                      MVK     .L1    0, A4
  11809066  22FA                      SET     .S1    A4, 31, 31, A4
  11809068  18A21802                  ADDSP   .L1    A5, A6, A4
  1180906C  FA9D1002                  XOR     .L2X   B4, A4, B4
  11809070  020E9202                  MPYSP   .M2    B16, B4, B5
  11809074  2706                      MVK     .L2    0, B4
  11809076  23FA                      SET     .S2    B4, 31, 31, B4
  11809078  FA9D1002                  XOR     .L2X   B4, A4, B4
  1180907C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  11809080  F6579802                  STNDW   .D2    B5:B4, *B6++(10h)
  11809084  A6834402                  LDNDW   .D2    *B17(4), B5:B4
  11809088  E6764402                  LDW     .D2    *B17++(0Ch), B4
  1180908C  00400000                  NOP            3
  11809090  020E9109                  MPYSP   .M2    B8, B4, B19
  11809094  022E1102                  MPYSP   .M2    B9, B4, B4
  11809098  00400000                  NOP            3
  1180909C  1A621202                  ADDSP   .L2    B19, B4, B4
  118090A0  00400000                  NOP            3
  118090A4  1AA21002                  ADDSP   .L2    B5, B4, B4
  118090A8  00200000                  NOP            2
  118090AC  20707CC0            [A0]  BDEC    .S1    loc_1180902C, A0  ; XREF OUT: 0x1180902C:loc_1180902C
  118090B0  020E9202                  MPYSP   .M2    B16, B4, B5
  118090B4  6E2C                      NOP            2
  118090B6  C783                      MV      .L2    B7, B4
  118090B8  F6219802                  STNDW   .D2    B5:B4, *-B6(8)
  118090BC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118090C0  D81FC004                  MV      .L1X   B16, A9
  118090C4  C76B                      MV      .L2    B7, B19
  118090C6  46F3              ||      MV      .L1X   B6, A7
  118090C8  00600010          ||      RINT
loc_118090CC:
  ; XREF IN: 0x11809000(Code_Near_Jump)
  118090CC  288C9601                  MVK     .S1    2D18h, A3
  118090D0  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822D18:flt_11822D18
  118090D4  64230C02                  LDDW    .D1    *A3(8), A5:A4
  118090D8  66030C02                  LDDW    .D1    *A3, B5:B4
  118090DC  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118090E0  5A003D03                  ADD     .L2    8, B15, B6
  118090E4  6E2C                      NOP            2
  118090E6  4521                      STDW    .D2    A5:A4, *B6(8)
  118090E8  C6031802                  STDW    .D2    B5:B4, *B6
  118090EC  2AAC1603                  MVK     .S2    2D58h, B6
  118090F0  6AC10803                  MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11822D58:flt_11822D58
  118090F4  4D31                      LDDW    .D2    *B6(8), B5:B4
  118090F6  6D11                      LDDW    .D2    *B6, B7:B6
  118090F8  42093F04                  ADD     .D2    B15, 18h, B8
  118090FC  000044E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100010b
  11809100  00200000                  NOP            2
  11809104  C6232002                  STDW    .D2    B5:B4, *B8(8)
  11809108  C6032003                  STDW    .D2    B7:B6, *B8
  1180910C  28DC9601                  MVK     .S1    2DB8h, A3
  11809110  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822DB8:flt_11822DB8
  11809114  64230C02                  LDDW    .D1    *A3(8), A5:A4
  11809118  64030C08                  LDDW    .D1    *A3, A17:A16
  1180911C  FC0A801F                  ADDAW   .D1X   B15, 0Ah, A31
  11809120  00200000                  NOP            2
  11809124  44237C02                  STDW    .D1    A5:A4, *A31(8)
  11809128  44037C08                  STDW    .D1    A17:A16, *A31
  1180912C  28F49601                  MVK     .S1    2DE8h, A3
  11809130  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822DE8:flt_11822DE8
  11809134  64030C02                  LDDW    .D1    *A3, A5:A4
  11809138  64230C08                  LDDW    .D1    *A3(8), A17:A16
  1180913C  FC0E001F                  ADDAW   .D1X   B15, 0Eh, A30
  11809140  00200000                  NOP            2
  11809144  44037802                  STDW    .D1    A5:A4, *A30
  11809148  44237808                  STDW    .D1    A17:A16, *A30(8)
  1180914C  00EEDE01                  MPYSP   .M1    A23, A23, A3
  11809150  E6633C02                  LDDW    .D2    *B15(18h), B5:B4
  11809154  E6833C03                  LDDW    .D2    *B15(20h), B7:B6
  11809158  5AA3800F                  MVK     .L2    0, B31
  1180915C  00EE0E02                  MPYSP   .M1    A23, A3, A4
  11809160  00200000                  NOP            2
  11809164  007E1403                  MPYSP   .M1X   A3, B5, A6
  11809168  009E9002                  MPYSP   .M1X   A4, B4, A5
  1180916C  00FE9A0E                  MPYSP   .M1X   A23, B6, A29
  11809170  8AFF7F02                  SET     .S2    B31, 31, 31, B4
  11809174  00000000                  NOP
  11809178  18C29402                  ADDSP   .L1    A6, A5, A5
  1180917C  00400000                  NOP            3
  11809180  18A29702                  ADDSP   .L1    A29, A5, A5
  11809184  00600000                  NOP            4
  11809188  1AF29402                  ADDSP   .L2X   B7, A5, B5
  1180918C  00400000                  NOP            3
  11809190  FAAD1002                  XOR     .L2    B5, B4, B4
  11809194  76361C02                  STW     .D1    B4, *A7++(4)
  11809198  E6233C03                  LDDW    .D2    *B15(8), B7:B6
  1180919C  E6433C02                  LDDW    .D2    *B15(10h), B5:B4
  118091A0  A606                      MVK     .L1    0, A5
  118091A2  A2FA                      SET     .S1    A5, 31, 31, A5
  118091A4  F82D9502                  XOR     .L1    A9, A5, A5
  118091A8  02FE8C03                  MPYSP   .M2X   B7, A3, B7
  118091AC  02DE1003                  MPYSP   .M2X   B6, A4, B6
  118091B0  029E5C02                  MPYSP   .M2X   B4, A23, B4
  118091B4  00200000                  NOP            2
  118091B8  1AE21803                  ADDSP   .L2    B7, B6, B6
  118091BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118091C0  00400000                  NOP            3
  118091C4  1A821802                  ADDSP   .L2    B4, B6, B4
  118091C8  00400000                  NOP            3
  118091CC  1AA21002                  ADDSP   .L2    B5, B4, B4
  118091D0  00600000                  NOP            4
  118091D4  00BE1003                  MPYSP   .M1X   A5, B4, A6
  118091D8  6E4C                      NOP            3
  118091DA  E40D                      STW     .D1    A6, *A7++(4)
  118091DC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118091E0  87E9                      MV      .L2    B19, B7
  118091E2  F41D                      STW     .D1    B7, *A7++(4)
  118091E4  18A21403                  ADDSP   .L1    A5, A5, A6
  118091E8  6E4C                      NOP            3
  118091EA  E40D                      STW     .D1    A6, *A7++(4)
  118091EC  E6E33C02                  LDDW    .D2    *B15(38h), B5:B4
  118091F0  58A3000E                  MVK     .L1    0, A28
  118091F4  00400000                  NOP            3
  118091F8  029E1004                  MPYSP   .M2X   B4, A4, B8
  118091FC  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11809200  03BE0C03                  MPYSP   .M2X   B5, A3, B6
  11809204  E6033D02          ||      LDDW    .D2    *B15(40h), B5:B4
  11809208  00400000                  NOP            3
  1180920C  1AC22003                  ADDSP   .L2    B6, B8, B6
  11809210  00FE1203                  MPYSP   .M1X   A23, B4, A6
  11809214  00400000                  NOP            3
  11809218  18D21803                  ADDSP   .L1X   A6, B6, A6
  1180921C  00400000                  NOP            3
  11809220  18D21404                  ADDSP   .L1X   A6, B5, A8
  11809224  88FF7303                  SET     .S1    A28, 31, 31, A6
  11809228  00200000                  NOP            2
  1180922C  F80D1903                  XOR     .L1    A8, A6, A6
  11809230  74361C03                  STW     .D1    A6, *A7++(4)
  11809234  E6A33C02                  LDDW    .D2    *B15(28h), B5:B4
  11809238  E6C33C04                  LDDW    .D2    *B15(30h), B9:B8
  1180923C  00400000                  NOP            3
  11809240  007E9401                  MPYSP   .M1X   A3, B5, A3
  11809244  029E9002                  MPYSP   .M2X   B4, A4, B5
  11809248  021E5D02                  MPYSP   .M2X   B8, A23, B4
  1180924C  00200000                  NOP            2
  11809250  1AB28C02                  ADDSP   .L2X   B5, A3, B5
  11809254  00400000                  NOP            3
  11809258  1A821402                  ADDSP   .L2    B4, B5, B4
  1180925C  00400000                  NOP            3
  11809260  1A221102                  ADDSP   .L2    B9, B4, B4
  11809264  00600000                  NOP            4
  11809268  00BE9001                  MPYSP   .M1X   A5, B4, A3
  1180926C  6E4C                      NOP            3
  1180926E  B40D                      STW     .D1    A3, *A7++(4)
  11809270  76369C03                  STW     .D1    B7, *A7++(4)
  11809274  1822A501                  ADDSP   .L1    A9, A9, A3
  11809278  6E4C                      NOP            3
  1180927A  B401                      STW     .D1    A3, *A7
  1180927C  000000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11809280  26CE                      MVK     .L1    14, A4
  11809282  27CE              ||      MVK     .L2    14, B4
  11809284  A091D801          ||      ADD     .S1X   4, B22, A3
  11809288  54020C02                  STH     .D1    A4, *A3
loc_1180928C:
  ; XREF IN: 0x118085C0(Code_Near_Jump), 0x11808B58(Code_Near_Jump)
  1180928C  F662BE00                  STW     .D2    B1, *B15(4Ch)
  11809290  F6423E0F                  STW     .D2    B30, *B15(48h)
  11809294  DE280002                  STH     .D2    B4, *B15(50h)
  11809298  104BEE0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180929C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118092A0  28883705                  MVK     .S1    6F10h, A10
  118092A4  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816F10:unk_11816F10
  118092A8  D80F2802                  MV      .L1    A10, A4
  118092AC  62018501                  ADDKPC  .S2    loc_118092B4, B3, 0  ; XREF OUT: 0x118092B4:loc_118092B4
  118092B0  FE120012                  ADDAW   .D2    B15, 12h, B4
loc_118092B4:
  ; XREF IN: 0x118092AC(Code_Near_Jump)
  118092B4  4402A801                  LDH     .D1    *A10, A3
  118092B8  2A120003                  MVK     .S2    24h, B6
  118092BC  7AD02803                  ADD     .L2X   B6, A10, B6
  118092C0  A706                      MVK     .L2    0, B5
  118092C2  2706                      MVK     .L2    0, B4
  118092C4  A611                      CMPLT   .L1    0, A3, A0
  118092C6  CE81              ||      MV      .S1    A3, A4
  118092C8  212116D0            [!A0] BNOP    .S1    loc_118092EC, 1  ; XREF OUT: 0x118092EC:loc_118092EC
  118092CC  E40298C1          ||[A0]  LDW     .D2    *B6, A3
  118092D0  A21390C6            [A0]  MVC     .S2    A4, ILC
  118092D4  D81F94C2            [A0]  MV      .L1X   B5, A5
  118092D8  6E2C                      NOP            2
  118092DA  6E0C              ||      NOP
  118092DC  041060E8          .fphead n, l, W, BU, nobr, nosat, 1000011b
  118092E0  660C                      SPLOOP         1
  118092E2  4692              ||      MV      .L1X   B4, A4
  118092E4  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  118092E8  00400308                  SPKERNEL        1,0
loc_118092EC:
  ; XREF IN: 0x118092C8(Code_Near_Jump)
  118092EC  E4D23E05                  LDW     .D2    *++B15(58h), A10
  118092F0  F771                      LDW     .D2    *++B15(8), B3
  118092F2  6E4C                      NOP            3
  118092F4  7775                      LDW     .D2    *++B15(8), B10
  118092F6  EFA1                      BNOP    .S2    B3, 5
