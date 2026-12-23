; ============================================================================
; Function: sub_11800CB8
; Address:  0x11800CB8 - 0x11800DC8 (size=272 bytes, chunks=1)
; ============================================================================

sub_11800CB8:
  11800CB8  6EE70002                  LDW     .D2    *B14(39Ch), B4  ; XREF OUT: 0x1182D8A4:dword_1182D8A4
  11800CBC  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11800CC0  00600000                  NOP            4
  11800CC4  029E9002                  MPYSP   .M2X   B4, A4, B5
  11800CC8  00400000                  NOP            3
  11800CCC  220F1403                  ABSSP   .S2    B5, B6
  11800CD0  6EF50002                  LDW     .D2    *B14(3D4h), B4  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
  11800CD4  A28E1800                  CMPLTSP .S2    B4, B6, B0
  11800CD8  20A12820            [B0]  BNOP    .S1    loc_11800D10, 5  ; XREF OUT: 0x11800D10:loc_11800D10
  11800CDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11800CE0  3A821804                  SUBSP   .L2    B4, B6, B8
  11800CE4  2AA9A403                  MVK     .S2    4952h, B7
  11800CE8  3A821803                  SUBSP   .L2    B4, B6, B6
  11800CEC  EACE9C03                  MVKH    .S2    399D0000h, B7
  11800CF0  02EE2004                  MPYSP   .M2    B7, B8, B8
  11800CF4  00000000                  NOP
  11800CF8  02EE9803                  MPYSP   .M2    B7, B6, B7
  11800CFC  900A0000                  B       .S1    loc_11800D34  ; XREF OUT: 0x11800D34:loc_11800D34
  11800D00  3A822003                  SUBSP   .L2    B4, B8, B6
  11800D04  00200000                  NOP            2
  11800D08  3A821C02                  SUBSP   .L2    B4, B7, B4
  11800D0C  7EF50003                  STW     .D2    B6, *B14(3D4h)  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
loc_11800D10:
  ; XREF IN: 0x11800CD8(Code_Near_Jump)
  11800D10  3A821803                  SUBSP   .L2    B4, B6, B6
  11800D14  AA66E603                  MVK     .S2    0FFFFCCCDh, B7
  11800D18  6A269F03                  MVKH    .S2    3E4C0000h, B7
  11800D1C  00000000                  NOP
  11800D20  02EE1803                  MPYSP   .M2    B7, B6, B6
  11800D24  00400000                  NOP            3
  11800D28  3A821802                  SUBSP   .L2    B4, B6, B4
  11800D2C  00400000                  NOP            3
  11800D30  7EF50002                  STW     .D2    B4, *B14(3D4h)  ; XREF OUT: 0x1182D8DC:dword_1182D8DC
loc_11800D34:
  ; XREF IN: 0x11800CFC(Code_Near_Jump)
  11800D34  6EF40003                  LDW     .D2    *B14(3D0h), B6  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  11800D38  028E1802                  MPYSP   .M2    B4, B6, B4
  11800D3C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11800D40  A8550202                  MVK     .S1    4ABh, A4
  11800D44  E8851E02                  MVKH    .S1    3D0B0000h, A4
  11800D48  2ACD4C04                  MVK     .S2    0FFFF999Ah, B8
  11800D4C  EA4C1F04                  MVKH    .S2    3E990000h, B8
  11800D50  B8929001                  SUBSP   .L1X   B4, A4, A3
  11800D54  B8929002                  SUBSP   .L1X   B4, A4, A5
  11800D58  629E1000                  CMPGTSP .S2X   B4, A4, B0
  11800D5C  00000000                  NOP
  11800D60  007E9801                  MPYSP   .M1X   A3, B6, A3
  11800D64  00000000                  NOP
  11800D68  03DE9403                  MPYSP   .M2X   B6, A5, B7
  11800D6C  A847E102          ||      MVK     .S1    0FFFFC28Fh, A5
  11800D70  E83A9E02                  MVKH    .S1    3C750000h, A5
  11800D74  00AE8C01                  MPYSP   .M1    A5, A3, A3
  11800D78  00000000                  NOP
  11800D7C  020E9D03                  MPYSP   .M2    B8, B7, B7
  11800D80  00200000                  NOP            2
  11800D84  3AD20C33            [!B0] SUBSP   .L2X   B6, A3, B6
  11800D88  3AC21C23            [B0]  SUBSP   .L2    B6, B7, B6
  11800D8C  00600000                  NOP            4
  11800D90  609E1800                  CMPGTSP .S1X   A4, B6, A0
  11800D94  DA1F10C3            [A0]  MV      .L2X   A4, B6
  11800D98  5AA30002                  MVK     .L2    0, B4
  11800D9C  8AFD1202                  SET     .S2    B4, 23, 29, B4
  11800DA0  62CE1000                  CMPGTSP .S2    B6, B4, B0
  11800DA4  7EF40033            [!B0] STW     .D2    B6, *B14(3D0h)  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  11800DA8  DB0F1023            [B0]  MV      .L2    B4, B6
  11800DAC  7EF40022          ||[B0]  STW     .D2    B4, *B14(3D0h)  ; XREF OUT: 0x1182D8D8:dword_1182D8D8
  11800DB0  02CE1402                  MPYSP   .M2    B6, B5, B4
  11800DB4  28649201                  MVK     .S1    24C8h, A3
  11800DB8  E80FA001                  MVKH    .S1    401F0000h, A3
  11800DBC  00200000                  NOP            2
  11800DC0  007E1002                  MPYSP   .M1X   A3, B4, A4
  11800DC4  62A38C00                  BNOP    .S2    B3, 5
