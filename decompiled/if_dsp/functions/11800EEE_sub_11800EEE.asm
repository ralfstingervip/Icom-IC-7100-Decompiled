; ============================================================================
; Function: sub_11800EEE
; Address:  0x11800EEE - 0x11800F9C (size=174 bytes, chunks=1)
; Callers (3):
;   <- 0x11800DCC (sub_11800DC8) [Code_Near_Jump]
;   <- 0x11800E6C (sub_11800DC8) [Code_Near_Jump]
;   <- 0x11800EE8 (sub_11800DC8) [Code_Near_Jump]
; ============================================================================

sub_11800EEE:
  11800EEE  1D11                      LDW     .D2    *B6, B1
  11800EF0  00400000                  NOP            3
loc_11800EF4:
  ; XREF IN: 0x11800E6C(Code_Near_Jump)
  11800EF4  DA1F8C09                  MV      .L2X   A3, B19
  11800EF8  1A322208                  ADDSP   .L2X   B17, A8, B16
  11800EFC  000028E1          .fphead n, h, W, BU, nobr, nosat, 0001001b
  11800F00  B0EE                      ADD     .L1    -1, A5, A3
  11800F02  670E                      SPLOOPD        5
  11800F04  DB0F5004          ||      MV      .L2    B20, B8
  11800F08  A2138C06          ||      MVC     .S2    A3, ILC
  11800F0C  662E                      SPMASK         8
  11800F0E  4F26              ||      MV      .S2    B4, B9
  11800F10  421CBD03          ||      ADDAW   .D2    B15, B8, B7
  11800F14  A32E4100                  CMPLTSP .S2    B9, B16, B0
  11800F18  E6421C02          ||      LDW     .D2    *B7(8), B4
  11800F1C  C20020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  11800F20  5930A001                  ADD     .L1X   1, B8, A3
  11800F24  3A22C534          ||[!B0] SUBSP   .L2    B9, B17, B9
  11800F28  E62C                      SPMASK         2
  11800F2A  475A              ||      MV      .L2X   A4, B18
  11800F2C  5A7F0C04                  AND     .L2X   3, A3, B8
  11800F30  A206C824            [B0]  MV      .S2    B18, B9
  11800F34  022E1102                  MPYSP   .M2    B9, B4, B4
  11800F38  66AC                      SPMASK         20h ; ' '
  11800F3A  D7D3              ||      MV      .D2X   A7, B6
  11800F3C  103080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11800F40  A22ECD03          ||      CMPLTSP .S2    B9, B19, B7
  11800F44  E62C                      SPMASK         2
  11800F46  47B0              ||      MV      .L2X   A0, B5
  11800F48  00000000                  NOP
  11800F4C  02CE1002                  MPYSP   .M2    B6, B4, B4
  11800F50  6E2C                      NOP            2
  11800F52  6E0C                      NOP
  11800F54  661C                      SPKERNEL        0,0
  11800F56  C51C              ||      STW     .D2    B4, *B5++(4)
  11800F58  F208200A                  MV      .D2    B8, B20
  11800F5C  040440E6          .fphead n, l, W, BU, nobr, nosat, 0110010b
  11800F60  6EEC                      NOP            8
  11800F62  8784                      MV      .L2    B9, B4
loc_11800F64:
  ; XREF IN: 0x11800EE8(Code_Near_Jump)
  11800F64  A83C3002                  MVK     .S1    6079h, A4
  11800F68  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816079:unk_11816079
  11800F6C  14029001                  LDBU    .D1    *A4, A3
  11800F70  A2EC9C02                  SHL     .S2    B7, 7, B5
  11800F74  7E1F0102                  STW     .D2    B4, *B14(47Ch)  ; XREF OUT: 0x1182D984:dword_1182D984
  11800F78  7E20010A                  STW     .D2    B20, *B14(480h)  ; XREF OUT: 0x1182D988:dword_1182D988
  11800F7C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11800F80  00000000                  NOP
  11800F84  08398F01                  EXTU    .S1    A3, 25, 25, A3
  11800F88  00000000                  NOP
  11800F8C  FABF0C02                  OR      .L2X   B5, A3, B4
  11800F90  36021002                  STB     .D1    B4, *A4
loc_11800F94:
  ; XREF IN: 0x11800DCC(Code_Near_Jump)
  11800F94  520C8007                  ADDK    .S2    24, B15
  11800F98  62A38C00                  BNOP    .S2    B3, 5
