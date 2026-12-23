; ============================================================================
; Function: sub_11811C2C
; Address:  0x11811C2C - 0x11811F60 (size=820 bytes, chunks=1)
; Callers (2):
;   <- 0x11811C18 (sub_11811BA8) [Code_Near_Jump]
;   <- 0x11811FD8 (dsp_init) [Code_Near_Call]
; Callees (1):
;   -> 0x11806628 (sub_11806628) [Code_Near_Call]
; ============================================================================

sub_11811C2C:
  ; XREF IN: 0x11811FD8(Code_Near_Call)
  11811C2C  F654BC01                  STW     .D2    B3, *B15--(8)
  11811C30  2A003002                  MVK     .S2    6000h, B4
  11811C34  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816000:unk_11816000
  11811C38  A605              ||      MVK     .L1    0, A3
  11811C3A  3500                      STW     .D2    A3, *B4
  11811C3C  0000E0E8          .fphead n, l, W, BU, nobr, nosat, 1000111b
  11811C40  A605                      MVK     .L1    0, A3
  11811C42  A219                      SET     .S1    A3, 24, 24, A3
  11811C44  4186              ||      ADD     .L2    4, B4, B4
  11811C46  3500                      STW     .D2    A3, *B4
  11811C48  ABFFFF02                  MVK     .S2    0FFFFFFFFh, B5
  11811C4C  4186              ||      ADD     .L2    4, B4, B4
  11811C4E  5510                      STW     .D2    B5, *B4
  11811C50  4186                      ADD     .L2    4, B4, B4
  11811C52  5510                      STW     .D2    B5, *B4
  11811C54  AAFFFF04                  MVK     .S2    0FFFFFFFFh, B9
  11811C58  EB7F9104                  MVKH    .S2    22FF0000h, B9
  11811C5C  020060E3          .fphead n, l, W, BU, nobr, nosat, 0011011b
  11811C60  5A801002          ||      ADD     .L2    4, B4, B4
  11811C64  F6029004                  STW     .D2    B9, *B4
  11811C68  5B202408                  ADD     .L2    1, B9, B16
  11811C6C  A2811002          ||      ADD     .S2    4, B4, B4
  11811C70  F6021008                  STW     .D2    B16, *B4
  11811C74  2606                      MVK     .L1    0, A4
  11811C76  4186                      ADD     .L2    4, B4, B4
  11811C78  68001202          ||      MVKH    .S1    24000000h, A4
  11811C7C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811C80  F4021002                  STW     .D2    A4, *B4
  11811C84  5AA38008                  MVK     .L2    0, B17
  11811C88  6B809208                  MVKH    .S2    25000000h, B17
  11811C8C  5A801002          ||      ADD     .L2    4, B4, B4
  11811C90  F6029008                  STW     .D2    B17, *B4
  11811C94  A606                      MVK     .L1    0, A5
  11811C96  4186                      ADD     .L2    4, B4, B4
  11811C98  68809302          ||      MVKH    .S1    27000000h, A5
  11811C9C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811CA0  F4029002                  STW     .D2    A5, *B4
  11811CA4  AAAA2A09                  MVK     .S2    5555h, B18
  11811CA8  6B002009                  MVKH    .S2    40000000h, B18
  11811CAC  5A801002          ||      ADD     .L2    4, B4, B4
  11811CB0  F6021009                  STW     .D2    B18, *B4
  11811CB4  2607                      MVK     .L1    0, A6
  11811CB6  4186                      ADD     .L2    4, B4, B4
  11811CB8  68802003          ||      MVKH    .S1    41000000h, A6
  11811CBC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811CC0  F4021003                  STW     .D2    A6, *B4
  11811CC4  5AA38009                  MVK     .L2    0, B19
  11811CC8  6B00A109                  MVKH    .S2    42000000h, B19
  11811CCC  5A801002          ||      ADD     .L2    4, B4, B4
  11811CD0  F6029009                  STW     .D2    B19, *B4
  11811CD4  A607                      MVK     .L1    0, A7
  11811CD6  4186                      ADD     .L2    4, B4, B4
  11811CD8  6880A103          ||      MVKH    .S1    43000000h, A7
  11811CDC  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11811CE0  F4029003                  STW     .D2    A7, *B4
  11811CE4  5AA3000A                  MVK     .L2    0, B20
loc_11811CE8:
  ; XREF IN: 0x11811C18(Code_Near_Jump)
  11811CE8  6B00240A                  MVKH    .S2    48000000h, B20
  11811CEC  5A801002          ||      ADD     .L2    4, B4, B4
  11811CF0  4510                      STW     .D2    B4, *B4
  11811CF2  2607                      MVK     .L1    0, A6
  11811CF4  6980240B                  MVKH    .S1    49000000h, A22
  11811CF8  5A801002          ||      ADD     .L2    4, B4, B4
  11811CFC  000008E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
  11811D00  6500                      STW     .D2    A6, *B4
  11811D02  A706                      MVK     .L2    0, B5
  11811D04  6B00A50A                  MVKH    .S2    4A000000h, B21
  11811D08  5A801002          ||      ADD     .L2    4, B4, B4
  11811D0C  5510                      STW     .D2    B5, *B4
  11811D0E  A606                      MVK     .L1    0, A5
  11811D10  6980A50A                  MVKH    .S1    4B000000h, A21
  11811D14  5A801002          ||      ADD     .L2    4, B4, B4
  11811D18  5500                      STW     .D2    A5, *B4
  11811D1A  2707                      MVK     .L2    0, B6
  11811D1C  000028E9          .fphead n, h, W, BU, nobr, nosat, 1001001b
  11811D20  6B00260B                  MVKH    .S2    4C000000h, B22
  11811D24  5A801002          ||      ADD     .L2    4, B4, B4
  11811D28  6510                      STW     .D2    B6, *B4
  11811D2A  2606                      MVK     .L1    0, A4
  11811D2C  6980260A                  MVKH    .S1    4D000000h, A20
  11811D30  5A801002          ||      ADD     .L2    4, B4, B4
  11811D34  F402100A                  STW     .D2    A20, *B4
  11811D38  5AA38002                  MVK     .L2    0, B5
  11811D3C  000088E0          .fphead n, h, W, BU, nobr, nosat, 0000100b
  11811D40  6B00A702                  MVKH    .S2    4E000000h, B5
  11811D44  4186              ||      ADD     .L2    4, B4, B4
  11811D46  5510                      STW     .D2    B5, *B4
  11811D48  58A38009                  MVK     .L1    0, A19
  11811D4C  6980A709                  MVKH    .S1    4F000000h, A19
  11811D50  5A801002          ||      ADD     .L2    4, B4, B4
  11811D54  F4029009                  STW     .D2    A19, *B4
  11811D58  2707                      MVK     .L2    0, B6
  11811D5A  4186                      ADD     .L2    4, B4, B4
  11811D5C  002040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11811D60  6A803003          ||      MVKH    .S2    61000000h, B6
  11811D64  F6021003                  STW     .D2    B6, *B4
  11811D68  58A30009                  MVK     .L1    0, A18
  11811D6C  69003109                  MVKH    .S1    62000000h, A18
  11811D70  5A801002          ||      ADD     .L2    4, B4, B4
  11811D74  F4021009                  STW     .D2    A18, *B4
  11811D78  A707                      MVK     .L2    0, B7
  11811D7A  4186                      ADD     .L2    4, B4, B4
  11811D7C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11811D80  6A80B503          ||      MVKH    .S2    6B000000h, B7
  11811D84  F6029003                  STW     .D2    B7, *B4
  11811D88  58A38008                  MVK     .L1    0, A17
  11811D8C  6900C008                  MVKH    .S1    80000000h, A17
  11811D90  5A801002          ||      ADD     .L2    4, B4, B4
  11811D94  1500                      STW     .D2    A1, *B4
  11811D96  2604                      MVK     .L1    0, A0
  11811D98  69804008                  MVKH    .S1    81000000h, A16
  11811D9C  000008E4          .fphead n, h, W, BU, nobr, nosat, 0100000b
  11811DA0  5A801002          ||      ADD     .L2    4, B4, B4
  11811DA4  F4021008                  STW     .D2    A16, *B4
  11811DA8  5AA30004                  MVK     .L2    0, B8
  11811DAC  6B007004                  MVKH    .S2    0E0000000h, B8
  11811DB0  5A801002          ||      ADD     .L2    4, B4, B4
  11811DB4  F6021004                  STW     .D2    B8, *B4
  11811DB8  284C3604                  MVK     .S1    6C98h, A8
  11811DBC  E9C00804                  MVKH    .S1    11810000h, A8  ; XREF OUT: 0x11816C98:unk_11816C98
  11811DC0  58A38004          ||      MVK     .L1    0, A9
  11811DC4  7402A004                  STW     .D1    A9, *A8
  11811DC8  58802004                  ADD     .L1    4, A8, A8
  11811DCC  7402A001                  STW     .D1    A3, *A8
  11811DD0  5980A001                  ADD     .L1    4, A8, A3
  11811DD4  A8FF7F04          ||      MVK     .S1    0FFFFFFFFh, A8
  11811DD8  74020C04                  STW     .D1    A8, *A3
  11811DDC  DB1F2002                  MV      .L2X   A8, B4
  11811DE0  58808C01          ||      ADD     .L1    4, A3, A3
  11811DE4  76020C02                  STW     .D1    B4, *A3
  11811DE8  8784                      MV      .L2    B9, B4
  11811DEA  B085              ||      ADD     .L1    4, A3, A3
  11811DEC  76020C02                  STW     .D1    B4, *A3
  11811DF0  58808C01                  ADD     .L1    4, A3, A3
  11811DF4  76020C08                  STW     .D1    B16, *A3
  11811DF8  58808C01                  ADD     .L1    4, A3, A3
  11811DFC  100080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11811E00  74020C02                  STW     .D1    A4, *A3
  11811E04  58808C01                  ADD     .L1    4, A3, A3
  11811E08  76028C08                  STW     .D1    B17, *A3
  11811E0C  58808C01                  ADD     .L1    4, A3, A3
  11811E10  74028C02                  STW     .D1    A5, *A3
  11811E14  58808C01                  ADD     .L1    4, A3, A3
  11811E18  76020C09                  STW     .D1    B18, *A3
  11811E1C  58808C01                  ADD     .L1    4, A3, A3
  11811E20  74020C03                  STW     .D1    A6, *A3
  11811E24  58808C01                  ADD     .L1    4, A3, A3
  11811E28  76028C09                  STW     .D1    B19, *A3
  11811E2C  58808C01                  ADD     .L1    4, A3, A3
  11811E30  74028C03                  STW     .D1    A7, *A3
  11811E34  58808C01                  ADD     .L1    4, A3, A3
  11811E38  76020C0A                  STW     .D1    B20, *A3
  11811E3C  58808C01                  ADD     .L1    4, A3, A3
  11811E40  74020C0B                  STW     .D1    A22, *A3
  11811E44  58808C01                  ADD     .L1    4, A3, A3
  11811E48  76028C0A                  STW     .D1    B21, *A3
  11811E4C  58808C01                  ADD     .L1    4, A3, A3
  11811E50  74028C0A                  STW     .D1    A21, *A3
  11811E54  58808C01                  ADD     .L1    4, A3, A3
  11811E58  76020C0B                  STW     .D1    B22, *A3
  11811E5C  58808C01                  ADD     .L1    4, A3, A3
  11811E60  74020C0A                  STW     .D1    A20, *A3
  11811E64  58808C01                  ADD     .L1    4, A3, A3
  11811E68  76028C02                  STW     .D1    B5, *A3
  11811E6C  58808C01                  ADD     .L1    4, A3, A3
  11811E70  74028C09                  STW     .D1    A19, *A3
  11811E74  58808C01                  ADD     .L1    4, A3, A3
  11811E78  76020C03                  STW     .D1    B6, *A3
  11811E7C  59800C02                  ADD     .L1    4, A3, A4
  11811E80  0E69              ||      MV      .S1    A18, A3
  11811E82  3400                      STW     .D1    A3, *A4
  11811E84  58809001                  ADD     .L1    4, A4, A3
  11811E88  76028C03                  STW     .D1    B7, *A3
  11811E8C  58808C01                  ADD     .L1    4, A3, A3
  11811E90  74028C08                  STW     .D1    A17, *A3
  11811E94  58808C01                  ADD     .L1    4, A3, A3
  11811E98  74020C08                  STW     .D1    A16, *A3
  11811E9C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11811EA0  58808C01                  ADD     .L1    4, A3, A3
  11811EA4  76020C04                  STW     .D1    B8, *A3
  11811EA8  293CB001                  MVK     .S1    6078h, A3
  11811EAC  8794              ||      MV      .L2X   A9, B4
  11811EAE  87B4                      MV      .L2X   A9, B5
  11811EB0  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816078:unk_11816078
  11811EB4  46030C02                  STDW    .D1    B5:B4, *A3
  11811EB8  130B                      MVK     .S2    8, B6
  11811EBA  2706              ||      MVK     .L2    0, B4
  11811EBC  801000E9          .fphead n, l, W, BU, nobr, nosat, 1001000b
  11811EC0  E1D1                      ADD     .L2X   B6, A3, B6
  11811EC2  239A              ||      SET     .S2    B4, 28, 28, B4
  11811EC4  C6031802                  STDW    .D2    B5:B4, *B6
  11811EC8  58A30004                  MVK     .L1    0, A8
  11811ECC  89BD2304                  SET     .S1    A8, 29, 29, A8
  11811ED0  C23E9802          ||      ADDAD   .D2    B6, 1, B5
  11811ED4  C4031404                  STDW    .D2    A9:A8, *B5
  11811ED8  2607                      MVK     .L1    0, A6
  11811EDA  86E4                      MV      .L1    A9, A7
  11811EDC  012020E8          .fphead n, l, W, BU, nobr, nosat, 1000001b
  11811EE0  899E1B03          ||      SET     .S1    A6, 28, 30, A6
  11811EE4  C23E1403          ||      ADDAD   .D2    B5, 1, B6
  11811EE8  6501                      STDW    .D2    A7:A6, *B6
  11811EEA  9209                      MVK     .S1    8, A3
  11811EEC  3073                      ADD     .L1X   A3, B6, A3
  11811EEE  D62B              ||      MV      .D1    A7, A17
  11811EF0  A0064408          ||      MV      .S1    A17, A16
  11811EF4  44030C08                  STDW    .D1    A17:A16, *A3
  11811EF8  2606                      MVK     .L1    0, A4
  11811EFA  86A8                      MV      .L1    A17, A5
  11811EFC  C02084E9          .fphead n, l, DW/NDW, W, nobr, nosat, 1001100b
  11811F00  69007802          ||      MVKH    .S1    0F0000000h, A4
  11811F04  C03E8C03          ||      ADDAD   .D1    A3, 1, A7
  11811F08  C401                      STDW    .D1    A5:A4, *A7
  11811F0A  87F4                      MV      .L2X   A9, B7
  11811F0C  2A88B602          ||      MVK     .S2    6D10h, B5
  11811F10  EBC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816D10:unk_11816D10
  11811F14  87D4              ||      MV      .L2X   A9, B6
  11811F16  E510                      STDW    .D2    B7:B6, *B5
  11811F18  C33E1403                  ADDAD   .D2    B5, 1, B6
  11811F1C  200084E4          .fphead n, l, DW/NDW, W, nobr, nosat, 0100100b
  11811F20  C7A3              ||      MV      .L2    B7, B5
  11811F22  4511                      STDW    .D2    B5:B4, *B6
  11811F24  9209                      MVK     .S1    8, A3
  11811F26  3073                      ADD     .L1X   A3, B6, A3
  11811F28  DA1F2002          ||      MV      .L2X   A8, B4
  11811F2C  46030C02                  STDW    .D1    B5:B4, *A3
  11811F30  C13E8C02                  ADDAD   .D1    A3, 1, A5
  11811F34  4793              ||      MV      .L2X   A6, B4
  11811F36  C410                      STDW    .D1    B5:B4, *A5
  11811F38  130A                      MVK     .S2    8, B4
  11811F3A  C192                      ADD     .L2X   B4, A5, B4
  11811F3C  080064EC          .fphead n, l, DW/NDW, W, nobr, nosat, 1100011b
  11811F40  C4031008                  STDW    .D2    A17:A16, *B4
  11811F44  C33E1003                  ADDAD   .D2    B4, 1, B6
  11811F48  DA1F1002          ||      MV      .L2X   A4, B4
  11811F4C  C6031802                  STDW    .D2    B5:B4, *B6
  11811F50  12DDE81F                  CALLP   .S2    sub_11806628, B3  ; XREF OUT: 0x11806628:sub_11806628
  11811F54  F771                      LDW     .D2    *++B15(8), B3
  11811F56  6E6C                      NOP            4
  11811F58  62A38C00                  BNOP    .S2    B3, 5
  11811F5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
