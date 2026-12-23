; ============================================================================
; Function: sub_11805CC8
; Address:  0x11805CC8 - 0x11805E74 (size=428 bytes, chunks=1)
; Callees (1):
;   -> 0x11815960 (sub_11815960) [Code_Near_Call]
; ============================================================================

sub_11805CC8:
  11805CC8  F654BC01                  STW     .D2    B3, *B15--(8)
  11805CCC  281CB001                  MVK     .S1    6038h, A3
  11805CD0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816038:unk_11816038
  11805CD4  64020C03                  LDW     .D1    *A3, A6
  11805CD8  08181A02                  EXTU    .S1    A6, 16, 24, A4
  11805CDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11805CE0  08189902                  EXTU    .S1    A6, 8, 24, A5
  11805CE4  39099001                  INTSPU  .L1    A4, A3
  11805CE8  B36A              ||      MVK     .S2    43, B5
  11805CEA  69BE                      CMPGTU  .L2X   B5, A4, B0
  11805CEC  D9C91000          ||      CMPGTU  .L1    6, A4, A0
  11805CF0  AA347002          ||      MVK     .S2    0FFFFE069h, B4
  11805CF4  3B1990D2            [!A0] INTSPU  .L2X   A4, B5
  11805CF8  A9D0CFD3          ||[!A0] MVK     .S1    0FFFF9FA1h, A7
  11805CFC  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11805D00  AA475CD3          ||[!A0] MVK     .S2    0FFFFB88Fh, B6
  11805D04  930600C0            [A0]  B       .S2    loc_11805D34  ; XREF OUT: 0x11805D34:loc_11805D34
  11805D08  68799CD3          ||[!A0] MVKH    .S1    38F20000h, A7
  11805D0C  01EE8C01                  MPYSP   .M1    A7, A3, A3
  11805D10  6A4D1CD3          ||[!A0] MVKH    .S2    389A0000h, B6
  11805D14  6A5C1D02                  MVKH    .S2    3AB80000h, B4
  11805D18  03CE94D2            [!A0] MPYSP   .M2    B6, B5, B5
  11805D1C  2A8C64D2          ||[!A0] MVK     .S2    0FFFFC918h, B4
  11805D20  EA1D1DD2            [!A0] MVKH    .S2    3A3B0000h, B4
  11805D24  2A6388DF            [!A0] MVK     .S2    10C6h, B31
  11805D28  EB929D0F                  MVKH    .S2    3B250000h, B31
  11805D2C  1A920C02          ||      ADDSP   .L2X   B4, A3, B4
  11805D30  1AE21732            [!B0] ADDSP   .L2    B31, B5, B4
loc_11805D34:
  ; XREF IN: 0x11805D04(Code_Near_Jump)
  11805D34  AAE1FA02                  MVK     .S2    0FFFFF5C3h, B5
  11805D38  6AF49F02                  MVKH    .S2    3FE80000h, B5
  11805D3C  00000000                  NOP
  11805D40  02AE1002                  MPYSP   .M2    B5, B4, B4
  11805D44  00400000                  NOP            3
  11805D48  7E380102                  STW     .D2    B4, *B14(4E0h)  ; XREF OUT: 0x1182D9E8:dword_1182D9E8
  11805D4C  38099401                  INTSPU  .L1    A5, A3
  11805D50  A9F48403                  MVK     .S1    9E9h, A7
  11805D54  2ACCBB02          ||      MVK     .S2    7798h, B5
  11805D58  E9219D03                  MVKH    .S1    3A430000h, A7
  11805D5C  6A159E02          ||      MVKH    .S2    3C2A0000h, B5
  11805D60  AA132002                  MVK     .S2    4027h, B4
  11805D64  01EE8C03                  MPYSP   .M1    A7, A3, A7
  11805D68  6A461D02          ||      MVKH    .S2    3A8C0000h, B4
  11805D6C  03BE0C03                  MPYSP   .M2X   B5, A3, B6
  11805D70  B36E              ||      MVK     .S2    171, B5
  11805D72  E9BE                      CMPGTU  .L2X   B5, A5, B0
  11805D74  2A4ACD03                  MVK     .S2    0FFFF9A94h, B7
  11805D78  EAE99F03                  MVKH    .S2    3FD30000h, B7
  11805D7C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11805D80  1A921C02                  ADDSP   .L2X   B4, A7, B4
  11805D84  3AC21C32            [!B0] SUBSP   .L2    B6, B7, B4
  11805D88  28ACFF01                  MVK     .S1    0FFFFFF58h, A3
  11805D8C  E8BF9F01                  MVKH    .S1    3F7F0000h, A3
  11805D90  00000000                  NOP
  11805D94  629E0C00                  CMPGTSP .S2X   B4, A3, B0
  11805D98  DA1F0C22            [B0]  MV      .L2X   A3, B4
  11805D9C  7E3B0102                  STW     .D2    B4, *B14(4ECh)  ; XREF OUT: 0x1182D9F4:dword_1182D9F4
  11805DA0  F2FD                      MVK     .S1    255, A3
  11805DA2  E8A5                      CMPEQ   .L1    A5, A3, A0
  11805DA4  58A380D1            [!A0] MVK     .L1    0, A3
  11805DA8  3CE884D1            [!A0] STB     .D2    A3, *B14(4E8h)  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  11805DAC  5AA384C2            [A0]  MVK     .L2    1, B5
  11805DB0  3EE884C2            [A0]  STB     .D2    B5, *B14(4E8h)  ; XREF OUT: 0x1182D9F0:byte_1182D9F0
  11805DB4  F2FD                      MVK     .S1    255, A3
  11805DB6  E885                      CMPEQ   .L1    A4, A3, A0
  11805DB8  5AA380D2            [!A0] MVK     .L2    0, B5
  11805DBC  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  11805DC0  3EE984D2            [!A0] STB     .D2    B5, *B14(4E9h)  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  11805DC4  5AA384C2            [A0]  MVK     .L2    1, B5
  11805DC8  3EE984C2            [A0]  STB     .D2    B5, *B14(4E9h)  ; XREF OUT: 0x1182D9F1:byte_1182D9F1
  11805DCC  2867C401                  MVK     .S1    0FFFF88CEh, A3
  11805DD0  68A99F01                  MVKH    .S1    3F520000h, A3
  11805DD4  007E9001                  MPYSP   .M1X   A3, B4, A3
  11805DD8  00400000                  NOP            3
  11805DDC  7C378101                  STW     .D2    A3, *B14(4DCh)  ; XREF OUT: 0x1182D9E4:dword_1182D9E4
  11805DE0  28333302                  MVK     .S1    6666h, A4
  11805DE4  68B31F02                  MVKH    .S1    3F660000h, A4
  11805DE8  008E8C01                  MPYSP   .M1    A4, A3, A3
  11805DEC  00400000                  NOP            3
  11805DF0  7C398101                  STW     .D2    A3, *B14(4E4h)  ; XREF OUT: 0x1182D9EC:dword_1182D9EC
  11805DF4  29266F02                  MVK     .S1    0FFFFDE4Ch, A4
  11805DF8  596F9801          ||      AND     .L1    3, A6, A3
  11805DFC  6E3D8102          ||      LDW     .D2    *B14(4F4h), B5  ; XREF OUT: 0x1182D9FC:dword_1182D9FC
  11805E00  D96B0C00                  CMPLTU  .L1    3, A3, A0
  11805E04  68C10802          ||      MVKH    .S1    11820000h, A4  ; XREF OUT: 0x1182DE4C:off_1182DE4C
  11805E08  218106C0            [A0]  BNOP    .S1    loc_11805E18, 4  ; XREF OUT: 0x11805E18:loc_11805E18
  11805E0C  646A90D1          ||[!A0] LDW     .D1    *A4[A3], A3
  11805E10  62130CD0            [!A0] B       .S2X   A3  ; XREF OUT: 0x11805E20:loc_11805E20, 0x11805E34:loc_11805E34, 0x11805E50:loc_11805E50, 0x11805E6C:loc_11805E6C
  11805E14  00800000                  NOP            5
loc_11805E18:
  ; XREF IN: 0x11805E08(Code_Near_Jump)
  11805E18  7E3E8102                  STW     .D2    B5, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11805E1C  20A11C00                  BNOP    .S1    loc_11805E70, 5  ; XREF OUT: 0x11805E70:loc_11805E70
loc_11805E20:
  ; XREF IN: 0x11805E10(Code_Near_Jump), 0x1182DE58(Data_Offset)
  11805E20  2AB00402                  MVK     .S2    960h, B4
  11805E24  13681F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11805E28  58301402          ||      ADD     .L1X   1, B5, A4
  11805E2C  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11805E30  20A11400                  BNOP    .S1    loc_11805E70, 5  ; XREF OUT: 0x11805E70:loc_11805E70
loc_11805E34:
  ; XREF IN: 0x11805E10(Code_Near_Jump), 0x1182DE54(Data_Offset)
  11805E34  2A580202                  MVK     .S2    4B0h, B4
  11805E38  7A809402                  ADD     .L2    B4, B5, B5
  11805E3C  2AB00402                  MVK     .S2    960h, B4
  11805E40  13641F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11805E44  D81F1402          ||      MV      .L1X   B5, A4
  11805E48  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11805E4C  20A10C00                  BNOP    .S1    loc_11805E70, 5  ; XREF OUT: 0x11805E70:loc_11805E70
loc_11805E50:
  ; XREF IN: 0x11805E10(Code_Near_Jump), 0x1182DE50(Data_Offset)
  11805E50  2A840302                  MVK     .S2    708h, B4
  11805E54  7A809402                  ADD     .L2    B4, B5, B5
  11805E58  2AB00402                  MVK     .S2    960h, B4
  11805E5C  13641F10                  CALLP   .S2    sub_11815960, B3  ; XREF OUT: 0x11815960:sub_11815960
  11805E60  D81F1402          ||      MV      .L1X   B5, A4
  11805E64  7C3E0102                  STW     .D2    A4, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
  11805E68  20A10800                  BNOP    .S1    loc_11805E70, 5  ; XREF OUT: 0x11805E70:loc_11805E70
loc_11805E6C:
  ; XREF IN: 0x11805E10(Code_Near_Jump), 0x1182DE4C(Data_Offset)
  11805E6C  7E3E8102                  STW     .D2    B5, *B14(4F8h)  ; XREF OUT: 0x1182DA00:dword_1182DA00
loc_11805E70:
  ; XREF IN: 0x11805E1C(Code_Near_Jump), 0x11805E30(Code_Near_Jump), 0x11805E4C(Code_Near_Jump), 0x11805E68(Code_Near_Jump)
  11805E70  F771                      LDW     .D2    *++B15(8), B3
  11805E72  EFA1                      BNOP    .S2    B3, 5
