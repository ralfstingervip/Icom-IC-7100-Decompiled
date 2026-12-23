; ============================================================================
; Function: sub_1180CF38
; Address:  0x1180CF38 - 0x1180D1D0 (size=664 bytes, chunks=1)
; Callers (1):
;   <- 0x1180E1A8 (sub_1180DAC0) [Code_Near_Call]
; Callees (2):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180CF38:
  ; XREF IN: 0x1180E1A8(Code_Near_Call)
  1180CF38  F654BC01                  STW     .D2    B3, *B15--(8)
  1180CF3C  0000C0E3          .fphead n, l, W, BU, nobr, nosat, 0011110b
  1180CF40  F4223C05                  STW     .D2    A10, *B15(4)
  1180CF44  6E4C0100                  LDW     .D2    *B14(530h), B0  ; XREF OUT: 0x1182DA38:dword_1182DA38
  1180CF48  4646                      MV      .L1    A4, A10
  1180CF4A  6E4C                      NOP            3
  1180CF4C  21813A20            [B0]  BNOP    .S1    loc_1180CFB4, 4  ; XREF OUT: 0x1180CFB4:loc_1180CFB4
  1180CF50  5AA30432          ||[!B0] MVK     .L2    1, B4
  1180CF54  7E4C0132            [!B0] STW     .D2    B4, *B14(530h)  ; XREF OUT: 0x1182DA38:dword_1182DA38
  1180CF58  2964E201                  MVK     .S1    0FFFFC4C8h, A3
  1180CF5C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180CF60  5AA30002          ||      MVK     .L2    0, B4
  1180CF64  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181C4C8:unk_1181C4C8
  1180CF68  56020C02                  STH     .D1    B4, *A3
  1180CF6C  938A                      MVK     .S2    12, B5
  1180CF6E  D1B1                      ADD     .L2X   B5, A3, B5
  1180CF70  D6021402                  STH     .D2    B4, *B5
  1180CF74  2706                      MVK     .L2    0, B4
  1180CF76  E085              ||      ADD     .L1    4, A3, A6
  1180CF78  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180CF7C  000400E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
  1180CF80  4411                      STW     .D1    B4, *A6
  1180CF82  A606                      MVK     .L1    0, A5
  1180CF84  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  1180CF88  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180CF8C  68000002                  MVKH    .S1    0, A4
  1180CF90  44030C02                  STDW    .D1    A5:A4, *A3
  1180CF94  2BB03C02                  MVK     .S2    7960h, B4
  1180CF98  43E08302          ||      MVK     .D2    -1, B5
  1180CF9C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180CFA0  5A801403          ||      ADD     .L2    4, B5, B6
  1180CFA4  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  1180CFA8  C6031802                  STDW    .D2    B5:B4, *B6
  1180CFAC  30CF                      ADD     .L1    -2, A6, A3
  1180CFAE  CE82              ||      MV      .S1    A5, A4
  1180CFB0  34020C02                  STB     .D1    A4, *A3
loc_1180CFB4:
  ; XREF IN: 0x1180CF4C(Code_Near_Jump)
  1180CFB4  2E3C0500                  LDB     .D2    *B14(53Ch), B0  ; XREF OUT: 0x1182DA44:byte_1182DA44
  1180CFB8  6E450102                  LDW     .D2    *B14(514h), B4  ; XREF OUT: 0x1182DA1C:dword_1182DA1C
  1180CFBC  400000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180CFC0  6E468102                  LDW     .D2    *B14(518h), B5  ; XREF OUT: 0x1182DA20:dword_1182DA20
  1180CFC4  00200000                  NOP            2
  1180CFC8  20A11B30            [!B0] BNOP    .S1    loc_1180D02C, 5  ; XREF OUT: 0x1180D02C:loc_1180D02C
  1180CFCC  10A3E60F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180CFD0  2A5C6202                  MVK     .S2    0FFFFC4B8h, B4
  1180CFD4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181C4B8:off_1181C4B8
  1180CFD8  28646202                  MVK     .S1    0FFFFC4C8h, A4
  1180CFDC  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C4C8:unk_1181C4C8
  1180CFE0  62018101                  ADDKPC  .S2    loc_1180CFE4, B3, 0  ; XREF OUT: 0x1180CFE4:loc_1180CFE4
loc_1180CFE4:
  ; XREF IN: 0x1180CFE0(Code_Near_Jump)
  1180CFE4  5AA30002                  MVK     .L2    0, B4
  1180CFE8  3E3C0502                  STB     .D2    B4, *B14(53Ch)  ; XREF OUT: 0x1182DA44:byte_1182DA44
  1180CFEC  7E440102                  STW     .D2    B4, *B14(510h)  ; XREF OUT: 0x1182DA18:dword_1182DA18
  1180CFF0  7E450102                  STW     .D2    B4, *B14(514h)  ; XREF OUT: 0x1182DA1C:dword_1182DA1C
  1180CFF4  A8B89E01                  MVK     .S1    3D71h, A3
  1180CFF8  68459F01                  MVKH    .S1    3E8A0000h, A3
  1180CFFC  7C478101                  STW     .D2    A3, *B14(51Ch)  ; XREF OUT: 0x1182DA24:dword_1182DA24
  1180D000  7E480102                  STW     .D2    B4, *B14(520h)  ; XREF OUT: 0x1182DA28:dword_1182DA28
  1180D004  2AA9A402                  MVK     .S2    4952h, B5
  1180D008  EA0E9D02                  MVKH    .S2    3A1D0000h, B5
  1180D00C  7E498102                  STW     .D2    B5, *B14(524h)  ; XREF OUT: 0x1182DA2C:dword_1182DA2C
  1180D010  2AA9A402                  MVK     .S2    4952h, B5
  1180D014  EA8E9C02                  MVKH    .S2    391D0000h, B5
  1180D018  7E4A8102                  STW     .D2    B5, *B14(528h)  ; XREF OUT: 0x1182DA30:dword_1182DA30
  1180D01C  58A38001                  MVK     .L1    0, A3
  1180D020  88FD8E01                  SET     .S1    A3, 23, 29, A3
  1180D024  7C468101                  STW     .D2    A3, *B14(518h)  ; XREF OUT: 0x1182DA20:dword_1182DA20
  1180D028  DA1F8C02                  MV      .L2X   A3, B5
loc_1180D02C:
  ; XREF IN: 0x1180CFC8(Code_Near_Jump)
  1180D02C  2802B001                  MVK     .S1    6004h, A3
  1180D030  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816004:unk_11816004
  1180D034  64028C01                  LDW     .D1    *A3, A3
  1180D038  588F0C00                  AND     .L1    4, A3, A0
  1180D03C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180D040  20A161D0            [!A0] BNOP    .S1    loc_1180D1C4, 5  ; XREF OUT: 0x1180D1C4:loc_1180D1C4
  1180D044  28CDCC01                  MVK     .S1    0FFFF999Ah, A3
  1180D048  E84C9F01                  MVKH    .S1    3E990000h, A3
  1180D04C  006E2805                  MPYSP   .M1    A3, A10, A10
  1180D050  6E690003                  LDW     .D2    *B14(1A4h), B6  ; XREF OUT: 0x1182D6AC:dword_1182D6AC
  1180D054  02AE1002                  MPYSP   .M2    B5, B4, B4
  1180D058  00200000                  NOP            2
  1180D05C  02BEA803                  MPYSP   .M2X   B5, A10, B7
  1180D060  A28E1802                  CMPLTSP .S2    B4, B6, B4
  1180D064  00200000                  NOP            2
  1180D068  A2EE9803                  CMPLTSP .S2    B7, B6, B7
  1180D06C  DA2D1C03                  XOR     .L2    1, B7, B6
  1180D070  09C6                      AND     .L2    B6, B4, B0
  1180D072  1302              ||      MVK     .S2    0, B4
  1180D074  7E440132            [!B0] STW     .D2    B4, *B14(510h)  ; XREF OUT: 0x1182DA18:dword_1182DA18
  1180D078  5AA30022            [B0]  MVK     .L2    0, B4
  1180D07C  000100E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  1180D080  8AFD1222            [B0]  SET     .S2    B4, 23, 29, B4
  1180D084  7E440122            [B0]  STW     .D2    B4, *B14(510h)  ; XREF OUT: 0x1182DA18:dword_1182DA18
  1180D088  58A38021            [B0]  MVK     .L1    0, A3
  1180D08C  88FF8F21            [B0]  SET     .S1    A3, 31, 31, A3
  1180D090  00000000                  NOP
  1180D094  FABD8C22            [B0]  XOR     .L2X   B5, A3, B5
  1180D098  7E468122            [B0]  STW     .D2    B5, *B14(518h)  ; XREF OUT: 0x1182DA20:dword_1182DA20
  1180D09C  7C450105                  STW     .D2    A10, *B14(514h)  ; XREF OUT: 0x1182DA1C:dword_1182DA1C
  1180D0A0  90F1E60F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180D0A4  28646202                  MVK     .S1    0FFFFC4C8h, A4
  1180D0A8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C4C8:unk_1181C4C8
  1180D0AC  62418401                  ADDKPC  .S2    loc_1180D0B0, B3, 2  ; XREF OUT: 0x1180D0B0:loc_1180D0B0
loc_1180D0B0:
  ; XREF IN: 0x1180D0AC(Code_Near_Jump)
  1180D0B0  7C4E0102                  STW     .D2    A4, *B14(538h)  ; XREF OUT: 0x1182DA40:dword_1182DA40
  1180D0B4  A0001003                  SPDP    .S1    A4, A7:A6
  1180D0B8  F8040004                  SUB     .L1    A0, A0, A9:A8
  1180D0BC  A0CA2000                  CMPLTDP .S1    A7:A6, A9:A8, A0
  1180D0C0  5AA30002                  MVK     .L2    0, B4
  1180D0C4  8AFF13C2            [A0]  SET     .S2    B4, 31, 31, B4
  1180D0C8  00000000                  NOP
  1180D0CC  F89D10C2            [A0]  XOR     .L1X   A4, B4, A4
  1180D0D0  6E470102                  LDW     .D2    *B14(51Ch), B4  ; XREF OUT: 0x1182DA24:dword_1182DA24
  1180D0D4  6E490104                  LDW     .D2    *B14(524h), B8  ; XREF OUT: 0x1182DA2C:dword_1182DA2C
  1180D0D8  00400000                  NOP            3
  1180D0DC  A39E1000                  CMPLTSP .S2X   B4, A4, B0
  1180D0E0  6E480102          ||      LDW     .D2    *B14(520h), B4  ; XREF OUT: 0x1182DA28:dword_1182DA28
  1180D0E4  20A12020            [B0]  BNOP    .S1    loc_1180D120, 5  ; XREF OUT: 0x1180D120:loc_1180D120
  1180D0E8  6E4A0103                  LDW     .D2    *B14(528h), B6  ; XREF OUT: 0x1182DA30:dword_1182DA30
  1180D0EC  A605                      MVK     .L1    0, A3
  1180D0EE  A2F9                      SET     .S1    A3, 31, 31, A3
  1180D0F0  00000000                  NOP
  1180D0F4  FA9D8C02                  XOR     .L2X   B4, A3, B5
  1180D0F8  02CE9402                  MPYSP   .M2    B6, B5, B5
  1180D0FC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180D100  00400000                  NOP            3
  1180D104  1A829402                  ADDSP   .L2    B4, B5, B5
  1180D108  21613000                  BNOP    .S1    loc_1180D160, 3  ; XREF OUT: 0x1180D160:loc_1180D160
  1180D10C  AAB81E02          ||      MVK     .S2    3D71h, B4
  1180D110  6A451F02                  MVKH    .S2    3E8A0000h, B4
  1180D114  7F4D0102                  STW     .D2    B4, *B14(534h)  ; XREF OUT: 0x1182DA3C:dword_1182DA3C
  1180D118  6E0C              ||      NOP
  1180D11A  6E0C              ||      NOP
  1180D11C  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
loc_1180D120:
  ; XREF IN: 0x1180D0E4(Code_Near_Jump)
  1180D120  A606                      MVK     .L1    0, A5
  1180D122  1202              ||      MVK     .S1    0, A4
  1180D124  A2001002          ||      SPDP    .S2    B4, B5:B4
  1180D128  889D9602                  SET     .S1    A5, 20, 29, A5
  1180D12C  00000000                  NOP
  1180D130  BA931003                  SUBDP   .L2X   A5:A4, B5:B4, B7:B6
  1180D134  00A00000                  NOP            6
  1180D138  B2051903                  MPYSPDP .M2    B8, B7:B6, B7:B6
  1180D13C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180D140  00A00000                  NOP            6
  1180D144  1A831802                  ADDDP   .L2    B5:B4, B7:B6, B5:B4
  1180D148  00A00000                  NOP            6
  1180D14C  3A819402                  DPSP    .L2    B5:B4, B5
  1180D150  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  1180D154  68A69E01                  MVKH    .S1    3D4C0000h, A3
  1180D158  7C4D8101                  STW     .D2    A3, *B14(534h)  ; XREF OUT: 0x1182DA3C:dword_1182DA3C
  1180D15C  DA1F0C02                  MV      .L2X   A3, B4
loc_1180D160:
  ; XREF IN: 0x1180D108(Code_Near_Jump)
  1180D160  7E488102                  STW     .D2    B5, *B14(520h)  ; XREF OUT: 0x1182DA28:dword_1182DA28
  1180D164  7E470102                  STW     .D2    B4, *B14(51Ch)  ; XREF OUT: 0x1182DA24:dword_1182DA24
  1180D168  A606                      MVK     .L1    0, A5
  1180D16A  1202              ||      MVK     .S1    0, A4
  1180D16C  A2001402          ||      SPDP    .S2    B5, B5:B4
  1180D170  88BD9602                  SET     .S1    A5, 21, 29, A5
  1180D174  00000000                  NOP
  1180D178  A29A1000                  CMPLTDP .S2X   B5:B4, A5:A4, B0
  1180D17C  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180D180  00000000                  NOP
  1180D184  AA3C3032            [!B0] MVK     .S2    6079h, B4
  1180D188  EAC00832            [!B0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816079:unk_11816079
  1180D18C  96021032            [!B0] LDBU    .D2    *B4, B4
  1180D190  A83CB031            [!B0] MVK     .S1    6079h, A3
  1180D194  E8C08831            [!B0] MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816079:unk_11816079
  1180D198  00200000                  NOP            2
  1180D19C  8AA51032            [!B0] SET     .S2    B4, 5, 5, B4
  1180D1A0  36020C32            [!B0] STB     .D1    B4, *A3
  1180D1A4  A83CB021            [B0]  MVK     .S1    6079h, A3
  1180D1A8  E8C08821            [B0]  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816079:unk_11816079
  1180D1AC  14028C21            [B0]  LDBU    .D1    *A3, A3
  1180D1B0  AA3C3022            [B0]  MVK     .S2    6079h, B4
  1180D1B4  EAC00822            [B0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816079:unk_11816079
  1180D1B8  00200000                  NOP            2
  1180D1BC  C8A58C21            [B0]  CLR     .S1    A3, 5, 5, A3
  1180D1C0  B4029021            [B0]  STB     .D2    A3, *B4
loc_1180D1C4:
  ; XREF IN: 0x1180D040(Code_Near_Jump)
  1180D1C4  E4223C05                  LDW     .D2    *B15(4), A10
  1180D1C8  F771                      LDW     .D2    *++B15(8), B3
  1180D1CA  6E6C                      NOP            4
  1180D1CC  62A38C00                  BNOP    .S2    B3, 5
