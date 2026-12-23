; ============================================================================
; Function: sub_11803F30
; Address:  0x11803F30 - 0x11804748 (size=2072 bytes, chunks=1)
; Callers (5):
;   <- 0x118047AC (sub_11804748) [Code_Near_Call]
;   <- 0x11804D18 (sub_11804824) [Code_Near_Call]
;   <- 0x11804DFC (sub_11804824) [Code_Near_Call]
;   <- 0x11804EB4 (sub_11804824) [Code_Near_Call]
;   <- 0x11806490 (sub_1180646C) [Code_Near_Call]
; Callees (1):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11803F30:
  ; XREF IN: 0x118047AC(Code_Near_Call), 0x11804D18(Code_Near_Call), 0x11804DFC(Code_Near_Call), 0x11804EB4(Code_Near_Call), 0x11806490(Code_Near_Call)
  11803F30  F694BC01                  STW     .D2    B3, *B15--(10h)
  11803F34  280EB001                  MVK     .S1    601Ch, A3
  11803F38  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181601C:unk_1181601C
  11803F3C  000090E1          .fphead p, l, W, BU, nobr, nosat, 0001100b
  11803F40  64020C02                  LDW     .D1    *A3, A4
  11803F44  A706                      MVK     .L2    0, B5
  11803F46  A606                      MVK     .L1    0, A5
  11803F48  6AC0DF02                  MVKH    .S2    0BF800000h, B5
  11803F4C  88FD9602                  SET     .S1    A5, 23, 29, A5
  11803F50  081F1100                  EXTU    .S1    A4, 8, 31, A0
  11803F54  DA1F94D2            [!A0] MV      .L2X   A5, B5
  11803F58  08D69201                  EXTU    .S1    A4, 22, 22, A3
  11803F5C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11803F60  38098C01                  INTSPU  .L1    A3, A3
  11803F64  5AA30002                  MVK     .L2    0, B4
  11803F68  EA3F2202                  MVKH    .S2    447F0000h, B4
  11803F6C  00000000                  NOP
  11803F70  607E1000                  CMPGTSP .S1X   A3, B4, A0
  11803F74  D81F90C1            [A0]  MV      .L1X   B4, A3
  11803F78  00000000                  NOP
  11803F7C  02BE8C02                  MPYSP   .M2X   B5, A3, B5
  11803F80  00400000                  NOP            3
  11803F84  1A821404                  ADDSP   .L2    B4, B5, B8
  11803F88  00400000                  NOP            3
  11803F8C  020EA102                  MPYSP   .M2    B8, B8, B5
  11803F90  00400000                  NOP            3
  11803F94  020E950A                  MPYSP   .M2    B8, B5, B21
  11803F98  288C1703                  MVK     .S1    2F18h, A6
  11803F9C  68C10803                  MVKH    .S1    11820000h, A6  ; XREF OUT: 0x11822F18:flt_11822F18
  11803FA0  08DE9101                  EXTU    .S1    A4, 14, 30, A3
  11803FA4  666A980E                  LDW     .D1    *A6[A3], B29
  11803FA8  28083E0D                  MVK     .S1    7C10h, A26
  11803FAC  E8C0080D                  MVKH    .S1    11810000h, A26  ; XREF OUT: 0x11817C10:unk_11817C10
  11803FB0  00200000                  NOP            2
  11803FB4  7602E80E                  STW     .D1    B29, *A26
  11803FB8  C711                      MV      .L2X   A3, B0
  11803FBA  A621              ||      CMPEQ   .L1    1, A3, A0
  11803FBC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11803FC0  A3068000                  MV      .S2    B0, B1
  11803FC4  119E0030          ||[!B0] B       .S1    loc_118044B0  ; XREF OUT: 0x118044B0:loc_118044B0
  11803FC8  5A4A0020          ||[B0]  CMPEQ   .L2    2, B0, B0
  11803FCC  58A30050            [!B1] MVK     .L1    0, A0
  11803FD0  2061A0C0            [A0]  BNOP    .S1    loc_11804240, 3  ; XREF OUT: 0x11804240:loc_11804240
  11803FD4  5BA304C0            [A0]  MVK     .L2    1, B0
  11803FD8  5880EBD1          ||[!A0] SUB     .L1    A26, 4, A3
  11803FDC  90E90030            [!B0] B       .S1    loc_1180470C  ; XREF OUT: 0x1180470C:loc_1180470C
  11803FE0  6E8C                      NOP            5
  11803FE2  3213                      MVK     .S1    48, A6
  11803FE4  2BAC9309          ||      MVK     .S2    2758h, B19
  11803FE8  67020C0E          ||      LDW     .D1    *A3, B28
  11803FEC  2764              ||      MVK     .L2    3, B0
  11803FEE  B211                      MVK     .S1    48, A3
  11803FF0  6AC18809          ||      MVKH    .S2    11820000h, B19  ; XREF OUT: 0x11822758:flt_11822758
  11803FF4  339B                      MVK     .S2    60, B6
  11803FF6  329A              ||      MVK     .S1    60, A4
  11803FF8  2B1C9303                  MVK     .S2    2638h, B7
  11803FFC  820420E5          .fphead n, l, W, BU, nobr, nosat, 0101001b
  11804000  28641309          ||      MVK     .S1    26C8h, A18
  11804004  6BC18803                  MVKH    .S2    11820000h, B7  ; XREF OUT: 0x11822638:flt_11822638
  11804008  D91F9803          ||      MV      .L1X   B6, A7
  1180400C  68C10809          ||      MVKH    .S1    11820000h, A18  ; XREF OUT: 0x118226C8:flt_118226C8
  11804010  FB80CF04                  SUB     .L2    B28, B19, B9
  11804014  E3859F0F          ||      SUB     .S2    B28, B7, B31
  11804018  C3884F0F          ||      SUB     .D2    B19, B28, B30
  1180401C  F950720F          ||      SUB     .L1X   A18, B28, A30
  11804020  2818000E          ||      MVK     .S1    30h, A28
  11804024  E3E57002                  SUB     .S2    B7, B28, B4
  11804028  FBFA1308          ||      CMPLT   .L2X   B31, A4, B16
  1180402C  715DF20F          ||      SUB     .S1X   A18, B28, A31
  11804030  F9CA7302          ||      CMPLT   .L1    A30, A28, A4
  11804034  F208700A          ||      MV      .D2    B28, B20
  11804038  F9F8A403                  CMPGT   .L1X   A7, B9, A7
  1180403C  FADA9B04          ||      CMPLT   .L2X   B30, A6, B9
  11804040  FB9A8C08                  CMPLT   .L2X   B4, A3, B17
  11804044  F8FA9B0E          ||      CMPLT   .L1X   A31, B6, A29
  11804048  7B2F4202                  AND     .L2    B17, B16, B4
  1180404C  79FFA401          ||      AND     .L1X   A7, B9, A3
  11804050  CF29              ||      MV      .S2    B3, B17
  11804052  170E              ||      MV      .D2    B28, B0
  11804054  DB2D1003                  XOR     .L2    1, B4, B6
  11804058  D92D0C02          ||      XOR     .L1    1, A3, A4
  1180405C  000108E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
  11804060  E1A79301          ||      AND     .S1    A29, A4, A3
  11804064  4F80              ||      MV      .S2    B0, B4
  11804066  E6F9                      XOR     .L1    A3, 1, A3
  11804068  799F1802                  AND     .L1X   A4, B6, A4
  1180406C  C7C3              ||      MV      .L2    B7, B6
  1180406E  0866                      AND     .L1    A3, A4, A0
  11804070  0E89              ||      MV      .S1    A18, A4
  11804072  AADD                [A0]  BNOP    .S1    loc_1180414C, 5  ; XREF OUT: 0x1180414C:loc_1180414C
  11804074  5AE013C2          ||[A0]  SUB     .L2    B4, 1, B4
  11804078  F3184804                  MV      .D2X   A18, B8
  1180407C  808240E3          .fphead n, l, W, BU, br, nosat, 0011010b
  11804080  01400010          ||      DINT
  11804084  DB0FA004          ||      MV      .L2    B8, B9
  11804088  0678              ||      MV      .L1X   B16, A3
  1180408A  C71A                      MV      .L2X   A5, B16
  1180408C  C636              ||      MV      .L1X   B5, A9
  1180408E  6F78              ||      SUB     .S2    B0, 1, B0
  11804090  D81F1C04                  MV      .L1X   B7, A8
  11804094  D81F5408                  MV      .L1X   B21, A16
loc_11804098:
  ; XREF IN: 0x11804130(Code_Near_Jump)
  11804098  64572003                  LDDW    .D1    *A8++(10h), A7:A6
  1180409C  600080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  118040A0  E4572002                  LDDW    .D2    *B8++(10h), A5:A4
  118040A4  00400000                  NOP            3
  118040A8  67212002                  LDDW    .D1    *-A8(8), B5:B4
  118040AC  000E1A02          ||      MPYSP   .M1    A16, A6, A4
  118040B0  000E1203                  MPYSP   .M1    A16, A4, A6
  118040B4  E5212002                  LDDW    .D2    *-B8(8), A5:A4
  118040B8  002E9D02          ||      MPYSP   .M1    A9, A7, A5
  118040BC  002E9503                  MPYSP   .M1    A9, A5, A7
  118040C0  00000000                  NOP
  118040C4  022E1102                  MPYSP   .M2    B9, B4, B4
  118040C8  18AE1002                  ADDSP   .S1    A5, A4, A4
  118040CC  019E2403                  MPYSP   .M1X   A4, B9, A6
  118040D0  18E21802          ||      ADDSP   .L1    A7, A6, A4
  118040D4  00200000                  NOP            2
  118040D8  189E1002                  ADDSP   .S1X   A4, B4, A4
  118040DC  18C21002                  ADDSP   .L1    A6, A4, A4
  118040E0  00200000                  NOP            2
  118040E4  18929402                  ADDSP   .L1X   A4, B5, A5
  118040E8  18A21002                  ADDSP   .L1    A5, A4, A4
  118040EC  2606                      MVK     .L1    0, A4
  118040EE  2706              ||      MVK     .L2    0, B4
  118040F0  22FA                      SET     .S1    A4, 31, 31, A4
  118040F2  23FA              ||      SET     .S2    B4, 31, 31, B4
  118040F4  E0A29002                  XOR     .S1    A5, A4, A5
  118040F8  F89D1002                  XOR     .L1X   A4, B4, A4
  118040FC  400100E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11804100  74578C02                  STNDW   .D1    A5:A4, *A3++(10h)
  11804104  E6574403                  LDDW    .D2    *B17++(10h), B7:B6
  11804108  E6214402                  LDDW    .D2    *-B17(8), B5:B4
  1180410C  00400000                  NOP            3
  11804110  02DE4002                  MPYSP   .M2X   B6, A16, B4
  11804114  02FE2403                  MPYSP   .M2X   B7, A9, B6
  11804118  022E1102                  MPYSP   .M2    B9, B4, B4
  1180411C  00200000                  NOP            2
  11804120  1AC21003                  ADDSP   .L2    B6, B4, B6
  11804124  00400000                  NOP            3
  11804128  1A821802                  ADDSP   .L2    B4, B6, B4
  1180412C  00200000                  NOP            2
  11804130  22D07B20            [B0]  BDEC    .S2    loc_11804098, B0  ; XREF OUT: 0x11804098:loc_11804098
  11804134  1AA29002                  ADDSP   .L2    B5, B4, B5
  11804138  6E2C                      NOP            2
  1180413A  0F88                      MV      .S2    B16, B4
  1180413C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11804140  76218C02                  STNDW   .D1    B5:B4, *-A3(8)
  11804144  21A1EA02                  BNOP    .S1    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
  11804148  00600010          ||      RINT
loc_1180414C:
  ; XREF IN: 0x11804072(Code_Near_Jump)
  1180414C  E70E                      SPLOOPD        6
  1180414E  463B              ||      MV      .L1X   B6, A17
  11804150  A2039006          ||      MVC     .S2    B4, ILC
  11804154  6457440A                  LDDW    .D1    *A17++(10h), A21:A20
  11804158  00000000                  NOP
  1180415C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11804160  6457480B                  LDDW    .D1    *A18++(10h), A23:A22
  11804164  01000700                  SPMASK         L1
  11804168  5910CD04          ||      ADD     .L1X   8, B19, A9
  1180416C  E6574C0B          ||      LDDW    .D2    *B19++(10h), B23:B22
  11804170  672C                      SPMASK         1
  11804172  C67A              ||      MV      .L1X   B5, A19
  11804174  01000B00                  SPMASK         L2
  11804178  5B109108          ||      ADD     .L2X   8, A4, B17
  1180417C  000108E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
  11804180  006ED203          ||      MPYSP   .M1    A19, A20, A7
  11804184  01000B00                  SPMASK         L2
  11804188  5B001908          ||      ADD     .L2    8, B6, B16
  1180418C  E657440D          ||      LDDW    .D2    *B17++(10h), B27:B26
  11804190  E757400C                  LDDW    .D2    *B16++(10h), B25:B24
  11804194  006E5A02          ||      MPYSP   .M1    A19, A22, A4
  11804198  00000000                  NOP
  1180419C  6557240C                  LDDW    .D1    *A9++(10h), A25:A24
  118041A0  02BE5402          ||      MPYSP   .M2X   B5, A21, B4
  118041A4  E62C                      SPMASK         2
  118041A6  07E4              ||      MV      .L2    B8, B7
  118041A8  01FE1604          ||      MPYSP   .M1X   A23, B5, A8
  118041AC  02DECE0A          ||      MPYSP   .M2X   B22, A19, B21
  118041B0  01000F00                  SPMASK         L1,L2
  118041B4  5B00D104          ||      ADD     .L2    8, B20, B9
  118041B8  D91F5008          ||      MV      .L1X   B20, A16
  118041BC  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118041C0  02EE680A          ||      MPYSP   .M2    B7, B26, B20
  118041C4  02AE5C02                  MPYSP   .M2    B5, B23, B4
  118041C8  672C                      SPMASK         1
  118041CA  0674              ||      MV      .L1X   B8, A3
  118041CC  1B921C02          ||      ADDSP   .L2X   B4, A7, B4
  118041D0  02EEE00A          ||      MPYSP   .M2    B7, B24, B21
  118041D4  E62C                      SPMASK         2
  118041D6  C75A              ||      MV      .L2X   A5, B18
  118041D8  F3406F04          ||      MVD     .M2    B27, B8
  118041DC  300C80E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  118041E0  016EE002          ||      MPYSP   .M1    A3, A24, A5
  118041E4  18021104          ||      ADDSP   .L1    A8, A4, A8
  118041E8  A3066403                  MV      .S2    B25, B6
  118041EC  F0406703          ||      MVD     .M1    A25, A6
  118041F0  1A825402                  ADDSP   .L2    B4, B21, B4
  118041F4  1AA21202                  ADDSP   .L2    B21, B4, B4
  118041F8  18125104                  ADDSP   .L1X   A8, B20, A8
  118041FC  00000000                  NOP
  11804200  1A921402                  ADDSP   .L2X   B4, A5, B4
  11804204  1AC2100A                  ADDSP   .L2    B6, B4, B20
  11804208  00000000                  NOP
  1180420C  18122102                  ADDSP   .L1X   A8, B8, A4
  11804210  29000004                  MVK     .S1    0, A8
  11804214  2B00800A          ||      MVK     .S2    0, B21
  11804218  1A92980C          ||      ADDSP   .L2X   B4, A6, B25
  1180421C  89FFA303                  SET     .S1    A8, 31, 31, A7
  11804220  8AFF570C          ||      SET     .S2    B21, 31, 31, B24
  11804224  E0F2D002                  XOR     .S1X   A7, B20, A5
  11804228  E0926002                  XOR     .S1X   A4, B24, A4
  1180422C  7557C002                  STNDW   .D1    A5:A4, *A16++(10h)
  11804230  4F0D              ||      MV      .S2    B2, B24
  11804232  679D                      SPKERNEL        19,0
  11804234  F657A40C          ||      STNDW   .D2    B25:B24, *B9++(10h)
  11804238  22A17A02                  BNOP    .S2    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
  1180423C  000208E2          .fphead n, h, W, BU, nobr, nosat, 0010000b
loc_11804240:
  ; XREF IN: 0x11803FD0(Code_Near_Jump)
  11804240  5980EB01                  SUB     .L1    A26, 4, A3
  11804244  2BEC1202          ||      MVK     .S2    25D8h, B4
  11804248  3212              ||      MVK     .S1    48, A4
  1180424A  2764              ||      MVK     .L2    3, B0
  1180424C  67020C0E                  LDW     .D1    *A3, B28
  11804250  6BC10802          ||      MVKH    .S2    11820000h, B4  ; XREF OUT: 0x118225D8:flt_118225D8
  11804254  3213              ||      MVK     .S1    48, A6
  11804256  474A                      MV      .L2    B4, B18
  11804258  291E800F          ||      MVK     .S1    3Ch, A31
  1180425C  100880E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11804260  2A7C9309          ||      MVK     .S2    26F8h, B19
  11804264  6BC18809                  MVKH    .S2    11820000h, B19  ; XREF OUT: 0x118226F8:flt_118226F8
  11804268  28349308          ||      MVK     .S1    2668h, A17
  1180426C  68C18808                  MVKH    .S1    11820000h, A17  ; XREF OUT: 0x11822668:flt_11822668
  11804270  2818800D                  MVK     .S1    30h, A27
  11804274  FB807003                  SUB     .L2    B4, B28, B6
  11804278  E385CF03          ||      SUB     .S2    B28, B19, B7
  1180427C  C388CF04          ||      SUB     .D2    B19, B28, B9
  11804280  F830F20E          ||      SUB     .L1X   A17, B28, A29
  11804284  FBDA1008                  CMPLT   .L2X   B6, A4, B16
  11804288  2B1E0003          ||      MVK     .S2    3Ch, B6
  1180428C  C388F00F          ||      SUB     .D2    B28, B4, B31
  11804290  713D720F          ||      SUB     .S1X   A17, B28, A30
  11804294  F8AAEF01          ||      CMPLT   .L1    A29, A27, A3
  11804298  FB3A190F                  CMPLT   .L2X   B9, A6, B30
  1180429C  A206F004          ||      MV      .S2    B28, B9
  118042A0  FBFAFF08                  CMPLT   .L2X   B31, A31, B17
  118042A4  46F3              ||      MV      .L1X   B6, A7
  118042A6  0FEE                      MV      .S2    B28, B7
  118042A8  7B0FC60D          ||      AND     .L2    B16, B17, B27
  118042AC  F9F89C03          ||      CMPGT   .L1X   A7, B7, A7
  118042B0  F208CC08          ||      MV      .D2    B19, B17
  118042B4  79FF7802                  AND     .L1X   A7, B30, A4
  118042B8  DA2D6C0D          ||      XOR     .L2    1, B27, B26
  118042BC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  118042C0  F9DA1B0E                  CMPLT   .L1X   A30, B6, A28
  118042C4  DA0F0003          ||      MV      .L2    B0, B6
  118042C8  D92D9001                  XOR     .L1    1, A4, A3
  118042CC  E0870F02          ||      AND     .S1    A28, A3, A4
  118042D0  797FE802                  AND     .L1X   A3, B26, A5
  118042D4  A1229001          ||      XOR     .S1    1, A4, A3
  118042D8  D682              ||      MV      .D1    A5, A4
  118042DA  8866                      AND     .L1    A3, A5, A0
  118042DC  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118042E0  8EA8              ||      MV      .S1    A17, A5
  118042E2  2ADC                [A0]  BNOP    .S1    loc_118043C0, 5  ; XREF OUT: 0x118043C0:loc_118043C0
  118042E4  5AE01BC3          ||[A0]  SUB     .L2    B6, 1, B6
  118042E8  D91F2404                  MV      .L1X   B9, A8
  118042EC  01400010          ||      DINT
  118042F0  DB0F2008          ||      MV      .L2    B8, B16
  118042F4  F2184404          ||      MV      .D2X   A17, B8
  118042F8  4736                      MV      .L2X   A4, B9
  118042FA  0679              ||      MV      .L1X   B18, A3
  118042FC  02B020E8          .fphead n, l, W, BU, br, nosat, 1000001b
  11804300  A2E10300          ||      ADD     .S2    -1, B0, B0
  11804304  D81F5408                  MV      .L1X   B21, A16
  11804308  D81F9404                  MV      .L1X   B5, A9
loc_1180430C:
  ; XREF IN: 0x118043A4(Code_Near_Jump)
  1180430C  64570C03                  LDDW    .D1    *A3++(10h), A7:A6
  11804310  E4572002                  LDDW    .D2    *B8++(10h), A5:A4
  11804314  00400000                  NOP            3
  11804318  67210C02                  LDDW    .D1    *-A3(8), B5:B4
  1180431C  000E1A02          ||      MPYSP   .M1    A16, A6, A4
  11804320  000E1203                  MPYSP   .M1    A16, A4, A6
  11804324  E5212002                  LDDW    .D2    *-B8(8), A5:A4
  11804328  002E9D02          ||      MPYSP   .M1    A9, A7, A5
  1180432C  002E9503                  MPYSP   .M1    A9, A5, A7
  11804330  00000000                  NOP
  11804334  020E1202                  MPYSP   .M2    B16, B4, B4
  11804338  18AE1002                  ADDSP   .S1    A5, A4, A4
  1180433C  019E4003                  MPYSP   .M1X   A4, B16, A6
  11804340  18E21802          ||      ADDSP   .L1    A7, A6, A4
  11804344  00200000                  NOP            2
  11804348  189E1002                  ADDSP   .S1X   A4, B4, A4
  1180434C  18C21002                  ADDSP   .L1    A6, A4, A4
  11804350  00200000                  NOP            2
  11804354  18929402                  ADDSP   .L1X   A4, B5, A5
  11804358  18A21002                  ADDSP   .L1    A5, A4, A4
  1180435C  59A30002                  MVK     .L1    0, A4
  11804360  2706              ||      MVK     .L2    0, B4
  11804362  22FA                      SET     .S1    A4, 31, 31, A4
  11804364  8AFF1302          ||      SET     .S2    B4, 31, 31, B4
  11804368  E0A29002                  XOR     .S1    A5, A4, A5
  1180436C  F89D1002                  XOR     .L1X   A4, B4, A4
  11804370  7457A002                  STNDW   .D1    A5:A4, *A8++(10h)
  11804374  E6574403                  LDDW    .D2    *B17++(10h), B7:B6
  11804378  E6214402                  LDDW    .D2    *-B17(8), B5:B4
  1180437C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804380  00400000                  NOP            3
  11804384  02DE4002                  MPYSP   .M2X   B6, A16, B4
  11804388  02FE2403                  MPYSP   .M2X   B7, A9, B6
  1180438C  020E1202                  MPYSP   .M2    B16, B4, B4
  11804390  00200000                  NOP            2
  11804394  1AC21003                  ADDSP   .L2    B6, B4, B6
  11804398  00400000                  NOP            3
  1180439C  1A821802                  ADDSP   .L2    B4, B6, B4
  118043A0  00200000                  NOP            2
  118043A4  22707B20            [B0]  BDEC    .S2    loc_1180430C, B0  ; XREF OUT: 0x1180430C:loc_1180430C
  118043A8  1AA29002                  ADDSP   .L2    B5, B4, B5
  118043AC  6E2C                      NOP            2
  118043AE  8F84                      MV      .S2    B9, B4
  118043B0  7621A002                  STNDW   .D1    B5:B4, *-A8(8)
  118043B4  21A1BA01                  BNOP    .S1    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
  118043B8  00600010          ||      RINT
  118043BC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_118043C0:
  ; XREF IN: 0x118042E2(Code_Near_Jump)
  118043C0  E70E                      SPLOOPD        6
  118043C2  461A              ||      MV      .L1X   B4, A16
  118043C4  A2039806          ||      MVC     .S2    B6, ILC
  118043C8  6457400A                  LDDW    .D1    *A16++(10h), A21:A20
  118043CC  00000000                  NOP
  118043D0  6457440B                  LDDW    .D1    *A17++(10h), A23:A22
  118043D4  01000700                  SPMASK         L1
  118043D8  5910CD04          ||      ADD     .L1X   8, B19, A9
  118043DC  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118043E0  E6574C0B          ||      LDDW    .D2    *B19++(10h), B23:B22
  118043E4  672C                      SPMASK         1
  118043E6  C67A              ||      MV      .L1X   B5, A19
  118043E8  01000B00                  SPMASK         L2
  118043EC  5B109508          ||      ADD     .L2X   8, A5, B17
  118043F0  006ED203          ||      MPYSP   .M1    A19, A20, A7
  118043F4  01000B00                  SPMASK         L2
  118043F8  5B001108          ||      ADD     .L2    8, B4, B16
  118043FC  040048E0          .fphead n, h, W, BU, nobr, nosat, 0000010b
  11804400  E657440D          ||      LDDW    .D2    *B17++(10h), B27:B26
  11804404  E62C                      SPMASK         2
  11804406  4736              ||      MV      .L2X   A4, B9
  11804408  E757400C          ||      LDDW    .D2    *B16++(10h), B25:B24
  1180440C  006E5A02          ||      MPYSP   .M1    A19, A22, A4
  11804410  00000000                  NOP
  11804414  6557240C                  LDDW    .D1    *A9++(10h), A25:A24
  11804418  02BE5402          ||      MPYSP   .M2X   B5, A21, B4
  1180441C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11804420  01FE1604                  MPYSP   .M1X   A23, B5, A8
  11804424  02DECE0A          ||      MPYSP   .M2X   B22, A19, B21
  11804428  020E690A                  MPYSP   .M2    B8, B26, B20
  1180442C  02AE5C02                  MPYSP   .M2    B5, B23, B4
  11804430  672C                      SPMASK         1
  11804432  0674              ||      MV      .L1X   B8, A3
  11804434  1B921C02          ||      ADDSP   .L2X   B4, A7, B4
  11804438  020EE10A          ||      MPYSP   .M2    B8, B24, B21
  1180443C  000300E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11804440  E62D                      SPMASK         6
  11804442  CE5B              ||      MV      .S1X   B7, A18
  11804444  5B001D09          ||      ADD     .L2    8, B7, B18
  11804448  F340EF03          ||      MVD     .M2    B27, B7
  1180444C  016EE002          ||      MPYSP   .M1    A3, A24, A5
  11804450  18021104          ||      ADDSP   .L1    A8, A4, A8
  11804454  F1406703                  MVD     .M1    A25, A6
  11804458  A2066403          ||      MV      .S2    B25, B6
  1180445C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804460  1A825402                  ADDSP   .L2    B4, B21, B4
  11804464  1AA21202                  ADDSP   .L2    B21, B4, B4
  11804468  18125104                  ADDSP   .L1X   A8, B20, A8
  1180446C  00000000                  NOP
  11804470  1A921402                  ADDSP   .L2X   B4, A5, B4
  11804474  1AC2100A                  ADDSP   .L2    B6, B4, B20
  11804478  00000000                  NOP
  1180447C  18121D02                  ADDSP   .L1X   A8, B7, A4
  11804480  29000004                  MVK     .S1    0, A8
  11804484  2B00800A          ||      MVK     .S2    0, B21
  11804488  1A92980C          ||      ADDSP   .L2X   B4, A6, B25
  1180448C  89FFA303                  SET     .S1    A8, 31, 31, A7
  11804490  8AFF570C          ||      SET     .S2    B21, 31, 31, B24
  11804494  E0F2D002                  XOR     .S1X   A7, B20, A5
  11804498  E0926002                  XOR     .S1X   A4, B24, A4
  1180449C  A306240C                  MV      .S2    B9, B24
  118044A0  7457C802          ||      STNDW   .D1    A5:A4, *A18++(10h)
  118044A4  0140830C                  SPKERNEL        19,0
  118044A8  F657C80C          ||      STNDW   .D2    B25:B24, *B18++(10h)
  118044AC  22A13A01                  BNOP    .S2    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
loc_118044B0:
  ; XREF IN: 0x11803FC4(Code_Near_Jump)
  118044B0  5980EB01                  SUB     .L1    A26, 4, A3
  118044B4  2B949309          ||      MVK     .S2    2728h, B19
  118044B8  329A              ||      MVK     .S1    60, A4
  118044BA  2764              ||      MVK     .L2    3, B0
  118044BC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  118044C0  67020C0E                  LDW     .D1    *A3, B28
  118044C4  2B041309          ||      MVK     .S2    2608h, B18
  118044C8  2818800F          ||      MVK     .S1    30h, A31
  118044CC  6BC18809                  MVKH    .S2    11820000h, B19  ; XREF OUT: 0x11822728:flt_11822728
  118044D0  284C9308          ||      MVK     .S1    2698h, A17
  118044D4  6BC10809                  MVKH    .S2    11820000h, B18  ; XREF OUT: 0x11822608:flt_11822608
  118044D8  69C18808          ||      MVKH    .S1    11820000h, A17  ; XREF OUT: 0x11822698:flt_11822698
  118044DC  DA0FCC08          ||      MV      .L2    B19, B17
  118044E0  DB0F480A                  MV      .L2    B18, B20
  118044E4  2A1E8003          ||      MVK     .S2    3Ch, B7
  118044E8  2818800D                  MVK     .S1    30h, A27
  118044EC  FB80CF04                  SUB     .L2    B28, B19, B9
  118044F0  E365720F          ||      SUB     .S2    B19, B28, B30
  118044F4  C3884B02          ||      SUB     .D2    B18, B28, B4
  118044F8  D81F9C03          ||      MV      .L1X   B7, A7
  118044FC  E385CB0F                  SUB     .S2    B28, B18, B31
  11804500  FB9A7C03          ||      CMPLT   .L2X   B4, A31, B6
  11804504  F8924703          ||      SUB     .L1X   B28, A17, A6
  11804508  FBDA7F02                  CMPLT   .L2X   B30, A31, B4
  1180450C  F8F8A40E          ||      CMPGT   .L1X   A7, B9, A29
  11804510  FBFA1308                  CMPLT   .L2X   B31, A4, B16
  11804514  F830720F          ||      SUB     .L1X   A17, B28, A30
  11804518  7BCF4003                  AND     .L2    B6, B16, B6
  1180451C  F9DA1C0E          ||      CMPLT   .L1X   A6, B7, A28
  11804520  0FEE              ||      MV      .S2    B28, B7
  11804522  67FB                      XOR     .L2    B6, 1, B6
  11804524  E1B79301          ||      AND     .S1X   A29, B4, A3
  11804528  F9CA6F02          ||      CMPLT   .L1    A30, A27, A4
  1180452C  4F80              ||      MV      .S2    B0, B4
  1180452E  E6F9                      XOR     .L1    A3, 1, A3
  11804530  E0871302          ||      AND     .S1    A28, A4, A4
  11804534  797F9801                  AND     .L1X   A3, B6, A3
  11804538  A1229002          ||      XOR     .S1    1, A4, A5
  1180453C  820020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11804540  D682              ||      MV      .D1    A5, A4
  11804542  07CE              ||      MV      .L2    B28, B6
  11804544  88A5                      AND     .L1    A5, A3, A0
  11804546  8EA8              ||      MV      .S1    A17, A5
  11804548  5BE013C2            [A0]  SUB     .L2    B4, 1, B4
  1180454C  2ADC              ||[A0]  BNOP    .S1    loc_11804620, 5  ; XREF OUT: 0x11804620:loc_11804620
  1180454E  0679                      MV      .L1X   B18, A3
  11804550  01400010          ||      DINT
  11804554  DB0F2008          ||      MV      .L2    B8, B16
  11804558  F2184404          ||      MV      .D2X   A17, B8
  1180455C  858060E1          .fphead n, l, W, BU, br, nosat, 0001011b
  11804560  D91F5408                  MV      .L1X   B21, A16
  11804564  4736              ||      MV      .L2X   A4, B9
  11804566  6F78              ||      SUB     .S2    B0, 1, B0
  11804568  C617                      MV      .L1X   B7, A8
  1180456A  C636                      MV      .L1X   B5, A9
loc_1180456C:
  ; XREF IN: 0x11804604(Code_Near_Jump)
  1180456C  64570C03                  LDDW    .D1    *A3++(10h), A7:A6
  11804570  E4572002                  LDDW    .D2    *B8++(10h), A5:A4
  11804574  00400000                  NOP            3
  11804578  67210C02                  LDDW    .D1    *-A3(8), B5:B4
  1180457C  0400C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  11804580  000E1A02          ||      MPYSP   .M1    A16, A6, A4
  11804584  000E1203                  MPYSP   .M1    A16, A4, A6
  11804588  E5212002                  LDDW    .D2    *-B8(8), A5:A4
  1180458C  002E9D02          ||      MPYSP   .M1    A9, A7, A5
  11804590  002E9503                  MPYSP   .M1    A9, A5, A7
  11804594  00000000                  NOP
  11804598  020E1202                  MPYSP   .M2    B16, B4, B4
  1180459C  18AE1002                  ADDSP   .S1    A5, A4, A4
  118045A0  019E4003                  MPYSP   .M1X   A4, B16, A6
  118045A4  18E21802          ||      ADDSP   .L1    A7, A6, A4
  118045A8  00200000                  NOP            2
  118045AC  189E1002                  ADDSP   .S1X   A4, B4, A4
  118045B0  18C21002                  ADDSP   .L1    A6, A4, A4
  118045B4  00200000                  NOP            2
  118045B8  18929402                  ADDSP   .L1X   A4, B5, A5
  118045BC  18A21002                  ADDSP   .L1    A5, A4, A4
  118045C0  2606                      MVK     .L1    0, A4
  118045C2  2706              ||      MVK     .L2    0, B4
  118045C4  22FA                      SET     .S1    A4, 31, 31, A4
  118045C6  23FA              ||      SET     .S2    B4, 31, 31, B4
  118045C8  E0A29002                  XOR     .S1    A5, A4, A5
  118045CC  F89D1002                  XOR     .L1X   A4, B4, A4
  118045D0  7457A002                  STNDW   .D1    A5:A4, *A8++(10h)
  118045D4  E6574403                  LDDW    .D2    *B17++(10h), B7:B6
  118045D8  E6214402                  LDDW    .D2    *-B17(8), B5:B4
  118045DC  050060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  118045E0  00400000                  NOP            3
  118045E4  02DE4002                  MPYSP   .M2X   B6, A16, B4
  118045E8  02FE2403                  MPYSP   .M2X   B7, A9, B6
  118045EC  020E1202                  MPYSP   .M2    B16, B4, B4
  118045F0  00200000                  NOP            2
  118045F4  1AC21003                  ADDSP   .L2    B6, B4, B6
  118045F8  00400000                  NOP            3
  118045FC  1A821802                  ADDSP   .L2    B4, B6, B4
  11804600  00200000                  NOP            2
  11804604  22707B20            [B0]  BDEC    .S2    loc_1180456C, B0  ; XREF OUT: 0x1180456C:loc_1180456C
  11804608  1AA29002                  ADDSP   .L2    B5, B4, B5
  1180460C  6E2C                      NOP            2
  1180460E  8F84                      MV      .S2    B9, B4
  11804610  7621A002                  STNDW   .D1    B5:B4, *-A8(8)
  11804614  21A18A00                  BNOP    .S1    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
  11804618  00600010          ||      RINT
  1180461C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
loc_11804620:
  ; XREF IN: 0x1180454C(Code_Near_Jump)
  11804620  E70E                      SPLOOPD        6
  11804622  6FDA              ||      MVC     .S2    B4, ILC
  11804624  D81F5008          ||      MV      .L1X   B20, A16
  11804628  6457400A                  LDDW    .D1    *A16++(10h), A21:A20
  1180462C  00000000                  NOP
  11804630  6457440B                  LDDW    .D1    *A17++(10h), A23:A22
  11804634  01000700                  SPMASK         L1
  11804638  5910CD04          ||      ADD     .L1X   8, B19, A9
  1180463C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804640  E6574C0B          ||      LDDW    .D2    *B19++(10h), B23:B22
  11804644  672C                      SPMASK         1
  11804646  C67A              ||      MV      .L1X   B5, A19
  11804648  01000B00                  SPMASK         L2
  1180464C  5B109508          ||      ADD     .L2X   8, A5, B17
  11804650  006ED203          ||      MPYSP   .M1    A19, A20, A7
  11804654  E62C                      SPMASK         2
  11804656  0106              ||      ADD     .L2    8, B4, B0
  11804658  E657440D          ||      LDDW    .D2    *B17++(10h), B27:B26
  1180465C  040C48E4          .fphead n, h, W, BU, nobr, nosat, 0100010b
  11804660  E62C                      SPMASK         2
  11804662  4736              ||      MV      .L2X   A4, B9
  11804664  E757400C          ||      LDDW    .D2    *B16++(10h), B25:B24
  11804668  006E5A02          ||      MPYSP   .M1    A19, A22, A4
  1180466C  00000000                  NOP
  11804670  6557240C                  LDDW    .D1    *A9++(10h), A25:A24
  11804674  02BE5402          ||      MPYSP   .M2X   B5, A21, B4
  11804678  01FE1604                  MPYSP   .M1X   A23, B5, A8
  1180467C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11804680  02DECE0A          ||      MPYSP   .M2X   B22, A19, B21
  11804684  020E690A                  MPYSP   .M2    B8, B26, B20
  11804688  02AE5C02                  MPYSP   .M2    B5, B23, B4
  1180468C  672C                      SPMASK         1
  1180468E  0674              ||      MV      .L1X   B8, A3
  11804690  1B921C02          ||      ADDSP   .L2X   B4, A7, B4
  11804694  020EE10A          ||      MPYSP   .M2    B8, B24, B21
  11804698  F340EF03                  MVD     .M2    B27, B7
  1180469C  C00000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118046A0  016EE002          ||      MPYSP   .M1    A3, A24, A5
  118046A4  18021104          ||      ADDSP   .L1    A8, A4, A8
  118046A8  E72C                      SPMASK         3
  118046AA  465B              ||      MV      .L1X   B6, A18
  118046AC  5B001909          ||      ADD     .L2    8, B6, B18
  118046B0  F1406703          ||      MVD     .M1    A25, A6
  118046B4  A2066403          ||      MV      .S2    B25, B6
  118046B8  1A825402                  ADDSP   .L2    B4, B21, B4
  118046BC  300080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118046C0  1AA21202                  ADDSP   .L2    B21, B4, B4
  118046C4  18125104                  ADDSP   .L1X   A8, B20, A8
  118046C8  00000000                  NOP
  118046CC  1A921402                  ADDSP   .L2X   B4, A5, B4
  118046D0  1AC2100A                  ADDSP   .L2    B6, B4, B20
  118046D4  00000000                  NOP
  118046D8  18121D02                  ADDSP   .L1X   A8, B7, A4
  118046DC  29000004                  MVK     .S1    0, A8
  118046E0  2B00800A          ||      MVK     .S2    0, B21
  118046E4  1A92980C          ||      ADDSP   .L2X   B4, A6, B25
  118046E8  89FFA303                  SET     .S1    A8, 31, 31, A7
  118046EC  8AFF570C          ||      SET     .S2    B21, 31, 31, B24
  118046F0  E0F2D002                  XOR     .S1X   A7, B20, A5
  118046F4  E0926002                  XOR     .S1X   A4, B24, A4
  118046F8  A306240C                  MV      .S2    B9, B24
  118046FC  7457C802          ||      STNDW   .D1    A5:A4, *A18++(10h)
  11804700  0140830C                  SPKERNEL        19,0
  11804704  F657C80C          ||      STNDW   .D2    B25:B24, *B18++(10h)
  11804708  22A10500                  BNOP    .S2    loc_11804714, 5  ; XREF OUT: 0x11804714:loc_11804714
loc_1180470C:
  ; XREF IN: 0x11803FDC(Code_Near_Jump)
  1180470C  66020C0E                  LDW     .D1    *A3, B28
  11804710  00400000                  NOP            3
loc_11804714:
  ; XREF IN: 0x11804144(Code_Near_Jump), 0x11804238(Code_Near_Jump), 0x118043B4(Code_Near_Jump), 0x118044AC(Code_Near_Jump), 0x11804614(Code_Near_Jump), 0x11804708(Code_Near_Jump)
  11804714  F642BC0E                  STW     .D2    B29, *B15(8)
  11804718  F6223C0E                  STW     .D2    B28, *B15(4)
  1180471C  5880E801                  ADD     .L1    4, A26, A3
  11804720  44028C01                  LDH     .D1    *A3, A3
  11804724  D4C2BC01                  STH     .D2    A3, *B15(0Ch)
  11804728  10B7F70F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180472C  28703D02                  MVK     .S1    7AE0h, A4
  11804730  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817AE0:unk_11817AE0
  11804734  62218801                  ADDKPC  .S2    loc_11804740, B3, 1  ; XREF OUT: 0x11804740:loc_11804740
  11804738  5A803C02                  ADD     .L2    4, B15, B4
  1180473C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11804740:
  ; XREF IN: 0x11804734(Code_Near_Jump)
  11804740  E692BC01                  LDW     .D2    *++B15(10h), B3
  11804744  6E6C                      NOP            4
  11804746  EFA1                      BNOP    .S2    B3, 5
