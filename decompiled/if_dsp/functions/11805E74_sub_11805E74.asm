; ============================================================================
; Function: sub_11805E74
; Address:  0x11805E74 - 0x11806044 (size=464 bytes, chunks=1)
; Callees (1):
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
; ============================================================================

sub_11805E74:
  ; XREF IN: 0x118169BC(Data_Offset), 0x1182B76C(Data_Offset)
  11805E74  F654BC01                  STW     .D2    B3, *B15--(8)
  11805E78  281CB002                  MVK     .S1    6038h, A5
  11805E7C  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11805E80  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816038:unk_11816038
  11805E84  64029401                  LDW     .D1    *A5, A3
  11805E88  28683603                  MVK     .S1    6CD0h, A6
  11805E8C  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11816CD0:unk_11816CD0
  11805E90  6E2C                      NOP            2
  11805E92  3401                      STW     .D1    A3, *A6
  11805E94  74021402                  STW     .D1    A4, *A5
  11805E98  08189202                  EXTU    .S1    A4, 16, 24, A5
  11805E9C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11805EA0  08181103                  EXTU    .S1    A4, 8, 24, A6
  11805EA4  DBD91400                  CMPGTU  .L2X   6, A5, B0
  11805EA8  D80F9401          ||      MV      .L1    A5, A3
  11805EAC  AA347022            [B0]  MVK     .S2    0FFFFE069h, B4
  11805EB0  6A5C1D22            [B0]  MVKH    .S2    3AB80000h, B4
  11805EB4  38099433            [!B0] INTSPU  .L1    A5, A7
  11805EB8  58A30420            [B0]  MVK     .L1    1, A0
  11805EBC  AAD04F32            [!B0] MVK     .S2    0FFFF9FA1h, B4
  11805EC0  6A791C32            [!B0] MVKH    .S2    38F20000h, B4
  11805EC4  00000000                  NOP
  11805EC8  039E9C32            [!B0] MPYSP   .M2X   B4, A7, B5
  11805ECC  A9158033          ||[!B0] MVK     .S1    2Bh, A7
  11805ED0  2A8C6432          ||[!B0] MVK     .S2    0FFFFC918h, B4
  11805ED4  F96B1C30            [!B0] CMPLTU  .L1    A3, A7, A0
  11805ED8  EA1D1D32          ||[!B0] MVKH    .S2    3A3B0000h, B4
  11805EDC  38098CD1            [!A0] INTSPU  .L1    A3, A3
  11805EE0  A847DCD3            [!A0] MVK     .S1    0FFFFB88Fh, A7
  11805EE4  684D9CD3            [!A0] MVKH    .S1    389A0000h, A7
  11805EE8  1A821432            [!B0] ADDSP   .L2    B4, B5, B4
  11805EEC  00EE8CD1            [!A0] MPYSP   .M1    A7, A3, A3
  11805EF0  00200000                  NOP            2
  11805EF4  2A6308D2            [!A0] MVK     .S2    10C6h, B4
  11805EF8  EA921DD2            [!A0] MVKH    .S2    3B250000h, B4
  11805EFC  1A920CD2            [!A0] ADDSP   .L2X   B4, A3, B4
  11805F00  20A10100                  BNOP    .S1    loc_11805F04, 5  ; XREF OUT: 0x11805F04:loc_11805F04
loc_11805F04:
  ; XREF IN: 0x11805F00(Code_Near_Jump)
  11805F04  AAE1FA02                  MVK     .S2    0FFFFF5C3h, B5
  11805F08  6AF49F02                  MVKH    .S2    3FE80000h, B5
  11805F0C  02AE1002                  MPYSP   .M2    B5, B4, B4
  11805F10  00400000                  NOP            3
  11805F14  7E380102                  STW     .D2    B4, *B14(4E0h)  ; XREF OUT: 0x1182D9E8:dword_1182D9E8
  11805F18  38099801                  INTSPU  .L1    A6, A3
  11805F1C  A9F48403                  MVK     .S1    9E9h, A7
  11805F20  2ACCBB02          ||      MVK     .S2    7798h, B5
  11805F24  E9219D03                  MVKH    .S1    3A430000h, A7
  11805F28  6A159E02          ||      MVKH    .S2    3C2A0000h, B5
  11805F2C  AA132002                  MVK     .S2    4027h, B4
  11805F30  01EE8C03                  MPYSP   .M1    A7, A3, A7
  11805F34  6A461D02          ||      MVKH    .S2    3A8C0000h, B4
  11805F38  03BE8C02                  MPYSP   .M2X   B5, A3, B5
  11805F3C  2A4A4D03          ||      MVK     .S2    0FFFF9A94h, B6
  11805F40  AA558003                  MVK     .S2    0ABh, B7
  11805F44  EAE91F03                  MVKH    .S2    3FD30000h, B6
  11805F48  FAF91800                  CMPGTU  .L2X   B7, A6, B0
  11805F4C  1A921C02                  ADDSP   .L2X   B4, A7, B4
  11805F50  3AA21832            [!B0] SUBSP   .L2    B5, B6, B4
  11805F54  28ACFF01                  MVK     .S1    0FFFFFF58h, A3
  11805F58  E8BF9F01                  MVKH    .S1    3F7F0000h, A3
  11805F5C  00000000                  NOP
  11805F60  629E0C00                  CMPGTSP .S2X   B4, A3, B0
  11805F64  DA1F0C22            [B0]  MV      .L2X   A3, B4
  11805F68  7E3B0102                  STW     .D2    B4, *B14(4ECh)  ; XREF OUT: 0x1182D9F4:dword_1182D9F4
  11805F6C  F2FD                      MVK     .S1    255, A3
  11805F6E  E8C5                      CMPEQ   .L1    A6, A3, A0
  11805F70  58A380D1            [!A0] MVK     .L1    0, A3
  11805F74  3CE884D1            [!A0] STB     .D2    A3, *B14(4E8h)  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  11805F78  5AA384C2            [A0]  MVK     .L2    1, B5
  11805F7C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11805F80  3EE884C2            [A0]  STB     .D2    B5, *B14(4E8h)  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  11805F84  F2FD                      MVK     .S1    255, A3
  11805F86  E8A5                      CMPEQ   .L1    A5, A3, A0
  11805F88  5AA380D2            [!A0] MVK     .L2    0, B5
  11805F8C  3EE984D2            [!A0] STB     .D2    B5, *B14(4E9h)  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  11805F90  5AA384C2            [A0]  MVK     .L2    1, B5
  11805F94  3EE984C2            [A0]  STB     .D2    B5, *B14(4E9h)  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  11805F98  2867C401                  MVK     .S1    0FFFF88CEh, A3
  11805F9C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11805FA0  68A99F01                  MVKH    .S1    3F520000h, A3
  11805FA4  007E9001                  MPYSP   .M1X   A3, B4, A3
  11805FA8  00400000                  NOP            3
  11805FAC  7C378101                  STW     .D2    A3, *B14(4DCh)  ; XREF OUT: 0x1182D9E4:dword_1182D9E4
  11805FB0  2833B302                  MVK     .S1    6666h, A5
  11805FB4  68B39F02                  MVKH    .S1    3F660000h, A5
  11805FB8  00AE8C01                  MPYSP   .M1    A5, A3, A3
  11805FBC  00400000                  NOP            3
  11805FC0  7C398101                  STW     .D2    A3, *B14(4E4h)  ; XREF OUT: 0x1182D9EC:dword_1182D9EC
  11805FC4  596F9001                  AND     .L1    3, A4, A3
  11805FC8  292E6F02          ||      MVK     .S1    0FFFFDE5Ch, A4
  11805FCC  6E3D8102          ||      LDW     .D2    *B14(4F4h), B5  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  11805FD0  D96B0C00                  CMPLTU  .L1    3, A3, A0
  11805FD4  68C10802          ||      MVKH    .S1    11820000h, A4  ; XREF OUT: 0x1182DE5C:off_1182DE5C
  11805FD8  21810AC0            [A0]  BNOP    .S1    loc_11805FE8, 4  ; XREF OUT: 0x11805FE8:loc_11805FE8
  11805FDC  646A90D1          ||[!A0] LDW     .D1    *A4[A3], A3
  11805FE0  62130CD0            [!A0] B       .S2X   A3  ; XREF OUT: 0x11805FF0:loc_11805FF0, 0x11806004:loc_11806004, 0x11806020:loc_11806020, 0x1180603C:loc_1180603C
  11805FE4  00800000                  NOP            5
loc_11805FE8:
  ; XREF IN: 0x11805FD8(Code_Near_Jump)
  11805FE8  7E3E8102                  STW     .D2    B5, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11805FEC  20A11800                  BNOP    .S1    loc_11806040, 5  ; XREF OUT: 0x11806040:loc_11806040
loc_11805FF0:
  ; XREF IN: 0x11805FE0(Code_Near_Jump), 0x1182DE68(Data_Offset)
  11805FF0  2AB00402                  MVK     .S2    960h, B4
  11805FF4  13301F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11805FF8  58301402          ||      ADD     .L1X   1, B5, A4
  11805FFC  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11806000  20A11000                  BNOP    .S1    loc_11806040, 5  ; XREF OUT: 0x11806040:loc_11806040
loc_11806004:
  ; XREF IN: 0x11805FE0(Code_Near_Jump), 0x1182DE64(Data_Offset)
  11806004  2A580202                  MVK     .S2    4B0h, B4
  11806008  7A809402                  ADD     .L2    B4, B5, B5
  1180600C  2AB00402                  MVK     .S2    960h, B4
  11806010  132C1F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11806014  D81F1402          ||      MV      .L1X   B5, A4
  11806018  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  1180601C  20A11000                  BNOP    .S1    loc_11806040, 5  ; XREF OUT: 0x11806040:loc_11806040
loc_11806020:
  ; XREF IN: 0x11805FE0(Code_Near_Jump), 0x1182DE60(Data_Offset)
  11806020  2A840302                  MVK     .S2    708h, B4
  11806024  7A809402                  ADD     .L2    B4, B5, B5
  11806028  2AB00402                  MVK     .S2    960h, B4
  1180602C  13281F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11806030  D81F1402          ||      MV      .L1X   B5, A4
  11806034  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11806038  20A10800                  BNOP    .S1    loc_11806040, 5  ; XREF OUT: 0x11806040:loc_11806040
loc_1180603C:
  ; XREF IN: 0x11805FE0(Code_Near_Jump), 0x1182DE5C(Data_Offset)
  1180603C  7E3E8102                  STW     .D2    B5, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
loc_11806040:
  ; XREF IN: 0x11805FEC(Code_Near_Jump), 0x11806000(Code_Near_Jump), 0x1180601C(Code_Near_Jump), 0x11806038(Code_Near_Jump)
  11806040  F771                      LDW     .D2    *++B15(8), B3
  11806042  EFA1                      BNOP    .S2    B3, 5
