; ============================================================================
; Function: sub_11802094
; Address:  0x11802094 - 0x118023CC (size=824 bytes, chunks=1)
; Callees (6):
;   -> 0x11815D80 (sub_11815D80) [Code_Near_Call]
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x11801B14 (sub_11801B14) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11801DEC (sub_11801DEC) [Code_Near_Call]
; ============================================================================

sub_11802094:
  ; XREF IN: 0x11807270(Data_Offset), 0x11807314(Data_Offset), 0x11807324(Data_Offset)
  11802094  7736                      STW     .D2    B12, *B15--(8)
  11802096  7795                      STDW    .D2    B11:B10, *B15--(8)
  11802098  F731                      STW     .D2    B3, *B15--(8)
  1180209A  7727                      STW     .D2    A14, *B15--(8)
  1180209C  0000E0ED          .fphead n, l, W, BU, nobr, nosat, 1101111b
  118020A0  7786                      STDW    .D2    A13:A12, *B15--(8)
  118020A2  7785                      STDW    .D2    A11:A10, *B15--(8)
  118020A4  C209BE07                  SUB     .D2    B15, 16, B15
  118020A8  6E2C0100                  LDW     .D2    *B14(4B0h), B0  ; XREF OUT: 0x1182D9B8:dword_1182D9B8
  118020AC  46B6                      MV      .L1X   B4, A13
  118020AE  4667                      MV      .L1    A6, A11
  118020B0  4767                      MV      .L2    B6, B11
  118020B2  6E0C                      NOP
  118020B4  110A0020            [B0]  B       .S1    loc_118020F0  ; XREF OUT: 0x118020F0:loc_118020F0
  118020B8  5AA30432          ||[!B0] MVK     .L2    1, B4
  118020BC  000020E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  118020C0  7E2C0132            [!B0] STW     .D2    B4, *B14(4B0h)  ; XREF OUT: 0x1182D9B8:dword_1182D9B8
  118020C4  6E2D0120            [B0]  LDW     .D2    *B14(4B4h), B0  ; XREF OUT: 0x1182D9BC:dword_1182D9BC
  118020C8  00400000                  NOP            3
  118020CC  10982700                  B       .S1    sub_11815D80  ; XREF OUT: 0x11815D80:sub_11815D80
  118020D0  2AE00103                  MVK     .S2    3C0h, B6
  118020D4  6AC00803                  MVKH    .S2    11800000h, B6  ; XREF OUT: 0x118003C0:sub_118003C0
  118020D8  28A04E02                  MVK     .S1    0FFFF9D40h, A4
  118020DC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819D40:unk_11819D40
  118020E0  63018201                  ADDKPC  .S2    loc_118020E8, B3, 0  ; XREF OUT: 0x118020E8:loc_118020E8
  118020E4  320B              ||      MVK     .S1    40, A6
  118020E6  2786              ||      MVK     .L2    4, B4
loc_118020E8:
  ; XREF IN: 0x118020E0(Code_Near_Jump)
  118020E8  6E2D0100                  LDW     .D2    *B14(4B4h), B0  ; XREF OUT: 0x1182D9BC:dword_1182D9BC
  118020EC  00400000                  NOP            3
loc_118020F0:
  ; XREF IN: 0x118020B4(Code_Near_Jump)
  118020F0  6E0C                      NOP
  118020F2  67EA                [!B0] MVK     .L2    1, B4
  118020F4  20811820          ||[B0]  BNOP    .S1    loc_11802110, 4  ; XREF OUT: 0x11802110:loc_11802110
  118020F8  7E2D0132            [!B0] STW     .D2    B4, *B14(4B4h)  ; XREF OUT: 0x1182D9BC:dword_1182D9BC
  118020FC  040240E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  11802100  1058FC0F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  11802104  28F04E02                  MVK     .S1    0FFFF9DE0h, A4
  11802108  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819DE0:unk_11819DE0
  1180210C  62418401                  ADDKPC  .S2    loc_11802110, B3, 2  ; XREF OUT: 0x11802110:loc_11802110
loc_11802110:
  ; XREF IN: 0x118020F4(Code_Near_Jump), 0x1180210C(Code_Near_Jump)
  11802110  2808B001                  MVK     .S1    6010h, A3
  11802114  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816010:unk_11816010
  11802118  64028C01                  LDW     .D1    *A3, A3
  1180211C  AA070002                  MVK     .S2    0Fh, B4
  11802120  EA7F0002                  MVKH    .S2    0FF0000h, B4
  11802124  00200000                  NOP            2
  11802128  7A9F0C05                  AND     .L2X   B4, A3, B10
  1180212C  6E2A0102                  LDW     .D2    *B14(4A8h), B4  ; XREF OUT: 0x1182D9B0:dword_1182D9B0
  11802130  7A8A2800                  CMPEQ   .L2    B4, B10, B0
  11802134  23811C20            [B0]  BNOP    .S2    loc_11802158, 4  ; XREF OUT: 0x11802158:loc_11802158
  11802138  28F04E26          ||[B0]  MVK     .S1    0FFFF9DE0h, A12
  1180213C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11802140  E8C00826            [B0]  MVKH    .S1    11810000h, A12  ; XREF OUT: 0x11819DE0:unk_11819DE0
  11802144  903AFF0F                  B       .S1    sub_11801B14  ; XREF OUT: 0x11801B14:sub_11801B14
  11802148  62818301                  ADDKPC  .S2    loc_1180214C, B3, 4  ; XREF OUT: 0x1180214C:loc_1180214C
loc_1180214C:
  ; XREF IN: 0x11802148(Code_Near_Jump)
  1180214C  28F04E06                  MVK     .S1    0FFFF9DE0h, A12
  11802150  E9C00806                  MVKH    .S1    11810000h, A12  ; XREF OUT: 0x11819DE0:unk_11819DE0
  11802154  7E2A0105          ||      STW     .D2    B10, *B14(4A8h)  ; XREF OUT: 0x1182D9B0:dword_1182D9B0
loc_11802158:
  ; XREF IN: 0x11802134(Code_Near_Jump)
  11802158  2EAC0402                  LDB     .D2    *B14(4ACh), B4  ; XREF OUT: 0x1182D9B4:byte_1182D9B4
  1180215C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11802160  FA6F1100                  OR      .L2    B11, B4, B0
  11802164  20A16030            [!B0] BNOP    .S1    loc_11802220, 5  ; XREF OUT: 0x11802220:loc_11802220
  11802168  28844E02                  MVK     .S1    0FFFF9D08h, A4
  1180216C  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11819D08:unk_11819D08
  11802170  3C02                      LDH     .D1    *A4, A3
  11802172  3383                      MVK     .S2    36, B6
  11802174  61D2                      ADD     .L2X   B6, A4, B6
  11802176  A706                      MVK     .L2    0, B5
  11802178  2706                      MVK     .L2    0, B4
  1180217A  A611                      CMPLT   .L1    0, A3, A0
  1180217C  002003EE          .fphead n, l, W, HU, nobr, nosat, 1110000b
  11802180  CE81              ||      MV      .S1    A3, A4
  11802182  7A24                [!A0] BNOP    .S1    loc_118021A2, 1  ; XREF OUT: 0x118021A2:loc_118021A2
  11802184  E40298C1          ||[A0]  LDW     .D2    *B6, A3
  11802188  A21390C6            [A0]  MVC     .S2    A4, ILC
  1180218C  D81F94C2            [A0]  MV      .L1X   B5, A5
  11802190  6E2C                      NOP            2
  11802192  660C                      SPLOOP         1
  11802194  D81F1002          ||      MV      .L1X   B4, A4
  11802198  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180219C  028220E2          .fphead n, l, W, BU, br, nosat, 0010001b
  118021A0  671C                      SPKERNEL        1,0
loc_118021A2:
  ; XREF IN: 0x11802182(Code_Near_Jump)
  118021A2  2706                      MVK     .L2    0, B4
  118021A4  3EAC0402                  STB     .D2    B4, *B14(4ACh)  ; XREF OUT: 0x1182D9B4:byte_1182D9B4
  118021A8  295DED01                  MVK     .S1    0FFFFDABAh, A3
  118021AC  43C08005          ||      MVK     .D2    6, B11
  118021B0  2BAC4D05          ||      MVK     .S2    0FFFF9B58h, B10
  118021B4  5AA31002          ||      MVK     .L2    4, B4
  118021B8  69659F01                  MVKH    .S1    3ECA0000h, A3
  118021BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118021C0  EAC00805          ||      MVKH    .S2    11810000h, B10  ; XREF OUT: 0x11819B58:unk_11819B58
  118021C4  29A04E05                  MVK     .S1    0FFFF9D40h, A10
  118021C8  46D6              ||      MV      .L1X   B4, A14
  118021CA  C795                      MV      .L2X   A3, B12
  118021CC  E8C00805          ||      MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11819D40:unk_11819D40
loc_118021D0:
  ; XREF IN: 0x11802200(Code_Near_Jump)
  118021D0  F6223C05                  STW     .D2    B10, *B15(4)
  118021D4  F6423C06                  STW     .D2    B12, *B15(8)
  118021D8  D6C2BC05                  STH     .D2    B11, *B15(0Ch)
  118021DC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118021E0  105FFC0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  118021E4  62618401                  ADDKPC  .S2    loc_118021F0, B3, 3  ; XREF OUT: 0x118021F0:loc_118021F0
  118021E8  D90F2802                  MV      .L1    A10, A4
  118021EC  5A803C02          ||      ADD     .L2    4, B15, B4
loc_118021F0:
  ; XREF IN: 0x118021E4(Code_Near_Jump)
  118021F0  59E03B00                  SUB     .L1    A14, 1, A0
  118021F4  51140005          ||      ADDK    .S1    40, A10
  118021F8  53300005          ||      ADDK    .S2    96, B10
  118021FC  C0293807          ||      SUB     .D1    A14, 1, A14
  11802200  20A1F4CF            [A0]  BNOP    .S1    loc_118021D0, 5  ; XREF OUT: 0x118021D0:loc_118021D0
  11802204  105BFC0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11802208  2A7C4E02                  MVK     .S2    0FFFF9CF8h, B4
  1180220C  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11819CF8:off_11819CF8
  11802210  62218801                  ADDKPC  .S2    loc_11802220, B3, 1  ; XREF OUT: 0x11802220:loc_11802220
  11802214  D90F3002                  MV      .L1    A12, A4
  11802218  01000000          ||      NOP
  1180221C  00000000          ||      NOP
loc_11802220:
  ; XREF IN: 0x11802164(Code_Near_Jump), 0x11802210(Code_Near_Jump)
  11802220  2904CF08                  MVK     .S1    0FFFF9E08h, A17
  11802224  1312              ||      MVK     .S2    16, B4
  11802226  A784              ||      MVK     .L2    4, B1
  11802228  D80F3409          ||      MV      .L1    A13, A18
  1180222C  E9C08808                  MVKH    .S1    11810000h, A17  ; XREF OUT: 0x11819E08:unk_11819E08
  11802230  2B984E04          ||      MVK     .S2    0FFFF9D30h, B8
  11802234  DA0F0401          ||      MV      .L2    B1, B2
  11802238  F9A0C501                  SUB     .L1    A13, A17, A3
  1180223C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11802240  C1A84502          ||      SUB     .D1    A17, A13, A4
  11802244  29A04E0A          ||      MVK     .S1    0FFFF9D40h, A20
  11802248  EAC00804          ||      MVKH    .S2    11810000h, B8  ; XREF OUT: 0x11819D30:unk_11819D30
  1180224C  F99A1002                  CMPLT   .L1X   A4, B4, A4
  11802250  E9C0080A          ||      MVKH    .S1    11810000h, A20  ; XREF OUT: 0x11819D40:unk_11819D40
  11802254  DB0FA003          ||      MV      .L2    B8, B7
  11802258  D6A8              ||      MV      .D1    A1, A21
  1180225A  C6C8                      MV      .L1    A1, A22
  1180225C  002008E8          .fphead n, h, W, BU, nobr, nosat, 1000000b
  11802260  FB980C02          ||      CMPGT   .L2X   B4, A3, B4
  11802264  A006D009          ||      MV      .S1    A20, A19
  11802268  7A9F1000                  AND     .L2X   B4, A4, B0
  1180226C  20A12A30            [!B0] BNOP    .S1    loc_118022B4, 5  ; XREF OUT: 0x118022B4:loc_118022B4
loc_11802270:
  ; XREF IN: 0x118022A8(Code_Near_Jump)
  11802270  6536C801                  LDW     .D1    *A18++(4), A3
  11802274  E6362002          ||      LDW     .D2    *B8++(4), B4
  11802278  068A                      MV      .L1    A20, A4
  1180227A  6E0C                      NOP
  1180227C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11802280  90B5FC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11802284  62018401                  ADDKPC  .S2    loc_11802290, B3, 0  ; XREF OUT: 0x11802290:loc_11802290
  11802288  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180228C  00400000                  NOP            3
loc_11802290:
  ; XREF IN: 0x11802284(Code_Near_Jump)
  11802290  93B5FC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  11802294  4792              ||      MV      .L2X   A4, B4
  11802296  0686              ||      MV      .L1    A12, A4
  11802298  74365802                  STW     .D1    A4, *A22++(4)
  1180229C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  118022A0  5114000A                  ADDK    .S1    40, A20
  118022A4  5AE00B01          ||      SUB     .L2    B2, 1, B2
  118022A8  10FAFF6F            [B2]  B       .S1    loc_11802270  ; XREF OUT: 0x11802270:loc_11802270
  118022AC  20812870            [!B2] BNOP    .S1    loc_118022F0, 4  ; XREF OUT: 0x118022F0:loc_118022F0
  118022B0  00000000                  NOP
loc_118022B4:
  ; XREF IN: 0x1180226C(Code_Near_Jump), 0x118022EC(Code_Near_Jump)
  118022B4  6536B401                  LDW     .D1    *A13++(4), A3
  118022B8  CD1D              ||      LDW     .D2    *B7++(4), B4
  118022BA  8689                      MV      .L1    A19, A4
  118022BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118022C0  00000000                  NOP
  118022C4  90ADFC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  118022C8  62018501                  ADDKPC  .S2    loc_118022D4, B3, 0  ; XREF OUT: 0x118022D4:loc_118022D4
  118022CC  029E0C02                  MPYSP   .M2X   B4, A3, B4
  118022D0  00400000                  NOP            3
loc_118022D4:
  ; XREF IN: 0x118022C8(Code_Near_Jump)
  118022D4  93ADFC1F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  118022D8  4792              ||      MV      .L2X   A4, B4
  118022DA  0686              ||      MV      .L1    A12, A4
  118022DC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118022E0  74365402                  STW     .D1    A4, *A21++(4)
  118022E4  5BE08700                  SUB     .L2    B1, 1, B1
  118022E8  50148009          ||      ADDK    .S1    40, A19
  118022EC  20A1F54F            [B1]  BNOP    .S1    loc_118022B4, 5  ; XREF OUT: 0x118022B4:loc_118022B4
loc_118022F0:
  ; XREF IN: 0x118022AC(Code_Near_Jump)
  118022F0  9061FF0F                  B       .S1    sub_11801DEC  ; XREF OUT: 0x11801DEC:sub_11801DEC
  118022F4  280C4F05                  MVK     .S1    0FFFF9E18h, A10
  118022F8  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11819E18:unk_11819E18
  118022FC  62018901                  ADDKPC  .S2    loc_11802304, B3, 0  ; XREF OUT: 0x11802304:loc_11802304
  11802300  0795                      MV      .L2X   A10, B4
  11802302  8688                      MV      .L1    A17, A4
loc_11802304:
  ; XREF IN: 0x118022FC(Code_Near_Jump)
  11802304  2B080002                  MVK     .S2    10h, B4
  11802308  F9402D02          ||      SUB     .L1    A10, A11, A4
  1180230C  E165A901          ||      SUB     .S1    A11, A10, A3
  11802310  40800001          ||      MVK     .D1    4, A2
  11802314  2B84CE02                  MVK     .S2    0FFFF9D08h, B5
  11802318  F1082809          ||      MV      .D1    A10, A18
  1180231C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11802320  D90F8800          ||      MV      .L1    A2, A1
  11802324  0E25              ||      MV      .S1    A10, A1
  11802326  8EA5                      MV      .S1    A11, A5
  11802328  EBC08802          ||      MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11819D08:unk_11819D08
  1180232C  F87A9001          ||      CMPLT   .L1X   A3, B4, A3
  11802330  FA981002                  CMPGT   .L2X   B4, A4, B4
  11802334  7B9F0C00                  AND     .L2X   B4, A3, B0
  11802338  8692              ||      MV      .L1X   B5, A4
  1180233A  8672                      MV      .L1X   B5, A3
  1180233C  082048E8          .fphead n, h, W, BU, nobr, nosat, 1000010b
  11802340  20A12030          ||[!B0] BNOP    .S1    loc_11802380, 5  ; XREF OUT: 0x11802380:loc_11802380
loc_11802344:
  ; XREF IN: 0x11802374(Code_Near_Jump)
  11802344  6436C801                  LDW     .D1    *A18++(4), A3
  11802348  6EE90002                  LDW     .D2    *B14(3A4h), B4  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  1180234C  068A                      MV      .L1    A20, A4
  1180234E  6E2C                      NOP            2
  11802350  18628C01                  ADDSP   .L1    A3, A3, A3
  11802354  00200000                  NOP            2
  11802358  909DFC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180235C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11802360  62018301                  ADDKPC  .S2    loc_1180236C, B3, 0  ; XREF OUT: 0x1180236C:loc_1180236C
  11802364  029E0C02                  MPYSP   .M2X   B4, A3, B4
  11802368  00400000                  NOP            3
loc_1180236C:
  ; XREF IN: 0x11802360(Code_Near_Jump)
  1180236C  74365402                  STW     .D1    A4, *A21++(4)
  11802370  58E00B01                  SUB     .L1    A2, 1, A2
  11802374  90FCFFAF            [A2]  B       .S1    loc_11802344  ; XREF OUT: 0x11802344:loc_11802344
  11802378  208115B0            [!A2] BNOP    .S1    loc_118023B4, 4  ; XREF OUT: 0x118023B4:loc_118023B4
  1180237C  00000000                  NOP
loc_11802380:
  ; XREF IN: 0x11802340(Code_Near_Jump), 0x118023B0(Code_Near_Jump)
  11802380  6436C401                  LDW     .D1    *A17++(4), A3
  11802384  6EE90002                  LDW     .D2    *B14(3A4h), B4  ; XREF OUT: 0x1182D8AC:dword_1182D8AC
  11802388  8689                      MV      .L1    A19, A4
  1180238A  6E2C                      NOP            2
  1180238C  18628C01                  ADDSP   .L1    A3, A3, A3
  11802390  00200000                  NOP            2
  11802394  9095FC0F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  11802398  62018A01                  ADDKPC  .S2    loc_118023A8, B3, 0  ; XREF OUT: 0x118023A8:loc_118023A8
  1180239C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118023A0  029E0C02                  MPYSP   .M2X   B4, A3, B4
  118023A4  00400000                  NOP            3
loc_118023A8:
  ; XREF IN: 0x11802398(Code_Near_Jump)
  118023A8  74362C02                  STW     .D1    A4, *A11++(4)
  118023AC  58E08700                  SUB     .L1    A1, 1, A1
  118023B0  20A1F08F            [A1]  BNOP    .S1    loc_11802380, 5  ; XREF OUT: 0x11802380:loc_11802380
loc_118023B4:
  ; XREF IN: 0x11802378(Code_Near_Jump)
  118023B4  52088007                  ADDK    .S2    16, B15
  118023B8  77C5                      LDDW    .D2    *++B15(8), A11:A10
  118023BA  77C6                      LDDW    .D2    *++B15(8), A13:A12
  118023BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118023C0  7767                      LDW     .D2    *++B15(8), A14
  118023C2  F771                      LDW     .D2    *++B15(8), B3
  118023C4  77D5                      LDDW    .D2    *++B15(8), B11:B10
  118023C6  7776                      LDW     .D2    *++B15(8), B12
  118023C8  6E2C                      NOP            2
  118023CA  EFA1                      BNOP    .S2    B3, 5
