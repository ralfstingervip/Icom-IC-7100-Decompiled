; ============================================================================
; Function: isr_INT7
; Address:  0x11810D58 - 0x11811204 (size=1196 bytes, chunks=1)
; Callers (1):
;   <- 0x1182DCEC (vec_INT7) [Code_Far_Jump]
; Callees (2):
;   -> 0x11804748 (sub_11804748) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
; ============================================================================

isr_INT7:
  ; XREF IN: 0x1182DCEC(Code_Far_Jump), 0x1182DCE8(Data_Offset)
  11810D58  528CFF07                  ADDK    .S2    -232, B15
  11810D5C  400080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  11810D60  FE3A800F                  STW     .D2    B31, *B15(0E8h)
  11810D64  FE39000F                  STW     .D2    B30, *B15(0E4h)
  11810D68  FE38800E                  STW     .D2    B29, *B15(0E0h)
  11810D6C  FE37000E                  STW     .D2    B28, *B15(0DCh)
  11810D70  FE36800D                  STW     .D2    B27, *B15(0D8h)
  11810D74  FE35000D                  STW     .D2    B26, *B15(0D4h)
  11810D78  FE34800C                  STW     .D2    B25, *B15(0D0h)
  11810D7C  FE33000C                  STW     .D2    B24, *B15(0CCh)
  11810D80  FE32800B                  STW     .D2    B23, *B15(0C8h)
  11810D84  FE31000B                  STW     .D2    B22, *B15(0C4h)
  11810D88  FE30800A                  STW     .D2    B21, *B15(0C0h)
  11810D8C  FE2F000A                  STW     .D2    B20, *B15(0BCh)
  11810D90  FE2E8009                  STW     .D2    B19, *B15(0B8h)
  11810D94  FE2D0009                  STW     .D2    B18, *B15(0B4h)
  11810D98  FE2C8008                  STW     .D2    B17, *B15(0B0h)
  11810D9C  FE2B0008                  STW     .D2    B16, *B15(0ACh)
  11810DA0  FC2A800F                  STW     .D2    A31, *B15(0A8h)
  11810DA4  FC29000F                  STW     .D2    A30, *B15(0A4h)
  11810DA8  FC28800E                  STW     .D2    A29, *B15(0A0h)
  11810DAC  FC27000E                  STW     .D2    A28, *B15(9Ch)
  11810DB0  FC26800D                  STW     .D2    A27, *B15(98h)
  11810DB4  FC25000D                  STW     .D2    A26, *B15(94h)
  11810DB8  FC24800C                  STW     .D2    A25, *B15(90h)
  11810DBC  FC23000C                  STW     .D2    A24, *B15(8Ch)
  11810DC0  FC22800B                  STW     .D2    A23, *B15(88h)
  11810DC4  FC21000B                  STW     .D2    A22, *B15(84h)
  11810DC8  FC20800A                  STW     .D2    A21, *B15(80h)
  11810DCC  C5EF                      STW     .D2    A8, *-B15(7Ch)
  11810DCE  B5CF                      STW     .D2    A7, *-B15(78h)
  11810DD0  A5AF                      STW     .D2    A6, *-B15(74h)
  11810DD2  958F                      STW     .D2    A5, *-B15(70h)
  11810DD4  F4623F08                  STW     .D2    A16, *B15(6Ch)
  11810DD8  F642BF05                  STW     .D2    B11, *B15(68h)
  11810DDC  000008E3          .fphead n, h, W, BU, nobr, nosat, 0011000b
  11810DE0  F6223F05                  STW     .D2    B10, *B15(64h)
  11810DE4  F602BF04                  STW     .D2    B9, *B15(60h)
  11810DE8  F6E23E04                  STW     .D2    B8, *B15(5Ch)
  11810DEC  F5DE                      STW     .D2    A11, *-B15(58h)
  11810DEE  E5BE                      STW     .D2    A10, *-B15(54h)
  11810DF0  D59E                      STW     .D2    A9, *-B15(50h)
  11810DF2  45FE                      STW     .D2    A8, *-B15(4Ch)
  11810DF4  35DE                      STW     .D2    A7, *-B15(48h)
  11810DF6  25BE                      STW     .D2    A6, *-B15(44h)
  11810DF8  159E                      STW     .D2    A5, *-B15(40h)
  11810DFA  85FD                      STW     .D2    A4, *-B15(3Ch)
  11810DFC  000000EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  11810E00  F4C23D05                  STW     .D2    A10, *B15(38h)
  11810E04  C4C33C04                  STDW    .D2    A9:A8, *B15(30h)
  11810E08  C4A33C03                  STDW    .D2    A7:A6, *B15(28h)
  11810E0C  C4833C02                  STDW    .D2    A5:A4, *B15(20h)
  11810E10  C4633C01                  STDW    .D2    A3:A2, *B15(18h)
  11810E14  C4433C00                  STDW    .D2    A1:A0, *B15(10h)
  11810E18  E2033400                  MVC     .S2    ILC, B0
  11810E1C  F6623C00                  STW     .D2    B0, *B15(0Ch)
  11810E20  E2033800                  MVC     .S2    RILC, B0
  11810E24  F6423C00                  STW     .D2    B0, *B15(8)
  11810E28  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11810E2C  2888B601                  MVK     .S1    6D10h, A3
  11810E30  2A3CB002                  MVK     .S2    6078h, B5
  11810E34  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816D10:unk_11816D10
  11810E38  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816078:unk_11816078
  11810E3C  52400002                  ADDK    .S2    128, B4
  11810E40  E6021002                  LDW     .D2    *B4, B4
  11810E44  64030C02                  LDDW    .D1    *A3, A5:A4
  11810E48  E6031403                  LDDW    .D2    *B5, B7:B6
  11810E4C  6E2C                      NOP            2
  11810E4E  035A                      EXTU    .S2    B4, 26, 31, B0
  11810E50  20A19620            [B0]  BNOP    .S1    loc_11810F6C, 5  ; XREF OUT: 0x11810F6C:loc_11810F6C
  11810E54  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11810E58  00600000                  NOP            4
  11810E5C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11810E60  C21E1304                  ADDAD   .D2    B4, 18h, B8
  11810E64  E6022004                  LDW     .D2    *B8, B8
  11810E68  8BC62002                  SET     .S2    B8, 6, 6, B4
  11810E6C  C21E1304          ||      ADDAD   .D2    B4, 18h, B8
  11810E70  F6022002                  STW     .D2    B4, *B8
  11810E74  78BA1C00                  CMPEQ   .L1X   A5, B7, A0
  11810E78  789A18C0            [A0]  CMPEQ   .L1X   A4, B6, A0
  11810E7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11810E80  3ADB                [!A0] BNOP    .S1    loc_11810F58, 5  ; XREF OUT: 0x11810F58:loc_11810F58
  11810E82  CDF0                      LDW     .D2    *B5(1Ch), B4
  11810E84  64E20C02          ||      LDW     .D1    *A3(1Ch), A4
  11810E88  6E6C                      NOP            4
  11810E8A  6896                      CMPEQ   .L1X   A4, B4, A0
  11810E8C  20A15CD0            [!A0] BNOP    .S1    loc_11810F38, 5  ; XREF OUT: 0x11810F38:loc_11810F38
  11810E90  437D1502                  ADDAW   .D2    B5, 0Bh, B4
  11810E94  64620D02          ||      LDW     .D1    *A3(2Ch), A4
  11810E98  E6029003                  LDW     .D2    *B4, B7
  11810E9C  0280A0E0          .fphead n, l, W, BU, br, nosat, 0000101b
  11810EA0  2AA83603                  MVK     .S2    6D50h, B6
  11810EA4  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816D50:unk_11816D50
  11810EA8  0D11                      LDW     .D2    *B6, B0
  11810EAA  6E0C                      NOP
  11810EAC  E897                      CMPEQ   .L1X   A4, B7, A0
  11810EAE  3AAF                [!A0] BNOP    .S1    loc_11810F18, 5  ; XREF OUT: 0x11810F18:loc_11810F18
  11810EB0  21A12820            [B0]  BNOP    .S1    loc_11810EF0, 5  ; XREF OUT: 0x11810EF0:loc_11810EF0
  11810EB4  E6601002          ||      LDW     .D2    *-B4(0Ch), B4
  11810EB8  2800B001                  MVK     .S1    6000h, A3
  11810EBC  008080E1          .fphead n, l, W, BU, br, nosat, 0001100b
  11810EC0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  11810EC4  64028C01                  LDW     .D1    *A3, A3
  11810EC8  081F0D00                  EXTU    .S1    A3, 8, 31, A0
  11810ECC  280480D1            [!A0] MVK     .S1    8, A3
  11810ED0  787094D1            [!A0] ADD     .L1X   A3, B5, A3
  11810ED4  64028CD1            [!A0] LDW     .D1    *A3, A3
  11810ED8  7C6781D1            [!A0] STW     .D2    A3, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810EDC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11810EE0  C25E14C2            [A0]  ADDAD   .D2    B5, 2, B4
  11810EE4  E60210C2            [A0]  LDW     .D2    *B4, B4
  11810EE8  7E6701C2            [A0]  STW     .D2    B4, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810EEC  20A12601                  BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11810EF0:
  ; XREF IN: 0x11810EB0(Code_Near_Jump)
  11810EF0  7E670102                  STW     .D2    B4, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810EF4  5AEA0000                  CMPEQ   .L2    7, B0, B0
  11810EF8  20A12631            [!B0] BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
  11810EFC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11810F00  1009E70F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11810F04  C29D1802                  SUBAW   .D2    B6, 4, B4
  11810F08  62018501                  ADDKPC  .S2    loc_11810F14, B3, 0  ; XREF OUT: 0x11810F14:loc_11810F14
  11810F0C  4692                      MV      .L1X   B4, A4
  11810F0E  2706                      MVK     .L2    0, B4
  11810F10  00000000                  NOP
loc_11810F14:
  ; XREF IN: 0x11810F08(Code_Near_Jump)
  11810F14  20A11601                  BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11810F18:
  ; XREF IN: 0x11810EAE(Code_Near_Jump)
  11810F18  C2BE1402                  ADDAD   .D2    B5, 5, B4
  11810F1C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11810F20  5D12                      LDW     .D2    *B4, B5
  11810F22  6E6C                      NOP            4
  11810F24  7E678102                  STW     .D2    B5, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810F28  E6031002                  LDDW    .D2    *B4, B5:B4
  11810F2C  C0BE0C02                  ADDAD   .D1    A3, 5, A4
  11810F30  6E4C                      NOP            3
  11810F32  4410                      STDW    .D1    B5:B4, *A4
  11810F34  20A10601                  BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11810F38:
  ; XREF IN: 0x11810E8C(Code_Near_Jump)
  11810F38  C27E1402                  ADDAD   .D2    B5, 3, B4
  11810F3C  000024E2          .fphead n, l, DW/NDW, W, nobr, nosat, 0010001b
  11810F40  5D12                      LDW     .D2    *B4, B5
  11810F42  6E6C                      NOP            4
  11810F44  7E678102                  STW     .D2    B5, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810F48  E6031002                  LDDW    .D2    *B4, B5:B4
  11810F4C  C07E0C02                  ADDAD   .D1    A3, 3, A4
  11810F50  6E4C                      NOP            3
  11810F52  4410                      STDW    .D1    B5:B4, *A4
  11810F54  20A1F600                  BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11810F58:
  ; XREF IN: 0x11810E80(Code_Near_Jump)
  11810F58  CD12                      LDW     .D2    *B5, B4
  11810F5A  6E6C                      NOP            4
  11810F5C  000024EA          .fphead n, l, DW/NDW, W, nobr, nosat, 1010001b
  11810F60  7E670102                  STW     .D2    B4, *B14(59Ch)  ; XREF OUT: 0x1182DAA4:dword_1182DAA4
  11810F64  46030C03                  STDW    .D1    B7:B6, *A3
  11810F68  20A1E600                  BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11810F6C:
  ; XREF IN: 0x11810E50(Code_Near_Jump)
  11810F6C  6E580102                  LDW     .D2    *B14(560h), B4  ; XREF OUT: 0x1182DA68:pMCASP1_REGS
  11810F70  52440102                  ADDK    .S2    648, B4
  11810F74  E6029002                  LDW     .D2    *B4, B5
  11810F78  7E668102                  STW     .D2    B5, *B14(598h)  ; XREF OUT: 0x1182DAA0:dword_1182DAA0
  11810F7C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11810F80  29183002                  MVK     .S1    6030h, A4
  11810F84  CB171402          ||      CLR     .S2    B5, 0, 23, B4
  11810F88  5AA30003          ||      MVK     .L2    0, B6
  11810F8C  6B802103                  MVKH    .S2    43000000h, B6
  11810F90  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816030:unk_11816030
  11810F94  6987                      CMPEQ   .L2    B4, B6, B0
  11810F96  3C00              ||      LDW     .D1    *A4, A3
  11810F98  20A17820            [B0]  BNOP    .S1    loc_11811070, 5  ; XREF OUT: 0x11811070:loc_11811070
  11810F9C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11810FA0  58A38001                  MVK     .L1    0, A3
  11810FA4  6800A401                  MVKH    .S1    48000000h, A3
  11810FA8  6E0C                      NOP
  11810FAA  E995                      CMPEQ   .L2X   B4, A3, B0
  11810FAC  6E650123            [B0]  LDW     .D2    *B14(594h), B6  ; XREF OUT: 0x1182DA9C:dword_1182DA9C
  11810FB0  2A160022            [B0]  MVK     .S2    2Ch, B4
  11810FB4  E6A9                [B0]  MVK     .L1    1, A3
  11810FB6  6E2C                      NOP            2
  11810FB8  B48A9821            [B0]  STB     .D2    A3, *B6[B4]
  11810FBC  000080E4          .fphead n, l, W, BU, nobr, nosat, 0100100b
  11810FC0  D81F9402                  MV      .L1X   B5, A5
  11810FC4  2A60BD03                  MVK     .S2    7AC0h, B7
  11810FC8  EAC08803                  MVKH    .S2    11810000h, B7  ; XREF OUT: 0x11817AC0:unk_11817AC0
  11810FCC  CD11                      LDW     .D2    *B7, B4
  11810FCE  E097                      ADD     .L1X   4, B7, A6
  11810FD0  4C01                      LDW     .D1    *A6, A4
  11810FD2  6E4C                      NOP            3
  11810FD4  47A2                      MV      .L2    B4, B5
  11810FD6  089E                      CMPLT   .L1X   A4, B4, A0
  11810FD8  AB0600D3            [!A0] MVK     .S2    0Dh, B6
  11810FDC  000000E7          .fphead n, l, W, BU, nobr, nosat, 0111000b
  11810FE0  5AA300D4          ||[!A0] MVK     .L2    0, B8
  11810FE4  7AD018D3            [!A0] ADD     .L2X   B6, A6, B6
  11810FE8  B60218D4            [!A0] STB     .D2    B8, *B6
  11810FEC  A90680C1            [A0]  MVK     .S1    0Dh, A3
  11810FF0  58A384C3          ||[A0]  MVK     .L1    1, A7
  11810FF4  78C08CC1            [A0]  ADD     .L1    A6, A3, A3
  11810FF8  34028CC3            [A0]  STB     .D1    A7, *A3
  11810FFC  58909F03                  SUB     .L1X   A7, 4, A7
  11811000  64029C01                  LDW     .D1    *A7, A3
  11811004  5AA30404                  MVK     .L2    1, B8
  11811008  1393                      MVK     .S2    20, B6
  1181100A  E1D3                      ADD     .L2X   B6, A7, B6
  1181100C  00000000                  NOP
  11811010  78800C04                  ADD     .L1    A4, A3, A8
  11811014  00000000                  NOP
  11811018  FABA2000                  CMPLT   .L2X   B5, A8, B0
  1181101C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11811020  B6021824            [B0]  STB     .D2    B8, *B6
  11811024  FBB81030            [!B0] CMPGT   .L2X   B5, A4, B0
  11811028  6F88              ||[B0]  MVK     .S2    0, B0
  1181102A  E78A                [B0]  MVK     .L2    0, B5
  1181102C  20810A00          ||      BNOP    .S1    loc_11811034, 4  ; XREF OUT: 0x11811034:loc_11811034
  11811030  B6029822            [B0]  STB     .D2    B5, *B6
loc_11811034:
  ; XREF IN: 0x1181102C(Code_Near_Jump)
  11811034  C08F                      ADD     .L1    -4, A7, A4
  11811036  2E87              ||      ADDK    .S1    4, A6
  11811038  7C01                      LDW     .D1    *A6, A7
  1181103A  4C00                      LDW     .D1    *A4, A4
  1181103C  200480EC          .fphead n, l, W, BU, nobr, nosat, 1100100b
  11811040  6E6C                      NOP            4
  11811042  54E4                      STW     .D1    A5, *A4[A7]
  11811044  D027                      ADD     .L1    1, A7, A5
  11811046  4126                      ADD     .L2    1, B4, B4
  11811048  C511                      STW     .D2    B4, *B7
  1181104A  CEE2                      MV      .S1    A5, A7
  1181104C  F8AA0C00          ||      CMPLT   .L1    A5, A3, A0
  11811050  740298C3            [A0]  STW     .D1    A7, *A6
  11811054  DB1F18D2            [!A0] MV      .L2X   A6, B4
  11811058  F8A08CD2          ||[!A0] SUB     .L1    A5, A3, A5
  1181105C  2000E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  11811060  F40290D2            [!A0] STW     .D2    A5, *B4
  11811064  AA566F02                  MVK     .S2    0FFFFDEADh, B4
  11811068  EA566F02                  MVKH    .S2    0DEAD0000h, B4
  1181106C  44B4                      STW     .D1    B4, *A4[A5]
  1181106E  8AD9                      BNOP    .S1    loc_1181112C, 5  ; XREF OUT: 0x1181112C:loc_1181112C
loc_11811070:
  ; XREF IN: 0x11810F98(Code_Near_Jump)
  11811070  2A643602                  MVK     .S2    6CC8h, B4
  11811074  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CC8:unk_11816CC8
  11811078  3500                      STW     .D2    A3, *B4
  1181107A  C782                      MV      .L2    B5, B4
  1181107C  008000E9          .fphead n, l, W, BU, br, nosat, 1001000b
  11811080  4410                      STW     .D1    B4, *A4
  11811082  A605                      MVK     .L1    0, A3
  11811084  0A189202          ||      EXTU    .S2    B4, 16, 24, B5
  11811088  69C09E01                  MVKH    .S1    3D800000h, A3
  1181108C  8BE6              ||      SHL     .S2    B5, 8, B0
  1181108E  E6C9                [!B0] MVK     .L1    0, A3
  11811090  2B34B105                  MVK     .S2    6268h, B11
  11811094  58A30005          ||      MVK     .L1    0, A10
  11811098  EBC08805                  MVKH    .S2    11810000h, B11  ; XREF OUT: 0x11816268:unk_11816268
  1181109C  020020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  118110A0  68C05F05          ||      MVKH    .S1    0BF800000h, A10
  118110A4  F4022C05                  STW     .D2    A10, *B11
  118110A8  5A802F05                  SUB     .L2    B11, 4, B10
  118110AC  F402A801                  STW     .D2    A3, *B10
  118110B0  0A181102                  EXTU    .S2    B4, 8, 24, B4
  118110B4  3A091002                  INTSPU  .L2    B4, B4
  118110B8  58A38001                  MVK     .L1    0, A3
  118110BC  6890A001                  MVKH    .S1    41200000h, A3
  118110C0  10A40900                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  118110C4  62018601                  ADDKPC  .S2    loc_118110D8, B3, 0  ; XREF OUT: 0x118110D8:loc_118110D8
  118110C8  007E1002                  MPYSP   .M1X   A3, B4, A4
  118110CC  5AA30002                  MVK     .L2    0, B4
  118110D0  6AFD2202                  MVKH    .S2    45FA0000h, B4
  118110D4  00000000                  NOP
loc_118110D8:
  ; XREF IN: 0x118110C4(Code_Near_Jump)
  118110D8  A0001003                  SPDP    .S1    A4, A7:A6
  118110DC  58A30004                  MVK     .L1    0, A8
  118110E0  20CB1C03                  ABSDP   .S1    A7:A6, A7:A6
  118110E4  00000000                  NOP
  118110E8  A87BE304                  MVK     .S1    0FFFFC6F7h, A9
  118110EC  68589F04                  MVKH    .S1    3EB00000h, A9
  118110F0  68005004                  MVKH    .S1    0A0000000h, A8
  118110F4  A0CA2000                  CMPLTDP .S1    A7:A6, A9:A8, A0
  118110F8  00000000                  NOP
  118110FC  C25D28D2            [!A0] SUBAW   .D2    B10, 2, B4
  11811100  F40210D2            [!A0] STW     .D2    A4, *B4
  11811104  AA6666D2            [!A0] MVK     .S2    0FFFFCCCDh, B4
  11811108  6BE65ED2            [!A0] MVKH    .S2    0BDCC0000h, B4
  1181110C  427DA8D2          ||[!A0] ADDAW   .D2    B10, 3, B5
  11811110  F60214D2            [!A0] STW     .D2    B4, *B5
  11811114  5A802CD2            [!A0] ADD     .L2    4, B11, B4
  11811118  F40210D5            [!A0] STW     .D2    A10, *B4
  1181111C  A866E6C1            [A0]  MVK     .S1    0FFFFCCCDh, A3
  11811120  69E69EC1            [A0]  MVKH    .S1    3DCC0000h, A3
  11811124  427D28C2          ||[A0]  ADDAW   .D2    B10, 3, B4
  11811128  F40290C1            [A0]  STW     .D2    A3, *B4
loc_1181112C:
  ; XREF IN: 0x11810EEC(Code_Near_Jump), 0x11810EF8(Code_Near_Jump), 0x11810F14(Code_Near_Jump), 0x11810F34(Code_Near_Jump), 0x11810F54(Code_Near_Jump), 0x11810F68(Code_Near_Jump), 0x1181106E(Code_Near_Jump)
  1181112C  0DFC                      LDW     .D2    *-B15(0Ch), A4
  1181112E  6E6C                      NOP            4
  11811130  6FD8                      MVC     .S2    B0, ILC
  11811132  0DDC                      LDW     .D2    *-B15(8), A4
  11811134  00600000                  NOP            4
  11811138  A2030007                  MVC     .S2    B0, RILC
  1181113C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11811140  EE3A800F                  LDW     .D2    *B15(0E8h), B31
  11811144  EE39000F                  LDW     .D2    *B15(0E4h), B30
  11811148  EE38800E                  LDW     .D2    *B15(0E0h), B29
  1181114C  EE37000E                  LDW     .D2    *B15(0DCh), B28
  11811150  EE36800D                  LDW     .D2    *B15(0D8h), B27
  11811154  EE35000D                  LDW     .D2    *B15(0D4h), B26
  11811158  EE34800C                  LDW     .D2    *B15(0D0h), B25
  1181115C  EE33000C                  LDW     .D2    *B15(0CCh), B24
  11811160  EE32800B                  LDW     .D2    *B15(0C8h), B23
  11811164  EE31000B                  LDW     .D2    *B15(0C4h), B22
  11811168  EE30800A                  LDW     .D2    *B15(0C0h), B21
  1181116C  EE2F000A                  LDW     .D2    *B15(0BCh), B20
  11811170  EE2E8009                  LDW     .D2    *B15(0B8h), B19
  11811174  EE2D0009                  LDW     .D2    *B15(0B4h), B18
  11811178  EE2C8008                  LDW     .D2    *B15(0B0h), B17
  1181117C  EE2B0008                  LDW     .D2    *B15(0ACh), B16
  11811180  EC2A800F                  LDW     .D2    *B15(0A8h), A31
  11811184  EC29000F                  LDW     .D2    *B15(0A4h), A30
  11811188  EC28800E                  LDW     .D2    *B15(0A0h), A29
  1181118C  EC27000E                  LDW     .D2    *B15(9Ch), A28
  11811190  EC26800D                  LDW     .D2    *B15(98h), A27
  11811194  EC25000D                  LDW     .D2    *B15(94h), A26
  11811198  EC24800C                  LDW     .D2    *B15(90h), A25
  1181119C  EC23000C                  LDW     .D2    *B15(8Ch), A24
  118111A0  EC22800B                  LDW     .D2    *B15(88h), A23
  118111A4  EC21000B                  LDW     .D2    *B15(84h), A22
  118111A8  EC20800A                  LDW     .D2    *B15(80h), A21
  118111AC  CDEF                      LDW     .D2    *-B15(7Ch), A8
  118111AE  BDCF                      LDW     .D2    *-B15(78h), A7
  118111B0  ADAF                      LDW     .D2    *-B15(74h), A6
  118111B2  9D8F                      LDW     .D2    *-B15(70h), A5
  118111B4  E4623F08                  LDW     .D2    *B15(6Ch), A16
  118111B8  E642BF05                  LDW     .D2    *B15(68h), B11
  118111BC  000008E3          .fphead n, h, W, BU, nobr, nosat, 0011000b
  118111C0  E6223F05                  LDW     .D2    *B15(64h), B10
  118111C4  E602BF04                  LDW     .D2    *B15(60h), B9
  118111C8  E6E23E04                  LDW     .D2    *B15(5Ch), B8
  118111CC  FDDE                      LDW     .D2    *-B15(58h), A11
  118111CE  EDBE                      LDW     .D2    *-B15(54h), A10
  118111D0  DD9E                      LDW     .D2    *-B15(50h), A9
  118111D2  4DFE                      LDW     .D2    *-B15(4Ch), A8
  118111D4  3DDE                      LDW     .D2    *-B15(48h), A7
  118111D6  2DBE                      LDW     .D2    *-B15(44h), A6
  118111D8  1D9E                      LDW     .D2    *-B15(40h), A5
  118111DA  8DFD                      LDW     .D2    *-B15(3Ch), A4
  118111DC  000000EF          .fphead n, l, W, BU, nobr, nosat, 1111000b
  118111E0  E4C23D05                  LDW     .D2    *B15(38h), A10
  118111E4  E4C33C04                  LDDW    .D2    *B15(30h), A9:A8
  118111E8  E4A33C03                  LDDW    .D2    *B15(28h), A7:A6
  118111EC  E4833C02                  LDDW    .D2    *B15(20h), A5:A4
  118111F0  E4633C01                  LDDW    .D2    *B15(18h), A3:A2
  118111F4  E4433C00                  LDDW    .D2    *B15(10h), A1:A0
  118111F8  52748007                  ADDK    .S2    232, B15
  118111FC  E2001800                  B       .S2    IRP
  11811200  00800000                  NOP            5
