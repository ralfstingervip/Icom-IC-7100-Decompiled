; ============================================================================
; Function: sub_1180DAC0
; Address:  0x1180DAC0 - 0x1180E8B0 (size=3568 bytes, chunks=1)
; Callers (1):
;   <- 0x1180F78C (sub_1180F498) [Code_Near_Call]
; Callees (15):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180B804 (sub_1180B804) [Code_Near_Call]
;   -> 0x1180BE6C (sub_1180BE6C) [Code_Near_Call]
;   -> 0x1180C040 (sub_1180C040) [Code_Near_Call]
;   -> 0x1180C0F8 (sub_1180C0F8) [Code_Near_Call]
;   -> 0x1180C6D8 (sub_1180C6D8) [Code_Near_Call]
;   -> 0x1180CAB4 (sub_1180CAB4) [Code_Near_Call]
;   -> 0x1180B4B0 (sub_1180B4B0) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x1180B664 (sub_1180B664) [Code_Near_Call]
;   -> 0x1180CF38 (sub_1180CF38) [Code_Near_Call]
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
;   -> 0x11800A88 (sub_11800A88) [Code_Near_Call]
;   -> 0x1180D844 (sub_1180D844) [Code_Near_Call]
;   -> 0x1180D994 (sub_1180D994) [Code_Near_Call]
; ============================================================================

sub_1180DAC0:
  ; XREF IN: 0x1180F78C(Code_Near_Call)
  1180DAC0  F727                      STW     .D2    A15, *B15--(8)
  1180DAC2  7795                      STDW    .D2    B11:B10, *B15--(8)
  1180DAC4  F731                      STW     .D2    B3, *B15--(8)
  1180DAC6  7727                      STW     .D2    A14, *B15--(8)
  1180DAC8  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180DACA  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180DACC  52B4FF07                  ADDK    .S2    -152, B15
  1180DAD0  46C6                      MV      .L1    A4, A14
  1180DAD2  4E02              ||      MV      .S1    A4, A0
  1180DAD4  21A1EAD6            [!A0] BNOP    .S1    loc_1180E894, 5  ; XREF OUT: 0x1180E894:loc_1180E894
  1180DAD8  58A380D7          ||[!A0] MVK     .L1    0, A15
  1180DADC  0001E0E2          .fphead n, l, W, BU, nobr, nosat, 0010111b
  1180DAE0  6EA20000                  LDW     .D2    *B14(288h), B0  ; XREF OUT: 0x1182D790:dword_1182D790
  1180DAE4  6E6C                      NOP            4
  1180DAE6  67EA                [!B0] MVK     .L2    1, B4
  1180DAE8  20813420          ||[B0]  BNOP    .S1    loc_1180DB48, 4  ; XREF OUT: 0x1180DB48:loc_1180DB48
  1180DAEC  7EA20032            [!B0] STW     .D2    B4, *B14(288h)  ; XREF OUT: 0x1182D790:dword_1182D790
  1180DAF0  2908C201                  MVK     .S1    0FFFF8410h, A3
  1180DAF4  5AA30002          ||      MVK     .L2    0, B4
  1180DAF8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818410:unk_11818410
  1180DAFC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180DB00  56020C02                  STH     .D1    B4, *A3
  1180DB04  938A                      MVK     .S2    12, B5
  1180DB06  D1B1                      ADD     .L2X   B5, A3, B5
  1180DB08  D6021402                  STH     .D2    B4, *B5
  1180DB0C  2706                      MVK     .L2    0, B4
  1180DB0E  E085              ||      ADD     .L1    4, A3, A6
  1180DB10  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180DB14  4411                      STW     .D1    B4, *A6
  1180DB16  A606                      MVK     .L1    0, A5
  1180DB18  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  1180DB1C  400840E5          .fphead n, l, W, BU, nobr, nosat, 0101010b
  1180DB20  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180DB24  68000002                  MVKH    .S1    0, A4
  1180DB28  44030C02                  STDW    .D1    A5:A4, *A3
  1180DB2C  2BB03C02                  MVK     .S2    7960h, B4
  1180DB30  5B801403          ||      ADD     .L2    4, B5, B6
  1180DB34  42E08302          ||      MVK     .D2    -1, B5
  1180DB38  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  1180DB3C  C6031802                  STDW    .D2    B5:B4, *B6
  1180DB40  30CF                      ADD     .L1    -2, A6, A3
  1180DB42  CE82              ||      MV      .S1    A5, A4
  1180DB44  34020C02                  STB     .D1    A4, *A3
loc_1180DB48:
  ; XREF IN: 0x1180DAE8(Code_Near_Jump)
  1180DB48  2E8D0200                  LDB     .D2    *B14(28Dh), B0  ; XREF OUT: 0x1182D795:byte_1182D795
  1180DB4C  20A11A30            [!B0] BNOP    .S1    loc_1180DB74, 5  ; XREF OUT: 0x1180DB74:loc_1180DB74
  1180DB50  1033E50F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180DB54  2A223102                  MVK     .S2    6244h, B4
  1180DB58  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816244:off_11816244
  1180DB5C  010030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  1180DB60  28084202                  MVK     .S1    0FFFF8410h, A4
  1180DB64  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818410:unk_11818410
  1180DB68  62018301                  ADDKPC  .S2    loc_1180DB6C, B3, 0  ; XREF OUT: 0x1180DB6C:loc_1180DB6C
loc_1180DB6C:
  ; XREF IN: 0x1180DB68(Code_Near_Jump)
  1180DB6C  5AA30002                  MVK     .L2    0, B4
  1180DB70  3E8D0202                  STB     .D2    B4, *B14(28Dh)  ; XREF OUT: 0x1182D795:byte_1182D795
loc_1180DB74:
  ; XREF IN: 0x1180DB4C(Code_Near_Jump)
  1180DB74  28003006                  MVK     .S1    6000h, A12
  1180DB78  E8C00806                  MVKH    .S1    11810000h, A12  ; XREF OUT: 0x11816000:unk_11816000
  1180DB7C  6402B001                  LDW     .D1    *A12, A3
  1180DB80  2E8C0200                  LDB     .D2    *B14(28Ch), B0  ; XREF OUT: 0x1182D794:byte_1182D794
  1180DB84  6E4C                      NOP            3
  1180DB86  8229                      EXTU    .S1    A3, 9, 31, A0
  1180DB88  5AA300D2            [!A0] MVK     .L2    0, B4
  1180DB8C  3E8C02D2            [!A0] STB     .D2    B4, *B14(28Ch)  ; XREF OUT: 0x1182D794:byte_1182D794
  1180DB90  21A18AD6            [!A0] BNOP    .S1    loc_1180E894, 5  ; XREF OUT: 0x1180E894:loc_1180E894
  1180DB94  58A380D7          ||[!A0] MVK     .L1    0, A15
  1180DB98  20A13030            [!B0] BNOP    .S1    loc_1180DBE0, 5  ; XREF OUT: 0x1180DBE0:loc_1180DBE0
  1180DB9C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180DBA0  28883702                  MVK     .S1    6F10h, A4
  1180DBA4  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816F10:unk_11816F10
  1180DBA8  3C02                      LDH     .D1    *A4, A3
  1180DBAA  3383                      MVK     .S2    36, B6
  1180DBAC  61D2                      ADD     .L2X   B6, A4, B6
  1180DBAE  A706                      MVK     .L2    0, B5
  1180DBB0  2706                      MVK     .L2    0, B4
  1180DBB2  A611                      CMPLT   .L1    0, A3, A0
  1180DBB4  CE81              ||      MV      .S1    A3, A4
  1180DBB6  FA26                [!A0] BNOP    .S1    loc_1180DBD6, 1  ; XREF OUT: 0x1180DBD6:loc_1180DBD6
  1180DBB8  E40298C1          ||[A0]  LDW     .D2    *B6, A3
  1180DBBC  008A83E7          .fphead n, l, W, HU, br, nosat, 0111100b
  1180DBC0  A21390C6            [A0]  MVC     .S2    A4, ILC
  1180DBC4  D81F94C2            [A0]  MV      .L1X   B5, A5
  1180DBC8  6E2C                      NOP            2
  1180DBCA  660C                      SPLOOP         1
  1180DBCC  D81F1002          ||      MV      .L1X   B4, A4
  1180DBD0  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180DBD4  671C                      SPKERNEL        1,0
loc_1180DBD6:
  ; XREF IN: 0x1180DBB6(Code_Near_Jump)
  1180DBD6  2706                      MVK     .L2    0, B4
  1180DBD8  3E8C0202                  STB     .D2    B4, *B14(28Ch)  ; XREF OUT: 0x1182D794:byte_1182D794
  1180DBDC  200080E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
loc_1180DBE0:
  ; XREF IN: 0x1180DB98(Code_Near_Jump)
  1180DBE0  06A7                      MV      .L1    A14, A5
  1180DBE2  2786                      MVK     .L2    4, B4
  1180DBE4  670C                      SPLOOPD        1
  1180DBE6  6FDA              ||      MVC     .S2    B4, ILC
  1180DBE8  CC1C                      LDW     .D1    *A5++(4), B4
  1180DBEA  6E6C                      NOP            4
  1180DBEC  58191002                  INTSP   .L1X   B4, A4
  1180DBF0  6E0C                      NOP
  1180DBF2  662D                      SPMASK         4
  1180DBF4  1203              ||      MVK     .S1    0, A6
  1180DBF6  662D                      SPMASK         4
  1180DBF8  889D1B03          ||      SET     .S1    A6, 28, 29, A6
  1180DBFC  040AE0E6          .fphead n, l, W, BU, nobr, nosat, 0110111b
  1180DC00  00CE9001                  MPYSP   .M1    A6, A4, A3
  1180DC04  01002300                  SPMASK         S2
  1180DC08  2AF8C104          ||      MVK     .S2    0FFFF83F0h, B9
  1180DC0C  01002300                  SPMASK         S2
  1180DC10  EAC08804          ||      MVKH    .S2    11810000h, B9  ; XREF OUT: 0x118183F0:unk_118183F0
  1180DC14  E62C                      SPMASK         2
  1180DC16  87A4              ||      MV      .L2    B9, B5
  1180DC18  675E                      SPKERNEL        13,0
  1180DC1A  B50C              ||      STW     .D2    A3, *B5++(4)
  1180DC1C  001400EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180DC20  5880B005                  ADD     .L1    4, A12, A11
  1180DC24  6402AC01                  LDW     .D1    *A11, A3
  1180DC28  58A30005                  MVK     .L1    0, A10
  1180DC2C  4E010004                  LDH     .D2    *B14(2), B8  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180DC30  6EA08003                  LDW     .D2    *B14(280h), B7  ; XREF OUT: 0x1182D788:dword_1182D788
  1180DC34  00000000                  NOP
  1180DC38  582F0C00                  AND     .L1    1, A3, A0
  1180DC3C  20A13AC0            [A0]  BNOP    .S1    loc_1180DD08, 5  ; XREF OUT: 0x1180DD08:loc_1180DD08
  1180DC40  605E9D01                  CMPGTSP .S1X   A10, B7, A3
  1180DC44  D82D8C01                  XOR     .L1    1, A3, A3
  1180DC48  DA0A2002                  CMPLT   .L2    0, B8, B4
  1180DC4C  7A9F0C00                  AND     .L2X   B4, A3, B0
  1180DC50  20A12B20            [B0]  BNOP    .S1    loc_1180DCEC, 5  ; XREF OUT: 0x1180DCEC:loc_1180DCEC
  1180DC54  FF0A8012                  ADDAW   .D2    B15, 0Ah, B5
  1180DC58  DB1F2803          ||      MV      .L2X   A10, B6
  1180DC5C  00000000          ||      NOP
  1180DC60  AB444402                  MVK     .S2    0FFFF8889h, B4
  1180DC64  5BA39C0F          ||      MVK     .L2    7, B31
  1180DC68  86B4              ||      MV      .L1X   B9, A5
  1180DC6A  C63B                      MV      .L1X   B7, A17
  1180DC6C  6A441D02          ||      MVKH    .S2    3A880000h, B4
  1180DC70  674C                      SPLOOPD        9
  1180DC72  0665              ||      MV      .L1    A10, A3
  1180DC74  C7E2              ||      MV      .L2    B5, B7
  1180DC76  4E92              ||      MV      .S1X   B4, A4
  1180DC78  A203FC06          ||      MVC     .S2    B31, ILC
  1180DC7C  200F80E6          .fphead n, l, W, BU, nobr, nosat, 0110100b
  1180DC80  F187                      ADD     .L2    4, B7, B7
  1180DC82  AF86              ||      ADDK    .S2    4, B5
  1180DC84  1982C408          ||      ADDSP   .L1    A4, A17, A17
  1180DC88  41681408          ||      ADD     .D1    A5, A3, A16
  1180DC8C  AE85              ||      ADDK    .S1    4, A3
  1180DC8E  6E0C                      NOP
  1180DC90  672C                      SPMASK         1
  1180DC92  2607              ||      MVK     .L1    0, A6
  1180DC94  01001300                  SPMASK         S1
  1180DC98  88FD9A03          ||      SET     .S1    A6, 23, 29, A7
  1180DC9C  030120E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  1180DCA0  602E9E00                  CMPGTSP .S1    A17, A7, A1
  1180DCA4  662D                      SPMASK         4
  1180DCA6  0EC5              ||      MV      .S1    A10, A6
  1180DCA8  F3401F02          ||      MVD     .M2    B7, B4
  1180DCAC  D80F9C88          ||[A1]  MV      .L1    A7, A17
  1180DCB0  602E9A00                  CMPGTSP .S1    A17, A6, A1
  1180DCB4  B1070400                  ROTL    .M1    A1, 0, A0
  1180DCB8  6402C084          ||[A1]  LDW     .D1    *A16, A9
  1180DCBC  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180DCC0  00000000                  NOP
  1180DCC4  F62014D3            [!A0] STW     .D2    B6, *-B5(4)
  1180DCC8  00200000                  NOP            2
  1180DCCC  002E26C4            [A0]  MPYSP   .M1    A17, A9, A8
  1180DCD0  6E4C                      NOP            3
  1180DCD2  6E0C                      NOP
  1180DCD4  01400300                  SPKERNEL        0,0
  1180DCD8  F42010C4          ||[A0]  STW     .D2    A8, *-B4(4)
  1180DCDC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180DCE0  4647                      MV      .L1    A6, A10
  1180DCE2  87F8                      MV      .L2X   A17, B7
  1180DCE4  6E2C                      NOP            2
  1180DCE6  8B89                      BNOP    .S2    loc_1180DD2C, 4  ; XREF OUT: 0x1180DD2C:loc_1180DD2C
  1180DCE8  7EA08003                  STW     .D2    B7, *B14(280h)  ; XREF OUT: 0x1182D788:dword_1182D788
loc_1180DCEC:
  ; XREF IN: 0x1180DC50(Code_Near_Jump)
  1180DCEC  0685                      MV      .L1    A10, A4
  1180DCEE  0EA5              ||      MV      .S1    A10, A5
  1180DCF0  7DA00005          ||      STW     .D2    A10, *B14(280h)  ; XREF OUT: 0x1182D788:dword_1182D788
  1180DCF4  B64D              ||      ADDAW   .D1X   B15, 3, A3
  1180DCF6  2706                      MVK     .L2    0, B4
  1180DCF8  6FDA                      MVC     .S2    B4, ILC
  1180DCFA  670C                      SPLOOPD        1
  1180DCFC  C08060ED          .fphead n, l, W, BU, br, nosat, 1101011b
  1180DD00  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180DD04  661C                      SPKERNEL        0,0
  1180DD06  8BA5                      BNOP    .S2    loc_1180DD2C, 5  ; XREF OUT: 0x1180DD2C:loc_1180DD2C
loc_1180DD08:
  ; XREF IN: 0x1180DC3C(Code_Near_Jump)
  1180DD08  2706                      MVK     .L2    0, B4
  1180DD0A  06A5              ||      MV      .L1    A10, A5
  1180DD0C  0E85              ||      MV      .S1    A10, A4
  1180DD0E  B64D              ||      ADDAW   .D1X   B15, 3, A3
  1180DD10  6AC05F02                  MVKH    .S2    0BF800000h, B4
  1180DD14  7EA00002                  STW     .D2    B4, *B14(280h)  ; XREF OUT: 0x1182D788:dword_1182D788
  1180DD18  2706                      MVK     .L2    0, B4
  1180DD1A  6FDA                      MVC     .S2    B4, ILC
  1180DD1C  7080C0E9          .fphead n, l, W, BU, br, nosat, 1001110b
  1180DD20  00A00300                  SPLOOPD        1
  1180DD24  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180DD28  00400308                  SPKERNEL        1,0
loc_1180DD2C:
  ; XREF IN: 0x1180DCE6(Code_Near_Jump), 0x1180DD06(Code_Near_Jump)
  1180DD2C  5AA30005                  MVK     .L2    0, B10
  1180DD30  6482B001                  LDW     .D1    *A12(10h), A3
  1180DD34  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180DD38  58EA0D00                  CMPEQ   .L1    15, A3, A0
  1180DD3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180DD40  20A175C1            [A0]  BNOP    .S1    loc_1180E02A, 5  ; XREF OUT: 0x1180E02A:loc_1180E02A
  1180DD44  9058FB0F                  B       .S1    sub_1180B804  ; XREF OUT: 0x1180B804:sub_1180B804
  1180DD48  28A08001                  MVK     .S1    140h, A3
  1180DD4C  7860B801                  ADD     .L1    A3, A14, A3
  1180DD50  62018601                  ADDKPC  .S2    loc_1180DD58, B3, 0  ; XREF OUT: 0x1180DD58:loc_1180DD58
  1180DD54  C791                      MV      .L2X   A3, B4
  1180DD56  364E                      ADDAW   .D1X   B15, 3, A4
loc_1180DD58:
  ; XREF IN: 0x1180DD50(Code_Near_Jump)
  1180DD58  5AA38005                  MVK     .L2    0, B11
  1180DD5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180DD60  8AFDAE05                  SET     .S2    B11, 23, 29, B11
  1180DD64  2F400200                  LDB     .D2    *B14(240h), B0  ; XREF OUT: 0x1182D748:byte_1182D748
  1180DD68  D80F3003          ||      MV      .L1    A12, A6
  1180DD6C  6E8A8002                  LDW     .D2    *B14(228h), B5  ; XREF OUT: 0x1182D730:dword_1182D730
  1180DD70  6E8F0004                  LDW     .D2    *B14(23Ch), B8  ; XREF OUT: 0x1182D744:dword_1182D744
  1180DD74  2C418201                  LDB     .D2    *B14(241h), A3  ; XREF OUT: 0x1182D749:byte_1182D749
  1180DD78  6E8B8003                  LDW     .D2    *B14(22Ch), B7  ; XREF OUT: 0x1182D734:dword_1182D734
  1180DD7C  21814130            [!B0] BNOP    .S1    loc_1180DE64, 4  ; XREF OUT: 0x1180DE64:loc_1180DE64
  1180DD80  66021832          ||[!B0] LDW     .D1    *A6, B4
  1180DD84  0A3F9200                  EXTU    .S2    B4, 17, 31, B1
  1180DD88  64C2B001                  LDW     .D1    *A12(18h), A3
  1180DD8C  6E6C                      NOP            4
  1180DD8E  E299                      EXTU    .S1    A3, 24, 24, A3
  1180DD90  08188E02                  EXTU    .S1    A3, 16, 24, A5
  1180DD94  089C8D01                  EXTU    .S1    A3, 12, 28, A3
  1180DD98  6E8D0002                  LDW     .D2    *B14(234h), B4  ; XREF OUT: 0x1182D73C:dword_1182D73C
  1180DD9C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180DDA0  6E6C                      NOP            4
  1180DDA2  6996                      CMPEQ   .L2X   B4, A4, B0
  1180DDA4  A87F8033            [!B0] MVK     .S1    0FFh, A7
  1180DDA8  F8E09033            [!B0] SUB     .L1    A7, A4, A7
  1180DDAC  38099C33            [!B0] INTSPU  .L1    A7, A7
  1180DDB0  AA404032            [!B0] MVK     .S2    0FFFF8081h, B4
  1180DDB4  6A401E32            [!B0] MVKH    .S2    3C800000h, B4
  1180DDB8  00200000                  NOP            2
  1180DDBC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180DDC0  029E1C32            [!B0] MPYSP   .M2X   B4, A7, B4
  1180DDC4  58A38033            [!B0] MVK     .L1    0, A7
  1180DDC8  88DE9F33            [!B0] SET     .S1    A7, 30, 30, A7
  1180DDCC  00000000                  NOP
  1180DDD0  1A921C32            [!B0] ADDSP   .L2X   B4, A7, B4
  1180DDD4  00400000                  NOP            3
  1180DDD8  7E8A0032            [!B0] STW     .D2    B4, *B14(228h)  ; XREF OUT: 0x1182D730:dword_1182D730
  1180DDDC  6E8A8002                  LDW     .D2    *B14(228h), B5  ; XREF OUT: 0x1182D730:dword_1182D730
  1180DDE0  6E8C0002                  LDW     .D2    *B14(230h), B4  ; XREF OUT: 0x1182D738:dword_1182D738
  1180DDE4  6E6C                      NOP            4
  1180DDE6  E996                      CMPEQ   .L2X   B4, A5, B0
  1180DDE8  2820BE33            [!B0] MVK     .S1    7C40h, A7
  1180DDEC  E8C08833            [!B0] MVKH    .S1    11810000h, A7  ; XREF OUT: 0x11817C40:unk_11817C40
  1180DDF0  64AA9C33            [!B0] LDW     .D1    *A7[A5], A7
  1180DDF4  2A1C3E32            [!B0] MVK     .S2    7C38h, B4
  1180DDF8  EAC00832            [!B0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11817C38:unk_11817C38
  1180DDFC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180DE00  00200000                  NOP            2
  1180DE04  3A721D33            [!B0] SUBSP   .L2X   B11, A7, B6
  1180DE08  DA1F9C33            [!B0] MV      .L2X   A7, B7
  1180DE0C  00200000                  NOP            2
  1180DE10  C6031033            [!B0] STDW    .D2    B7:B6, *B4
  1180DE14  6C8E8003                  LDW     .D2    *B14(238h), A7  ; XREF OUT: 0x1182D740:dword_1182D740
  1180DE18  6E8B8003                  LDW     .D2    *B14(22Ch), B7  ; XREF OUT: 0x1182D734:dword_1182D734
  1180DE1C  00400000                  NOP            3
  1180DE20  786A1C00                  CMPEQ   .L1    A3, A7, A0
  1180DE24  28E494D3            [!A0] MVK     .S1    29C8h, A7
  1180DE28  68C188D3            [!A0] MVKH    .S1    11820000h, A7  ; XREF OUT: 0x118229C8:flt_118229C8
  1180DE2C  666A9CD3            [!A0] LDW     .D1    *A7[A3], B7
  1180DE30  7E8B80D3            [!A0] STW     .D2    B7, *B14(22Ch)  ; XREF OUT: 0x1182D734:dword_1182D734
  1180DE34  7C8D0002                  STW     .D2    A4, *B14(234h)  ; XREF OUT: 0x1182D73C:dword_1182D73C
  1180DE38  7C8C8002                  STW     .D2    A5, *B14(230h)  ; XREF OUT: 0x1182D738:dword_1182D738
  1180DE3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180DE40  7C8E8001                  STW     .D2    A3, *B14(238h)  ; XREF OUT: 0x1182D740:dword_1182D740
  1180DE44  4C11                      LDW     .D1    *A6, B4
  1180DE46  6E6C                      NOP            4
  1180DE48  0A3F9200                  EXTU    .S2    B4, 17, 31, B1
  1180DE4C  4A180702                  EXT     .S2    B1, 24, 24, B4
  1180DE50  3E418200                  STB     .D2    B1, *B14(241h)  ; XREF OUT: 0x1182D749:byte_1182D749
  1180DE54  4672                      MV      .L1X   B4, A3
  1180DE56  0785                      MV      .L2    B10, B4
  1180DE58  3E400202                  STB     .D2    B4, *B14(240h)  ; XREF OUT: 0x1182D748:byte_1182D748
  1180DE5C  000040E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  1180DE60  DA1F2804                  MV      .L2X   A10, B8
loc_1180DE64:
  ; XREF IN: 0x1180DD7C(Code_Near_Jump)
  1180DE64  6E0C                      NOP
  1180DE66  E874                      CMPEQ   .L1X   A3, B1, A0
  1180DE68  3E4182D0            [!A0] STB     .D2    B1, *B14(241h)  ; XREF OUT: 0x1182D749:byte_1182D749
  1180DE6C  291CBE01                  MVK     .S1    7C38h, A3
  1180DE70  DB1F28D4          ||[!A0] MV      .L2X   A10, B8
  1180DE74  FE090012          ||      ADDAW   .D2    B15, 9, B4
  1180DE78  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11817C38:unk_11817C38
  1180DE7C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180DE80  64030C03                  LDDW    .D1    *A3, A7:A6
  1180DE84  5AA39C04                  MVK     .L2    7, B9
  1180DE88  6E2C                      NOP            2
  1180DE8A  E70F                      SPLOOPD        8
  1180DE8C  59901008          ||      ADD     .L1X   4, B4, A16
  1180DE90  A203A406          ||      MVC     .S2    B9, ILC
  1180DE94  672C                      SPMASK         1
  1180DE96  4607              ||      MV      .L1    A6, A8
  1180DE98  64364003          ||      LDW     .D1    *A16++(4), A6
  1180DE9C  200C80E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  1180DEA0  00600000                  NOP            4
  1180DEA4  200F9802                  ABSSP   .S1    A6, A5
  1180DEA8  01000700                  SPMASK         L1
  1180DEAC  D91FA004          ||      MV      .L1X   B8, A9
  1180DEB0  00AE1C03          ||      MPYSP   .M1    A5, A7, A6
  1180DEB4  002EA102                  MPYSP   .M1    A9, A8, A5
  1180DEB8  F0409B01                  MVD     .M1    A6, A3
  1180DEBC  F0401702                  MVD     .M1    A5, A4
  1180DEC0  00000000                  NOP
  1180DEC4  18C29404                  ADDSP   .L1    A6, A5, A9
  1180DEC8  00600000                  NOP            4
  1180DECC  02BE2403                  MPYSP   .M2X   B5, A9, B6
  1180DED0  6E2C                      NOP            2
  1180DED2  66AC                      SPMASK         20h ; ' '
  1180DED4  433D1204          ||      ADDAW   .D2    B4, 11h, B8
  1180DED8  DA1F0C02          ||      MV      .L2X   A3, B4
  1180DEDC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180DEE0  A2DE1000                  CMPLTSP .S2X   B6, A4, B0
  1180DEE4  DB0F9034            [!B0] MV      .L2    B4, B9
  1180DEE8  02EE9024          ||[B0]  MPYSP   .M2    B7, B4, B9
  1180DEEC  6E2C                      NOP            2
  1180DEEE  6E0C                      NOP
  1180DEF0  01408304                  SPKERNEL        18,0
  1180DEF4  F636A004          ||      STW     .D2    B9, *B8++(4)
  1180DEF8  DA1F2404                  MV      .L2X   A9, B8
  1180DEFC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180DF00  7E8F0004                  STW     .D2    B8, *B14(23Ch)  ; XREF OUT: 0x1182D744:dword_1182D744
  1180DF04  20A11640            [B1]  BNOP    .S1    loc_1180DF2C, 5  ; XREF OUT: 0x1180DF2C:loc_1180DF2C
  1180DF08  374E                      ADDAW   .D2    B15, 3, B4
  1180DF0A  A746                      MVK     .L2    2, B5
  1180DF0C  E70C                      SPLOOPD        2
  1180DF0E  4672              ||      MV      .L1X   B4, A3
  1180DF10  A2039406          ||      MVC     .S2    B5, ILC
  1180DF14  64370C02                  LDDW    .D1    *A3++(8), A5:A4
  1180DF18  66AC                      SPMASK         20h ; ' '
  1180DF1A  C7B2              ||      MV      .L2X   A5, B5
  1180DF1C  C03090E9          .fphead p, l, W, BU, nobr, nosat, 1001100b
  1180DF20  C21E1103          ||      ADDAD   .D2    B4, 8, B6
  1180DF24  4792                      MV      .L2X   A4, B4
  1180DF26  679C                      SPKERNEL        3,0
  1180DF28  C6371802          ||      STDW    .D2    B5:B4, *B6++(8)
loc_1180DF2C:
  ; XREF IN: 0x1180DF04(Code_Near_Jump)
  1180DF2C  90E9FB0F                  B       .S1    sub_1180BE6C  ; XREF OUT: 0x1180BE6C:sub_1180BE6C
  1180DF30  FC168016                  ADDAW   .D1X   B15, 16h, A13
  1180DF34  62418801                  ADDKPC  .S2    loc_1180DF40, B3, 2  ; XREF OUT: 0x1180DF40:loc_1180DF40
  1180DF38  365E                      ADDAW   .D1X   B15, 3, A4
  1180DF3A  8796              ||      MV      .L2X   A13, B4
  1180DF3C  081040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
loc_1180DF40:
  ; XREF IN: 0x1180DF34(Code_Near_Jump)
  1180DF40  FC12801A                  ADDAW   .D1X   B15, 12h, A21
  1180DF44  8686                      MV      .L1    A13, A4
  1180DF46  879A                      MV      .L2X   A21, B4
  1180DF48  1220FC1F          ||      CALLP   .S2    sub_1180C040, B3  ; XREF OUT: 0x1180C040:sub_1180C040
  1180DF4C  FE220014                  ADDAW   .D2    B15, 22h, B8 ; '"'
  1180DF50  1337FC1F                  CALLP   .S2    sub_1180C0F8, B3  ; XREF OUT: 0x1180C0F8:sub_1180C0F8
  1180DF54  0784              ||      MV      .L2    B8, B4
  1180DF56  868A              ||      MV      .L1    A21, A4
  1180DF58  6E0C              ||      NOP
  1180DF5A  6E0C              ||      NOP
  1180DF5C  081C40EC          .fphead n, l, W, BU, nobr, nosat, 1100010b
  1180DF60  13EFFC1F                  CALLP   .S2    sub_1180C6D8, B3  ; XREF OUT: 0x1180C6D8:sub_1180C6D8
  1180DF64  5B003D02          ||      ADD     .L2    8, B15, B4
  1180DF68  D81F2002          ||      MV      .L1X   B8, A4
  1180DF6C  6CA08002                  LDW     .D2    *B14(280h), A5  ; XREF OUT: 0x1182D788:dword_1182D788
  1180DF70  58103D02                  ADD     .L1X   8, B15, A4
  1180DF74  2784                      MVK     .L2    4, B0
  1180DF76  6E2C                      NOP            2
  1180DF78  A27E9500                  CMPLTSP .S2X   B11, A5, B1
  1180DF7C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_1180DF80:
  ; XREF IN: 0x1180DFB4(Code_Near_Jump)
  1180DF80  64029041            [B1]  LDW     .D1    *A4, A3
  1180DF84  74829041            [B1]  STW     .D1    A3, *A4(10h)
  1180DF88  A0AE2850            [!B1] CMPLTSP .S1    A5, A10, A0
  1180DF8C  58A30440            [B1]  MVK     .L1    1, A0
  1180DF90  640290D1            [!A0] LDW     .D1    *A4, A3
  1180DF94  00AE8CD1            [!A0] MPYSP   .M1    A5, A3, A3
  1180DF98  00400000                  NOP            3
  1180DF9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180DFA0  758290D1            [!A0] STW     .D1    A3, *A4(10h)
  1180DFA4  58A30040          ||[B1]  MVK     .L1    0, A0
  1180DFA8  748210C5            [A0]  STW     .D1    A10, *A4(10h)
  1180DFAC  20A10800                  BNOP    .S1    loc_1180DFB0, 5  ; XREF OUT: 0x1180DFB0:loc_1180DFB0
loc_1180DFB0:
  ; XREF IN: 0x1180DFAC(Code_Near_Jump)
  1180DFB0  01EC                      ADD     .L2    -1, B0, B0
  1180DFB2  4086              ||      ADD     .L1    4, A4, A4
  1180DFB4  2181F02F            [B0]  BNOP    .S1    loc_1180DF80, 4  ; XREF OUT: 0x1180DF80:loc_1180DF80
  1180DFB8  2A780132          ||[!B0] MVK     .S2    2F0h, B4
  1180DFBC  000100E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180DFC0  7A90B832            [!B0] ADD     .L2X   B4, A14, B5
  1180DFC4  2706                      MVK     .L2    0, B4
  1180DFC6  670C                      SPLOOPD        1
  1180DFC8  59103D02          ||      ADD     .L1X   8, B15, A4
  1180DFCC  6FDA              ||      MVC     .S2    B4, ILC
  1180DFCE  3C0C                      LDW     .D1    *A4++(4), A3
  1180DFD0  C791                      MV      .L2X   A3, B4
  1180DFD2  66DC                      SPKERNEL        6,0
  1180DFD4  F6361402          ||      STW     .D2    B4, *B5++(4)
  1180DFD8  6402AC01                  LDW     .D1    *A11, A3
  1180DFDC  080250E3          .fphead p, l, W, BU, nobr, nosat, 0011010b
  1180DFE0  584F0C00                  AND     .L1    2, A3, A0
  1180DFE4  20A10AD0            [!A0] BNOP    .S1    loc_1180DFF4, 5  ; XREF OUT: 0x1180DFF4:loc_1180DFF4
  1180DFE8  905AFD0F                  B       .S1    sub_1180CAB4  ; XREF OUT: 0x1180CAB4:sub_1180CAB4
  1180DFEC  62618501                  ADDKPC  .S2    loc_1180DFF4, B3, 3  ; XREF OUT: 0x1180DFF4:loc_1180DFF4
  1180DFF0  FC060012                  ADDAW   .D1X   B15, 6, A4
loc_1180DFF4:
  ; XREF IN: 0x1180DFE4(Code_Near_Jump), 0x1180DFEC(Code_Near_Jump)
  1180DFF4  6E9F8002                  LDW     .D2    *B14(27Ch), B5  ; XREF OUT: 0x1182D784:off_1182D784
  1180DFF8  0687                      MV      .L1    A14, A4
  1180DFFA  37C6                      ADDAW   .D2    B15, 6, B4
  1180DFFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180E000  6E2C                      NOP            2
  1180E002  EF02                      BNOP    .S2    B5, 0
  1180E004  62818201                  ADDKPC  .S2    loc_1180E008, B3, 4  ; XREF OUT: 0x1180E008:loc_1180E008
loc_1180E008:
  ; XREF IN: 0x1180E004(Code_Near_Jump)
  1180E008  4666                      MV      .L1    A4, A11
  1180E00A  A605                      MVK     .L1    0, A3
  1180E00C  6820A001                  MVKH    .S1    40400000h, A3
  1180E010  006E2C02                  MPYSP   .M1    A3, A11, A4
  1180E014  2A760102                  MVK     .S2    2ECh, B4
  1180E018  00000000                  NOP
  1180E01C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180E020  78D09101                  ADD     .L1X   A14, B4, A3
  1180E024  74020C02                  STW     .D1    A4, *A3
  1180E028  0AF1                      BNOP    .S1    loc_1180E1A8, 5  ; XREF OUT: 0x1180E1A8:loc_1180E1A8
loc_1180E02A:
  ; XREF IN: 0x1180DD40(Code_Near_Jump)
  1180E02A  06A6                      MV      .L1    A12, A5
  1180E02C  B60D              ||      ADDAW   .D1X   B15, 1, A3
  1180E02E  A747              ||      MVK     .L2    2, B7
  1180E030  E70C                      SPLOOPD        2
  1180E032  EFDB              ||      MVC     .S2    B7, ILC
  1180E034  59000D08          ||      ADD     .L1    8, A3, A16
  1180E038  64029408          ||      LDW     .D1    *A5, A17
  1180E03C  608380E3          .fphead n, l, W, BU, br, nosat, 0011100b
  1180E040  64374002                  LDDW    .D1    *A16++(8), A5:A4
  1180E044  6E4C                      NOP            3
  1180E046  662D                      SPMASK         4
  1180E048  2889A604          ||      MVK     .S1    4D12h, A9
  1180E04C  666D                      SPMASK         14h
  1180E04E  4662              ||      MV      .L1    A4, A3
  1180E050  C1BE0C04          ||      ADDAD   .D1    A3, 5, A8
  1180E054  68489F04          ||      MVKH    .S1    3E900000h, A9
  1180E058  002E9503                  MPYSP   .M1    A9, A5, A7
  1180E05C  C80040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  1180E060  01002300                  SPMASK         S2
  1180E064  2BA00002          ||      MVK     .S2    140h, B4
  1180E068  002E0D03          ||      MPYSP   .M1    A9, A3, A6
  1180E06C  0100AB00                  SPMASK         L2,S2,D2
  1180E070  2B6E3303          ||      MVK     .S2    66DCh, B6
  1180E074  7B90B802          ||      ADD     .L2X   B4, A14, B5
  1180E078  42891002          ||      ADD     .D2    B4, 4, B4
  1180E07C  01003B00                  SPMASK         L2,S1,S2
  1180E080  A1062809          ||      MV      .S1    A10, A18
  1180E084  EBEA2703          ||      MVKH    .S2    4FD50000h, B6
  1180E088  7A903802          ||      ADD     .L2X   B4, A14, B4
  1180E08C  E53C                      STW     .D2    B6, *B5++(8)
  1180E08E  661C                      SPKERNEL        0,0
  1180E090  45372003          ||      STDW    .D1    A7:A6, *A8++(8)
  1180E094  F6561003          ||      STW     .D2    B6, *B4++(8)
  1180E098  28780108                  MVK     .S1    2F0h, A16
  1180E09C  800000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180E0A0  00200000                  NOP            2
  1180E0A4  E0013A02                  ADD     .S1    A16, A14, A4
  1180E0A8  6EAC                      NOP            6
  1180E0AA  2706                      MVK     .L2    0, B4
  1180E0AC  6FDA                      MVC     .S2    B4, ILC
  1180E0AE  670C                      SPLOOPD        1
  1180E0B0  0669              ||      MV      .L1    A18, A3
  1180E0B2  340C                      STW     .D1    A3, *A4++(4)
  1180E0B4  00400308                  SPKERNEL        1,0
  1180E0B8  2808C206                  MVK     .S1    0FFFF8410h, A13
  1180E0BC  800080E3          .fphead n, l, W, BU, nobr, nosat, 0011100b
  1180E0C0  E8C08806                  MVKH    .S1    11810000h, A13  ; XREF OUT: 0x11818410:unk_11818410
  1180E0C4  DA0A2000                  CMPLT   .L2    0, B8, B0
  1180E0C8  20A10B30            [!B0] BNOP    .S1    loc_1180E0EC, 5  ; XREF OUT: 0x1180E0EC:loc_1180E0EC
  1180E0CC  5AE02302                  SUB     .L2    B8, 1, B4
  1180E0D0  4A101204                  EXT     .S2    B4, 16, 16, B8
  1180E0D4  DA0A2000                  CMPLT   .L2    0, B8, B0
  1180E0D8  5E010024            [B0]  STH     .D2    B8, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180E0DC  5AA30032            [!B0] MVK     .L2    0, B4
  1180E0E0  3E000032            [!B0] STB     .D2    B4, *B14
  1180E0E4  5F010032            [!B0] STH     .D2    B4, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
  1180E0E8  20A10600          ||      BNOP    .S1    loc_1180E0F8, 5  ; XREF OUT: 0x1180E0F8:loc_1180E0F8
loc_1180E0EC:
  ; XREF IN: 0x1180E0C8(Code_Near_Jump)
  1180E0EC  5AA30002                  MVK     .L2    0, B4
  1180E0F0  3E000002                  STB     .D2    B4, *B14
  1180E0F4  5E010002                  STH     .D2    B4, *B14(2)  ; XREF OUT: 0x1182D50A:word_1182D50A
loc_1180E0F8:
  ; XREF IN: 0x1180E0E8(Code_Near_Jump)
  1180E0F8  A029C401                  SHRU    .S1    A17, 1, A3
  1180E0FC  F82F8E01                  OR      .L1    A17, A3, A3
  1180E100  8271                      EXTU    .S1    A3, 19, 31, A0
  1180E102  2AD1                [A0]  BNOP    .S1    loc_1180E188, 5  ; XREF OUT: 0x1180E188:loc_1180E188
  1180E104  6EA40000                  LDW     .D2    *B14(290h), B0  ; XREF OUT: 0x1182D798:dword_1182D798
  1180E108  5AA30402                  MVK     .L2    1, B4
  1180E10C  281CC205                  MVK     .S1    0FFFF8438h, A11
  1180E110  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11818438:unk_11818438
  1180E114  D80F2C02                  MV      .L1    A11, A4
  1180E118  10070020            [B0]  B       .S1    loc_1180E138  ; XREF OUT: 0x1180E138:loc_1180E138
  1180E11C  008020E0          .fphead n, l, W, BU, br, nosat, 0000001b
  1180E120  1072FA3F            [!B0] B       .S1    sub_1180B4B0  ; XREF OUT: 0x1180B4B0:sub_1180B4B0
  1180E124  28808121            [B0]  MVK     .S1    300h, A3
  1180E128  00400000                  NOP            3
  1180E12C  63018501                  ADDKPC  .S2    loc_1180E134, B3, 0  ; XREF OUT: 0x1180E134:loc_1180E134
  1180E130  7EA40002          ||      STW     .D2    B4, *B14(290h)  ; XREF OUT: 0x1182D798:dword_1182D798
loc_1180E134:
  ; XREF IN: 0x1180E12C(Code_Near_Jump)
  1180E134  28808101                  MVK     .S1    300h, A3
loc_1180E138:
  ; XREF IN: 0x1180E118(Code_Near_Jump)
  1180E138  FF128015                  ADDAW   .D2    B15, 12h, B11
  1180E13C  78603807          ||      ADD     .L1    A3, A14, A14
  1180E140  A60D                      MVK     .L1    8, A3
  1180E142  6E0C                      NOP
  1180E144  DA1F0C05                  MV      .L2X   A3, B10
loc_1180E148:
  ; XREF IN: 0x1180E17C(Code_Near_Jump)
  1180E148  90DDE40F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180E14C  E6022C02                  LDW     .D2    *B11, B4
  1180E150  62418601                  ADDKPC  .S2    loc_1180E158, B3, 2  ; XREF OUT: 0x1180E158:loc_1180E158
  1180E154  D80F3402                  MV      .L1    A13, A4
loc_1180E158:
  ; XREF IN: 0x1180E150(Code_Near_Jump)
  1180E158  D80F9005                  MV      .L1    A4, A11
  1180E15C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180E160  281C4202                  MVK     .S1    0FFFF8438h, A4
  1180E164  93A0FA1F                  CALLP   .S2    sub_1180B664, B3  ; XREF OUT: 0x1180B664:sub_1180B664
  1180E168  E7362C02          ||      LDW     .D2    *B11++(4), B4
  1180E16C  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11818438:unk_11818438
  1180E170  74363802                  STW     .D1    A4, *A14++(4)
  1180E174  59F02B00                  SUB     .L1X   A10, 1, A0
  1180E178  5AE02B05          ||      SUB     .L2    B10, 1, B10
  1180E17C  20A1FACF            [A0]  BNOP    .S1    loc_1180E148, 5  ; XREF OUT: 0x1180E148:loc_1180E148
  1180E180  21A11400                  BNOP    .S1    loc_1180E1A8, 5  ; XREF OUT: 0x1180E1A8:loc_1180E1A8
  1180E184  5AA30405          ||      MVK     .L2    1, B10
loc_1180E188:
  ; XREF IN: 0x1180E102(Code_Near_Jump)
  1180E188  B757                      ADDAW   .D2    B15, 2, B7
  1180E18A  A70C                      MVK     .L2    8, B1
loc_1180E18C:
  ; XREF IN: 0x1180E1A4(Code_Near_Jump)
  1180E18C  90D5E40F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180E190  E6361C02                  LDW     .D2    *B7++(4), B4
  1180E194  62418801                  ADDKPC  .S2    loc_1180E1A0, B3, 2  ; XREF OUT: 0x1180E1A0:loc_1180E1A0
  1180E198  D80F3402                  MV      .L1    A13, A4
  1180E19C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
loc_1180E1A0:
  ; XREF IN: 0x1180E194(Code_Near_Jump)
  1180E1A0  4666                      MV      .L1    A4, A11
  1180E1A2  91EC                      ADD     .L2    -1, B1, B1
  1180E1A4  20A1F64F            [B1]  BNOP    .S1    loc_1180E18C, 5  ; XREF OUT: 0x1180E18C:loc_1180E18C
loc_1180E1A8:
  ; XREF IN: 0x1180E028(Code_Near_Jump), 0x1180E180(Code_Near_Jump)
  1180E1A8  10B3FD0F                  B       .S1    sub_1180CF38  ; XREF OUT: 0x1180CF38:sub_1180CF38
  1180E1AC  62618501                  ADDKPC  .S2    loc_1180E1B4, B3, 3  ; XREF OUT: 0x1180E1B4:loc_1180E1B4
  1180E1B0  D80F2C02                  MV      .L1    A11, A4
loc_1180E1B4:
  ; XREF IN: 0x1180E1AC(Code_Near_Jump)
  1180E1B4  D81F2800                  MV      .L1X   B10, A0
  1180E1B8  21A17AC3            [A0]  BNOP    .S1    loc_1180E894, 5  ; XREF OUT: 0x1180E894:loc_1180E894
  1180E1BC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180E1C0  D80FA8C7          ||[A0]  MV      .L1    A10, A15
  1180E1C4  1E420200                  LDBU    .D2    *B14(242h), B0  ; XREF OUT: 0x1182D74A:byte_1182D74A
  1180E1C8  6E9C8003                  LDW     .D2    *B14(270h), B7  ; XREF OUT: 0x1182D778:dword_1182D778
  1180E1CC  6E9B0002                  LDW     .D2    *B14(26Ch), B4  ; XREF OUT: 0x1182D774:dword_1182D774
  1180E1D0  6E2C                      NOP            2
  1180E1D2  2728                      CMPEQ   .L2    1, B0, B1
  1180E1D4  90D00030          ||[!B0] B       .S1    loc_1180E844  ; XREF OUT: 0x1180E844:loc_1180E844
  1180E1D8  5AA38030            [!B0] MVK     .L2    0, B1
  1180E1DC  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180E1E0  2061C041            [B1]  BNOP    .S1    loc_1180E560, 3  ; XREF OUT: 0x1180E560:loc_1180E560
  1180E1E4  00200000                  NOP            2
  1180E1E8  6402B001                  LDW     .D1    *A12, A3
  1180E1EC  5202                      MVK     .S1    64, A4
  1180E1EE  6E4C                      NOP            3
  1180E1F0  788F0C00                  AND     .L1    A4, A3, A0
  1180E1F4  20A1BAC1            [A0]  BNOP    .S1    loc_1180E554, 5  ; XREF OUT: 0x1180E554:loc_1180E554
  1180E1F8  6E9E8002                  LDW     .D2    *B14(278h), B5  ; XREF OUT: 0x1182D780:dword_1182D780
  1180E1FC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180E200  2AB04102                  MVK     .S2    0FFFF8360h, B4
  1180E204  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818360:unk_11818360
  1180E208  6E2C                      NOP            2
  1180E20A  5DA4                      LDW     .D2    *B4[B5], A5
  1180E20C  F4AA9005                  STW     .D2    A11, *B4[B5]
  1180E210  7C958005                  STW     .D2    A11, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180E214  5A201402                  ADD     .L2    1, B5, B4
  1180E218  0A7B1302                  EXTU    .S2    B4, 27, 27, B4
  1180E21C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180E220  7E9E0002                  STW     .D2    B4, *B14(278h)  ; XREF OUT: 0x1182D780:dword_1182D780
  1180E224  28704103                  MVK     .S1    0FFFF82E0h, A6
  1180E228  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x118182E0:unk_118182E0
  1180E22C  4087                      ADD     .L1    4, A6, A4
  1180E22E  47D3                      MV      .L2X   A6, B6
  1180E230  13D2                      MVK     .S2    22, B4
  1180E232  418E                      ADD     .L2    -4, B4, B4
  1180E234  670C                      SPLOOPD        1
  1180E236  6FDA              ||      MVC     .S2    B4, ILC
  1180E238  3C0C                      LDW     .D1    *A4++(4), A3
  1180E23A  6E4C                      NOP            3
  1180E23C  000400EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  1180E240  E62C                      SPMASK         2
  1180E242  47B3              ||      MV      .L2X   A6, B5
  1180E244  C791                      MV      .L2X   A3, B4
  1180E246  66DC                      SPKERNEL        6,0
  1180E248  C51C              ||      STW     .D2    B4, *B5++(4)
  1180E24A  6E0C                      NOP
  1180E24C  D81F9401                  MV      .L1X   B5, A3
  1180E250  74028C02                  STW     .D1    A5, *A3
  1180E254  07F5                      MV      .L2X   A10, B7
  1180E256  46D3                      MV      .L1X   B6, A6
  1180E258  2A104102                  MVK     .S2    0FFFF8220h, B4
  1180E25C  0900E0E4          .fphead n, l, W, BU, nobr, nosat, 0100111b
  1180E260  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818220:unk_11818220
  1180E264  6E0C                      NOP
  1180E266  469A                      MV      .L1X   B4, A20
  1180E268  93F2                      MVK     .S2    23, B5
  1180E26A  D1EE                      ADD     .L2    -1, B5, B5
  1180E26C  E70D                      SPLOOPD        4
  1180E26E  EFDA              ||      MVC     .S2    B5, ILC
  1180E270  4C0D                      LDW     .D1    *A6++(4), A4
  1180E272  5D1C              ||      LDW     .D2    *B4++(4), B5
  1180E274  009E9401                  MPYSP   .M1X   A4, B5, A3
  1180E278  6E0C                      NOP
  1180E27A  672C                      SPMASK         1
  1180E27C  4021D0EB          .fphead p, l, W, BU, nobr, nosat, 1011110b
  1180E280  C6B3              ||      MV      .L1X   B7, A5
  1180E282  6E0C                      NOP
  1180E284  01408308                  SPKERNEL        1,2
  1180E288  18629402          ||      ADDSP   .L1    A3, A5, A5
  1180E28C  6E6C                      NOP            4
  1180E28E  C7B2                      MV      .L2X   A5, B5
  1180E290  7E968002                  STW     .D2    B5, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180E294  6E950002                  LDW     .D2    *B14(254h), B4  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180E298  3A829403                  SUBSP   .L2    B4, B5, B7
  1180E29C  000030E1          .fphead p, l, W, BU, nobr, nosat, 0001001b
  1180E2A0  00400000                  NOP            3
  1180E2A4  7E938003                  STW     .D2    B7, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E2A8  AACCCC02                  MVK     .S2    0FFFF9999h, B5
  1180E2AC  2ACD4C02                  MVK     .S2    0FFFF999Ah, B4
  1180E2B0  EAD49F02                  MVKH    .S2    3FA90000h, B5
  1180E2B4  EACC4C02                  MVKH    .S2    99990000h, B4
  1180E2B8  B2E51002                  MPYSPDP .M2    B7, B5:B4, B5:B4
  1180E2BC  00A00000                  NOP            6
  1180E2C0  3A811402                  DPSP    .L2    B5:B4, B4
  1180E2C4  00400000                  NOP            3
  1180E2C8  7E940002                  STW     .D2    B4, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E2CC  066A                      MV      .L1    A20, A3
  1180E2CE  13F2                      MVK     .S2    23, B4
  1180E2D0  41EE                      ADD     .L2    -1, B4, B4
  1180E2D2  E70E                      SPLOOPD        6
  1180E2D4  A2039006          ||      MVC     .S2    B4, ILC
  1180E2D8  64368C02                  LDW     .D1    *A3++(4), A5
  1180E2DC  000200E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  1180E2E0  6D1D                      LDW     .D2    *B6++(4), B6
  1180E2E2  662D                      SPMASK         4
  1180E2E4  29C71D04          ||      MVK     .S1    3B8Eh, A8
  1180E2E8  6E940009          ||      LDW     .D2    *B14(250h), B18  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E2EC  01001300                  SPMASK         S1
  1180E2F0  A8FAFF04          ||      MVK     .S1    0FFFFFFF5h, A9
  1180E2F4  01001300                  SPMASK         S1
  1180E2F8  E8F79F04          ||      MVKH    .S1    3FEF0000h, A9
  1180E2FC  020028E0          .fphead n, h, W, BU, nobr, nosat, 0000001b
  1180E300  01001300                  SPMASK         S1
  1180E304  E8D24104          ||      MVKH    .S1    83A50000h, A8
  1180E308  B0A52008                  MPYSPDP .M1    A5, A9:A8, A17:A16
  1180E30C  024E5A08                  MPYSP   .M2    B18, B22, B16
  1180E310  00600000                  NOP            4
  1180E314  A2004008                  SPDP    .S2    B16, B17:B16
  1180E318  00000000                  NOP
  1180E31C  1A134209                  ADDDP   .L2X   B17:B16, A17:A16, B19:B18
  1180E320  00000100                  NOP            9
  1180E324  3A41CE03                  DPSP    .L2    B19:B18, B7
  1180E328  6E2C                      NOP            2
  1180E32A  662E                      SPMASK         8
  1180E32C  2AD6FF02          ||      MVK     .S2    0FFFFFFACh, B5
  1180E330  01002300                  SPMASK         S2
  1180E334  AAFAFF0A          ||      MVK     .S2    0FFFFFFF5h, B21
  1180E338  672E                      SPMASK         9
  1180E33A  06C4              ||      MV      .L1    A8, A6
  1180E33C  203080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  1180E340  EBF7DF0A          ||      MVKH    .S2    0BFEF0000h, B21
  1180E344  A0101C09          ||      SPDP    .S1X   B7, A19:A18
  1180E348  672C                      SPMASK         1
  1180E34A  86E4              ||      MV      .L1    A9, A7
  1180E34C  604A1A00                  CMPGTDP .S1    A19:A18, A7:A6, A0
  1180E350  01002300                  SPMASK         S2
  1180E354  EABF9F02          ||      MVKH    .S2    3F7F0000h, B5
  1180E358  01001300                  SPMASK         S1
  1180E35C  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180E360  29D67F02          ||      MVK     .S1    0FFFFFFACh, A4
  1180E364  A3061CD2          ||[!A0] MV      .S2    B7, B4
  1180E368  F20814C2          ||[A0]  MV      .D2    B5, B4
  1180E36C  01001300                  SPMASK         S1
  1180E370  E9BF5F02          ||      MVKH    .S1    0BF7F0000h, A4
  1180E374  A2001004          ||      SPDP    .S2    B4, B9:B8
  1180E378  E62C                      SPMASK         2
  1180E37A  0794              ||      MV      .L2X   A8, B4
  1180E37C  001008E8          .fphead n, h, W, BU, nobr, nosat, 1000000b
  1180E380  00000000                  NOP
  1180E384  A20A5100                  CMPLTDP .S2    B9:B8, B21:B20, B0
  1180E388  00000000                  NOP
  1180E38C  D91F9032            [!B0] MV      .L1X   B4, A5
  1180E390  A0069022          ||[B0]  MV      .S1    A4, A5
  1180E394  0140430B                  SPKERNEL        45,0
  1180E398  7436D002          ||      STW     .D1    A5, *A20++(4)
  1180E39C  6E9D8002                  LDW     .D2    *B14(274h), B5  ; XREF OUT: 0x1182D77C:dword_1182D77C
  1180E3A0  2AA04102                  MVK     .S2    0FFFF8340h, B4
  1180E3A4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11818340:unk_11818340
  1180E3A8  6E2C                      NOP            2
  1180E3AA  5DA4                      LDW     .D2    *B4[B5], A5
  1180E3AC  6E930003                  LDW     .D2    *B14(24Ch), B6  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E3B0  6E6C                      NOP            4
  1180E3B2  65B4                      STW     .D2    B6, *B4[B5]
  1180E3B4  7E950003                  STW     .D2    B6, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180E3B8  5A201402                  ADD     .L2    1, B5, B4
  1180E3BC  000080E2          .fphead n, l, W, BU, nobr, nosat, 0010100b
  1180E3C0  5AEF1002                  AND     .L2    7, B4, B4
  1180E3C4  7E9D0002                  STW     .D2    B4, *B14(274h)  ; XREF OUT: 0x1182D77C:dword_1182D77C
  1180E3C8  28404103                  MVK     .S1    0FFFF8280h, A6
  1180E3CC  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11818280:unk_11818280
  1180E3D0  4087                      ADD     .L1    4, A6, A4
  1180E3D2  47D3                      MV      .L2X   A6, B6
  1180E3D4  13D2                      MVK     .S2    22, B4
  1180E3D6  418E                      ADD     .L2    -4, B4, B4
  1180E3D8  670C                      SPLOOPD        1
  1180E3DA  6FDA              ||      MVC     .S2    B4, ILC
  1180E3DC  001000EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  1180E3E0  3C0C                      LDW     .D1    *A4++(4), A3
  1180E3E2  6E4C                      NOP            3
  1180E3E4  E62C                      SPMASK         2
  1180E3E6  47B3              ||      MV      .L2X   A6, B5
  1180E3E8  C791                      MV      .L2X   A3, B4
  1180E3EA  66DC                      SPKERNEL        6,0
  1180E3EC  C51C              ||      STW     .D2    B4, *B5++(4)
  1180E3EE  6E0C                      NOP
  1180E3F0  D81F9401                  MV      .L1X   B5, A3
  1180E3F4  74028C02                  STW     .D1    A5, *A3
  1180E3F8  07F5                      MV      .L2X   A10, B7
  1180E3FA  46D3                      MV      .L1X   B6, A6
  1180E3FC  2400E0E9          .fphead n, l, W, BU, nobr, nosat, 1001111b
  1180E400  2AE04002                  MVK     .S2    0FFFF81C0h, B4
  1180E404  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118181C0:unk_118181C0
  1180E408  6E0C                      NOP
  1180E40A  469A                      MV      .L1X   B4, A20
  1180E40C  93F2                      MVK     .S2    23, B5
  1180E40E  D1EE                      ADD     .L2    -1, B5, B5
  1180E410  E70D                      SPLOOPD        4
  1180E412  EFDA              ||      MVC     .S2    B5, ILC
  1180E414  4C0D                      LDW     .D1    *A6++(4), A4
  1180E416  5D1C              ||      LDW     .D2    *B4++(4), B5
  1180E418  009E9401                  MPYSP   .M1X   A4, B5, A3
  1180E41C  000590E7          .fphead p, l, W, BU, nobr, nosat, 0111100b
  1180E420  6E0C                      NOP
  1180E422  672C                      SPMASK         1
  1180E424  C6B3              ||      MV      .L1X   B7, A5
  1180E426  6E0C                      NOP
  1180E428  01408308                  SPKERNEL        1,2
  1180E42C  18629402          ||      ADDSP   .L1    A3, A5, A5
  1180E430  6E6C                      NOP            4
  1180E432  C7B2                      MV      .L2X   A5, B5
  1180E434  7E968002                  STW     .D2    B5, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180E438  6E930002                  LDW     .D2    *B14(24Ch), B4  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E43C  020070E2          .fphead p, l, W, BU, nobr, nosat, 0010011b
  1180E440  3A821402                  SUBSP   .L2    B4, B5, B4
  1180E444  00400000                  NOP            3
  1180E448  7E930002                  STW     .D2    B4, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E44C  6E988002                  LDW     .D2    *B14(260h), B5  ; XREF OUT: 0x1182D768:dword_1182D768
  1180E450  028E1402                  MPYSP   .M2    B4, B5, B4
  1180E454  00400000                  NOP            3
  1180E458  7E940002                  STW     .D2    B4, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E45C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180E460  D80FD001                  MV      .L1    A20, A3
  1180E464  2A0B800F                  MVK     .S2    16h, B31
  1180E468  01A08302                  SPLOOPD        6
  1180E46C  A203FC06          ||      MVC     .S2    B31, ILC
  1180E470  64368C02                  LDW     .D1    *A3++(4), A5
  1180E474  E636180B                  LDW     .D2    *B6++(4), B22
  1180E478  6E940009                  LDW     .D2    *B14(250h), B18  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E47C  01002300                  SPMASK         S2
  1180E480  D3DB              ||      MVK     .S2    94, B7
  1180E482  662D                      SPMASK         4
  1180E484  A8C72904          ||      MVK     .S1    538Fh, A8
  1180E488  01001700                  SPMASK         L1,S1
  1180E48C  693A1204          ||      MVKH    .S1    24740000h, A8
  1180E490  F8F09C04          ||      SUB     .L1X   A7, B7, A9
  1180E494  B0A52008                  MPYSPDP .M1    A5, A9:A8, A17:A16
  1180E498  024E5A08                  MPYSP   .M2    B18, B22, B16
  1180E49C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180E4A0  00600000                  NOP            4
  1180E4A4  A2004008                  SPDP    .S2    B16, B17:B16
  1180E4A8  00000000                  NOP
  1180E4AC  1A134209                  ADDDP   .L2X   B17:B16, A17:A16, B19:B18
  1180E4B0  00000100                  NOP            9
  1180E4B4  67AC                      SPMASK         21h ; '!'
  1180E4B6  F0FB              ||      SUB     .L1X   A7, B7, A7
  1180E4B8  C3E8D40A          ||      SUB     .D2    B21, B7, B21
  1180E4BC  000C00E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180E4C0  3A41CE03          ||      DPSP    .L2    B19:B18, B7
  1180E4C4  6E2C                      NOP            2
  1180E4C6  662E                      SPMASK         8
  1180E4C8  AA5CFE02          ||      MVK     .S2    0FFFFFCB9h, B5
  1180E4CC  01002300                  SPMASK         S2
  1180E4D0  AA5C7E02          ||      MVK     .S2    0FFFFFCB9h, B4
  1180E4D4  01002300                  SPMASK         S2
  1180E4D8  EBBF5F02          ||      MVKH    .S2    0BF7F0000h, B4
  1180E4DC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180E4E0  A0101C09          ||      SPDP    .S1X   B7, A19:A18
  1180E4E4  672C                      SPMASK         1
  1180E4E6  06C4              ||      MV      .L1    A8, A6
  1180E4E8  604A1A00                  CMPGTDP .S1    A19:A18, A7:A6, A0
  1180E4EC  01002300                  SPMASK         S2
  1180E4F0  EABF9F02          ||      MVKH    .S2    3F7F0000h, B5
  1180E4F4  672C                      SPMASK         1
  1180E4F6  4692              ||      MV      .L1X   B4, A4
  1180E4F8  A3061CD2          ||[!A0] MV      .S2    B7, B4
  1180E4FC  040C40E4          .fphead n, l, W, BU, nobr, nosat, 0100010b
  1180E500  F20814C2          ||[A0]  MV      .D2    B5, B4
  1180E504  A2001004                  SPDP    .S2    B4, B9:B8
  1180E508  E62C                      SPMASK         2
  1180E50A  0794              ||      MV      .L2X   A8, B4
  1180E50C  00000000                  NOP
  1180E510  A20A5100                  CMPLTDP .S2    B9:B8, B21:B20, B0
  1180E514  00000000                  NOP
  1180E518  D91F9032            [!B0] MV      .L1X   B4, A5
  1180E51C  100088E0          .fphead n, h, W, BU, nobr, nosat, 0000100b
  1180E520  A0069022          ||[B0]  MV      .S1    A4, A5
  1180E524  0140430B                  SPKERNEL        45,0
  1180E528  7436D002          ||      STW     .D1    A5, *A20++(4)
  1180E52C  6E978002                  LDW     .D2    *B14(25Ch), B5  ; XREF OUT: 0x1182D764:dword_1182D764
  1180E530  6E930002                  LDW     .D2    *B14(24Ch), B4  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E534  6E960003                  LDW     .D2    *B14(258h), B6  ; XREF OUT: 0x1182D760:dword_1182D760
  1180E538  00400000                  NOP            3
  1180E53C  02AE1002                  MPYSP   .M2    B5, B4, B4
  1180E540  00200000                  NOP            2
  1180E544  90610000                  B       .S1    loc_1180E84C  ; XREF OUT: 0x1180E84C:loc_1180E84C
  1180E548  1A821805                  ADDSP   .L2    B4, B6, B10
  1180E54C  00400000                  NOP            3
  1180E550  7EA60005                  STW     .D2    B10, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
loc_1180E554:
  ; XREF IN: 0x1180E1F4(Code_Near_Jump)
  1180E554  2181C300                  BNOP    .S1    loc_1180E84C, 4  ; XREF OUT: 0x1180E84C:loc_1180E84C
  1180E558  DA1F2C05          ||      MV      .L2X   A11, B10
  1180E55C  7EA60005                  STW     .D2    B10, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
loc_1180E560:
  ; XREF IN: 0x1180E1E0(Code_Near_Jump)
  1180E560  28A0C001                  MVK     .S1    0FFFF8140h, A3
  1180E564  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11818140:unk_11818140
  1180E568  6E0C                      NOP
  1180E56A  C7B1                      MV      .L2X   A3, B5
  1180E56C  E6EA1403                  LDW     .D2    *B5[B7], B6
  1180E570  F4EA9405                  STW     .D2    A11, *B5[B7]
  1180E574  7C958005                  STW     .D2    A11, *B14(254h)  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180E578  10800E00                  B       .S1    sub_11815960  ; XREF OUT: 0x11815960:sub_11815960
  1180E57C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180E580  62618201                  ADDKPC  .S2    loc_1180E588, B3, 3  ; XREF OUT: 0x1180E588:loc_1180E588
  1180E584  58301C02                  ADD     .L1X   1, B7, A4
loc_1180E588:
  ; XREF IN: 0x1180E580(Code_Near_Jump)
  1180E588  7C9C0002                  STW     .D2    A4, *B14(270h)  ; XREF OUT: 0x1182D778:dword_1182D778
  1180E58C  2A604002                  MVK     .S2    0FFFF80C0h, B4
  1180E590  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118180C0:unk_118180C0
  1180E594  47CA                      MV      .L2    B4, B22
  1180E596  4096                      ADD     .L1X   4, B4, A4
  1180E598  13FA                      MVK     .S2    31, B4
  1180E59A  418E                      ADD     .L2    -4, B4, B4
  1180E59C  000000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180E5A0  670C                      SPLOOPD        1
  1180E5A2  6FDA              ||      MVC     .S2    B4, ILC
  1180E5A4  3C0C                      LDW     .D1    *A4++(4), A3
  1180E5A6  6E6C                      NOP            4
  1180E5A8  662E                      SPMASK         8
  1180E5AA  0FAB              ||      MV      .S2    B22, B5
  1180E5AC  C791              ||      MV      .L2X   A3, B4
  1180E5AE  66DC                      SPKERNEL        6,0
  1180E5B0  C51C              ||      STW     .D2    B4, *B5++(4)
  1180E5B2  E510                      STW     .D2    B6, *B5
  1180E5B4  06E5                      MV      .L1    A10, A7
  1180E5B6  16C5              ||      MV      .D1    A10, A6
  1180E5B8  A006A804          ||      MV      .S1    A10, A9
  1180E5BC  B10CE0E7          .fphead n, l, W, BU, nobr, nosat, 0111111b
  1180E5C0  D81F5804                  MV      .L1X   B22, A8
  1180E5C4  2A204004                  MVK     .S2    0FFFF8040h, B8
  1180E5C8  EAC00804                  MVKH    .S2    11810000h, B8  ; XREF OUT: 0x11818040:unk_11818040
  1180E5CC  00000000                  NOP
  1180E5D0  D81F200C                  MV      .L1X   B8, A24
  1180E5D4  5AA31C02                  MVK     .L2    7, B4
  1180E5D8  01A08301                  SPLOOPD        4
  1180E5DC  A2039006          ||      MVC     .S2    B4, ILC
  1180E5E0  01000F00                  SPMASK         L1,L2
  1180E5E4  5B00A104          ||      ADD     .L2    8, B8, B9
  1180E5E8  5900A101          ||      ADD     .L1    8, A8, A3
  1180E5EC  65572002          ||      LDDW    .D1    *A8++(10h), A5:A4
  1180E5F0  E6572002          ||      LDDW    .D2    *B8++(10h), B5:B4
  1180E5F4  65570C02                  LDDW    .D1    *A3++(10h), A5:A4
  1180E5F8  E6572402          ||      LDDW    .D2    *B9++(10h), B5:B4
  1180E5FC  00200000                  NOP            2
  1180E600  E62C                      SPMASK         2
  1180E602  87D4              ||      MV      .L2X   A9, B6
  1180E604  039E1008                  MPYSP   .M2X   B4, A4, B16
  1180E608  00BE9404          ||      MPYSP   .M1X   A5, B5, A9
  1180E60C  039E1003                  MPYSP   .M2X   B4, A4, B6
  1180E610  00BE1403          ||      MPYSP   .M1X   A5, B5, A6
  1180E614  E62C                      SPMASK         2
  1180E616  07F5              ||      MV      .L2X   A10, B7
  1180E618  00000000                  NOP
  1180E61C  010420E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  1180E620  1B021A03                  ADDSP   .L2    B16, B6, B6
  1180E624  18221903          ||      ADDSP   .L1    A9, A6, A6
  1180E628  0140C308                  SPKERNEL        49,0
  1180E62C  1BC29C03          ||      ADDSP   .L2    B6, B7, B7
  1180E630  18C29C03          ||      ADDSP   .L1    A6, A7, A7
  1180E634  6E6C                      NOP            4
  1180E636  C657                      MV      .L1X   B7, A10
  1180E638  D81F9801                  MV      .L1X   B6, A3
  1180E63C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180E640  18629801                  ADDSP   .L1    A3, A6, A3
  1180E644  00400000                  NOP            3
  1180E648  18E28C01                  ADDSP   .L1    A7, A3, A3
  1180E64C  00400000                  NOP            3
  1180E650  18428D01                  ADDSP   .L1    A10, A3, A3
  1180E654  00400000                  NOP            3
  1180E658  7C968001                  STW     .D2    A3, *B14(258h)  ; XREF OUT: 0x1182D760:dword_1182D760
  1180E65C  6E950002                  LDW     .D2    *B14(254h), B4  ; XREF OUT: 0x1182D75C:dword_1182D75C
  1180E660  00600000                  NOP            4
  1180E664  3A920C02                  SUBSP   .L2X   B4, A3, B4
  1180E668  00400000                  NOP            3
  1180E66C  7E930002                  STW     .D2    B4, *B14(24Ch)  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E670  6E988002                  LDW     .D2    *B14(260h), B5  ; XREF OUT: 0x1182D768:dword_1182D768
  1180E674  028E1403                  MPYSP   .M2    B4, B5, B6
  1180E678  00400000                  NOP            3
  1180E67C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180E680  7E940003                  STW     .D2    B6, *B14(250h)  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E684  DA0FD802                  MV      .L2    B22, B5
  1180E688  5800E301                  SUB     .L1    A24, 8, A3
  1180E68C  5AA32002                  MVK     .L2    8, B4
  1180E690  01A00302                  SPLOOPD        5
  1180E694  59A38004          ||      MVK     .L1    0, A9
  1180E698  A3039006          ||      MVC     .S2    B4, ILC
  1180E69C  00000000          ||      NOP
  1180E6A0  672C                      SPMASK         1
  1180E6A2  D005              ||      ADD     .L1    8, A3, A5
  1180E6A4  88FF2709          ||      SET     .S1    A9, 31, 31, A18
  1180E6A8  6537140A                  LDDW    .D1    *A5++(8), A21:A20
  1180E6AC  E637140A          ||      LDDW    .D2    *B5++(8), B21:B20
  1180E6B0  E72C                      SPMASK         3
  1180E6B2  F115              ||      ADD     .L2X   8, A3, B7
  1180E6B4  59800D04          ||      ADD     .L1    0Ch, A3, A8
  1180E6B8  F140CB01          ||      MVD     .M1    A18, A3
  1180E6BC  030320E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  1180E6C0  6E9A8008          ||      LDW     .D2    *B14(268h), B17  ; XREF OUT: 0x1182D770:dword_1182D770
  1180E6C4  6E940003                  LDW     .D2    *B14(250h), B6  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E6C8  00200000                  NOP            2
  1180E6CC  F1400F0B                  MVD     .M1    A3, A22
  1180E6D0  02CE5004          ||      MPYSP   .M2    B6, B20, B8
  1180E6D4  023E5202                  MPYSP   .M2X   B17, A20, B4
  1180E6D8  F240470A                  MVD     .M2    B17, B20
  1180E6DC  D81F4402                  MV      .L1X   B17, A4
  1180E6E0  018E5409                  MPYSP   .M1    A4, A21, A18
  1180E6E4  02CE5408          ||      MPYSP   .M2    B6, B21, B16
  1180E6E8  1A021109                  ADDSP   .L2    B8, B4, B18
  1180E6EC  00000000                  NOP
  1180E6F0  B08BD803                  XOR     .D1    A4, A22, A7
  1180E6F4  F140930B                  MVD     .M1    A4, A23
  1180E6F8  F240D309          ||      MVD     .M2    B20, B19
  1180E6FC  18524203                  ADDSP   .L1X   A18, B16, A6
  1180E700  6E0C                      NOP
  1180E702  4639                      MV      .L1X   B2, A17
  1180E704  88FFA709          ||      SET     .S1    A9, 31, 31, A19
  1180E708  F1401F08                  MVD     .M1    A7, A16
  1180E70C  4725              ||      MV      .L2    B2, B9
  1180E70E  6E0C                      NOP
  1180E710  A27E1A00                  CMPLTSP .S2X   B19, A6, B0
  1180E714  E3724E04                  XOR     .S2X   B19, A19, B8
  1180E718  D90F9831          ||[!B0] MV      .L1    A6, A3
  1180E71C  020028E1          .fphead n, h, W, BU, nobr, nosat, 0001001b
  1180E720  602E5E00          ||      CMPGTSP .S1    A17, A23, A0
  1180E724  F108DC21            [B0]  MV      .D1    A23, A3
  1180E728  DB0F24D2          ||[!A0] MV      .L2    B9, B4
  1180E72C  A2064CC2          ||[A0]  MV      .S2    B19, B4
  1180E730  A38E2000                  CMPLTSP .S2    B4, B8, B0
  1180E734  A06E4000          ||      CMPLTSP .S1    A3, A16, A0
  1180E738  A3062022            [B0]  MV      .S2    B8, B4
  1180E73C  A006C0C1          ||[A0]  MV      .S1    A16, A3
  1180E740  01404302                  SPKERNEL        36,0
  1180E744  F7561C02          ||      STW     .D2    B4, *B7++(8)
  1180E748  7456A001          ||      STW     .D1    A3, *A8++(8)
  1180E74C  C01EE101                  ADDAD   .D1    A24, 8, A3
  1180E750  C23ED902                  ADDAD   .D2    B22, 9, B5
  1180E754  5BA31802                  MVK     .L2    6, B4
  1180E758  01000000          ||      NOP
  1180E75C  00000000          ||      NOP
  1180E760  670E                      SPLOOPD        5
  1180E762  6FDA              ||      MVC     .S2    B4, ILC
  1180E764  58A38004          ||      MVK     .L1    0, A9
  1180E768  672C                      SPMASK         1
  1180E76A  D005              ||      ADD     .L1    8, A3, A5
  1180E76C  88FF2709          ||      SET     .S1    A9, 31, 31, A18
  1180E770  6537140A                  LDDW    .D1    *A5++(8), A21:A20
  1180E774  E637140A          ||      LDDW    .D2    *B5++(8), B21:B20
  1180E778  E72C                      SPMASK         3
  1180E77A  F115              ||      ADD     .L2X   8, A3, B7
  1180E77C  3330A0E8          .fphead n, l, W, BU, nobr, nosat, 1000101b
  1180E780  59800D04          ||      ADD     .L1    0Ch, A3, A8
  1180E784  F140CB01          ||      MVD     .M1    A18, A3
  1180E788  6E9A8008          ||      LDW     .D2    *B14(268h), B17  ; XREF OUT: 0x1182D770:dword_1182D770
  1180E78C  6E940003                  LDW     .D2    *B14(250h), B6  ; XREF OUT: 0x1182D758:dword_1182D758
  1180E790  00200000                  NOP            2
  1180E794  F1400F0B                  MVD     .M1    A3, A22
  1180E798  02CE5004          ||      MPYSP   .M2    B6, B20, B8
  1180E79C  023E5202                  MPYSP   .M2X   B17, A20, B4
  1180E7A0  F240470A                  MVD     .M2    B17, B20
  1180E7A4  D81F4402                  MV      .L1X   B17, A4
  1180E7A8  018E5409                  MPYSP   .M1    A4, A21, A18
  1180E7AC  02CE5408          ||      MPYSP   .M2    B6, B21, B16
  1180E7B0  1A021109                  ADDSP   .L2    B8, B4, B18
  1180E7B4  00000000                  NOP
  1180E7B8  B08BD803                  XOR     .D1    A4, A22, A7
  1180E7BC  F140930B                  MVD     .M1    A4, A23
  1180E7C0  F240D309          ||      MVD     .M2    B20, B19
  1180E7C4  18524203                  ADDSP   .L1X   A18, B16, A6
  1180E7C8  6E0C                      NOP
  1180E7CA  4639                      MV      .L1X   B2, A17
  1180E7CC  88FFA709          ||      SET     .S1    A9, 31, 31, A19
  1180E7D0  F1401F08                  MVD     .M1    A7, A16
  1180E7D4  4725              ||      MV      .L2    B2, B9
  1180E7D6  6E0C                      NOP
  1180E7D8  A27E1A00                  CMPLTSP .S2X   B19, A6, B0
  1180E7DC  200088E4          .fphead n, h, W, BU, nobr, nosat, 0100100b
  1180E7E0  E3724E04                  XOR     .S2X   B19, A19, B8
  1180E7E4  D90F9831          ||[!B0] MV      .L1    A6, A3
  1180E7E8  602E5E00          ||      CMPGTSP .S1    A17, A23, A0
  1180E7EC  F108DC21            [B0]  MV      .D1    A23, A3
  1180E7F0  DB0F24D2          ||[!A0] MV      .L2    B9, B4
  1180E7F4  A2064CC2          ||[A0]  MV      .S2    B19, B4
  1180E7F8  A38E2000                  CMPLTSP .S2    B4, B8, B0
  1180E7FC  A06E4000          ||      CMPLTSP .S1    A3, A16, A0
  1180E800  A3062022            [B0]  MV      .S2    B8, B4
  1180E804  A006C0C1          ||[A0]  MV      .S1    A16, A3
  1180E808  E65C                      SPKERNEL        36,0
  1180E80A  C53D              ||      STW     .D2    B4, *B7++(8)
  1180E80C  7456A001          ||      STW     .D1    A3, *A8++(8)
  1180E810  6E910000                  LDW     .D2    *B14(244h), B0  ; XREF OUT: 0x1182D74C:dword_1182D74C
  1180E814  6E930005                  LDW     .D2    *B14(24Ch), B10  ; XREF OUT: 0x1182D754:dword_1182D754
  1180E818  6E970002                  LDW     .D2    *B14(25Ch), B4  ; XREF OUT: 0x1182D764:dword_1182D764
  1180E81C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180E820  6E968002                  LDW     .D2    *B14(258h), B5  ; XREF OUT: 0x1182D760:dword_1182D760
  1180E824  00200000                  NOP            2
  1180E828  7EA60035            [!B0] STW     .D2    B10, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
  1180E82C  028E2822            [B0]  MPYSP   .M2    B4, B10, B4
  1180E830  6E2C                      NOP            2
  1180E832  8A05                      BNOP    .S1    loc_1180E84C, 0  ; XREF OUT: 0x1180E84C:loc_1180E84C
  1180E834  1A821425            [B0]  ADDSP   .L2    B4, B5, B10
  1180E838  00400000                  NOP            3
  1180E83C  008000E2          .fphead n, l, W, BU, br, nosat, 0010000b
  1180E840  7EA60025            [B0]  STW     .D2    B10, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
loc_1180E844:
  ; XREF IN: 0x1180E1D4(Code_Near_Jump)
  1180E844  DA1F2C05                  MV      .L2X   A11, B10
  1180E848  7EA60005                  STW     .D2    B10, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
loc_1180E84C:
  ; XREF IN: 0x1180E544(Code_Near_Jump), 0x1180E554(Code_Near_Jump), 0x1180E832(Code_Near_Jump)
  1180E84C  6EA50000                  LDW     .D2    *B14(294h), B0  ; XREF OUT: 0x1182D79C:dword_1182D79C
  1180E850  5AA30402                  MVK     .L2    1, B4
  1180E854  2830C205                  MVK     .S1    0FFFF8460h, A11
  1180E858  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11818460:unk_11818460
  1180E85C  D80F2C02                  MV      .L1    A11, A4
  1180E860  10040020            [B0]  B       .S1    loc_1180E880  ; XREF OUT: 0x1180E880:loc_1180E880
  1180E864  1045E43F            [!B0] B       .S1    sub_11800A88  ; XREF OUT: 0x11800A88:sub_11800A88
  1180E868  D80F2C05                  MV      .L1    A11, A10
  1180E86C  00400000                  NOP            3
  1180E870  7FA50002                  STW     .D2    B4, *B14(294h)  ; XREF OUT: 0x1182D79C:dword_1182D79C
  1180E874  62018601          ||      ADDKPC  .S2    loc_1180E878, B3, 0  ; XREF OUT: 0x1180E878:loc_1180E878
loc_1180E878:
  ; XREF IN: 0x1180E874(Code_Near_Jump)
  1180E878  93FCFD1F                  CALLP   .S2    sub_1180D844, B3  ; XREF OUT: 0x1180D844:sub_1180D844
  1180E87C  C0BE2802          ||      ADDAD   .D1    A10, 5, A4
loc_1180E880:
  ; XREF IN: 0x1180E860(Code_Near_Jump)
  1180E880  9022FE0F                  B       .S1    sub_1180D994  ; XREF OUT: 0x1180D994:sub_1180D994
  1180E884  62618301                  ADDKPC  .S2    loc_1180E88C, B3, 3  ; XREF OUT: 0x1180E88C:loc_1180E88C
  1180E888  0785                      MV      .L2    B10, B4
  1180E88A  8685              ||      MV      .L1    A11, A4
loc_1180E88C:
  ; XREF IN: 0x1180E884(Code_Near_Jump)
  1180E88C  7CA60002                  STW     .D2    A4, *B14(298h)  ; XREF OUT: 0x1182D7A0:dword_1182D7A0
  1180E890  D80F9007                  MV      .L1    A4, A15
loc_1180E894:
  ; XREF IN: 0x1180DAD4(Code_Near_Jump), 0x1180DB90(Code_Near_Jump), 0x1180E1B8(Code_Near_Jump)
  1180E894  534C8007                  ADDK    .S2    152, B15
  1180E898  8687              ||      MV      .L1    A15, A4
  1180E89A  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180E89C  100080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  1180E8A0  77C6                      LDDW    .D2    *++B15(8), A13:A12
  1180E8A2  7767                      LDW     .D2    *++B15(8), A14
  1180E8A4  F771                      LDW     .D2    *++B15(8), B3
  1180E8A6  6E2C                      NOP            2
  1180E8A8  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180E8AA  F767                      LDW     .D2    *++B15(8), A15
  1180E8AC  62A38C00                  BNOP    .S2    B3, 5
