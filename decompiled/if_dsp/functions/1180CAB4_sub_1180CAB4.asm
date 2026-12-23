; ============================================================================
; Function: sub_1180CAB4
; Address:  0x1180CAB4 - 0x1180CF38 (size=1156 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DFE8 (sub_1180DAC0) [Code_Near_Call]
; Callees (5):
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
;   -> 0x11815BE0 (sub_11815BE0) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
; ============================================================================

sub_1180CAB4:
  ; XREF IN: 0x1180DFE8(Code_Near_Call)
  1180CAB4  F727                      STW     .D2    A15, *B15--(8)
  1180CAB6  7796                      STDW    .D2    B13:B12, *B15--(8)
  1180CAB8  7795                      STDW    .D2    B11:B10, *B15--(8)
  1180CABA  F731                      STW     .D2    B3, *B15--(8)
  1180CABC  000080EF          .fphead n, l, W, BU, nobr, nosat, 1111100b
  1180CAC0  7727                      STW     .D2    A14, *B15--(8)
  1180CAC2  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180CAC4  C4353C05                  STDW    .D2    A11:A10, *B15--(8)
  1180CAC8  52E8FF07                  ADDK    .S2    -48, B15
  1180CACC  DA1F1005                  MV      .L2X   A4, B10
  1180CAD0  6E3A0000                  LDW     .D2    *B14(0E8h), B0  ; XREF OUT: 0x1182D5F0:dword_1182D5F0
  1180CAD4  6E6C                      NOP            4
  1180CAD6  67EA                [!B0] MVK     .L2    1, B4
  1180CAD8  20814020          ||[B0]  BNOP    .S1    loc_1180CB40, 4  ; XREF OUT: 0x1180CB40:loc_1180CB40
  1180CADC  000820E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  1180CAE0  7E3A0032            [!B0] STW     .D2    B4, *B14(0E8h)  ; XREF OUT: 0x1182D5F0:dword_1182D5F0
  1180CAE4  29C0B001                  MVK     .S1    6180h, A3
  1180CAE8  5AA30002          ||      MVK     .L2    0, B4
  1180CAEC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816180:unk_11816180
  1180CAF0  56020C02                  STH     .D1    B4, *A3
  1180CAF4  938A                      MVK     .S2    12, B5
  1180CAF6  D1B1                      ADD     .L2X   B5, A3, B5
  1180CAF8  C512                      STH     .D2    B4, *B5
  1180CAFA  2706                      MVK     .L2    0, B4
  1180CAFC  002002EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  1180CB00  58800C03          ||      ADD     .L1    4, A3, A6
  1180CB04  8AFD1202                  SET     .S2    B4, 23, 29, B4
  1180CB08  4411                      STW     .D1    B4, *A6
  1180CB0A  A606                      MVK     .L1    0, A5
  1180CB0C  41BD9801          ||      ADDAW   .D1    A6, 5, A3
  1180CB10  28A86102          ||      MVK     .S1    0FFFFC350h, A4
  1180CB14  68000002                  MVKH    .S1    0, A4
  1180CB18  44030C02                  STDW    .D1    A5:A4, *A3
  1180CB1C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  1180CB20  2BB03C02                  MVK     .S2    7960h, B4
  1180CB24  43E08302          ||      MVK     .D2    -1, B5
  1180CB28  5A801403          ||      ADD     .L2    4, B5, B6
  1180CB2C  6AFF7F02                  MVKH    .S2    0FFFE0000h, B4
  1180CB30  C6031802                  STDW    .D2    B5:B4, *B6
  1180CB34  30CF                      ADD     .L1    -2, A6, A3
  1180CB36  CE82              ||      MV      .S1    A5, A4
  1180CB38  34020C02                  STB     .D1    A4, *A3
  1180CB3C  000400E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
loc_1180CB40:
  ; XREF IN: 0x1180CAD8(Code_Near_Jump)
  1180CB40  6E3B0000                  LDW     .D2    *B14(0ECh), B0  ; XREF OUT: 0x1182D5F4:dword_1182D5F4
  1180CB44  6E6C                      NOP            4
  1180CB46  67EA                [!B0] MVK     .L2    1, B4
  1180CB48  90060020          ||[B0]  B       .S1    loc_1180CB74  ; XREF OUT: 0x1180CB74:loc_1180CB74
  1180CB4C  7E3B0032            [!B0] STW     .D2    B4, *B14(0ECh)  ; XREF OUT: 0x1182D5F4:dword_1182D5F4
  1180CB50  6E3C0020            [B0]  LDW     .D2    *B14(0F0h), B0  ; XREF OUT: 0x1182D5F8:dword_1182D5F8
  1180CB54  00400000                  NOP            3
  1180CB58  1010E70F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180CB5C  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180CB60  28D43002                  MVK     .S1    61A8h, A4
  1180CB64  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118161A8:unk_118161A8
  1180CB68  62418301                  ADDKPC  .S2    loc_1180CB6C, B3, 2  ; XREF OUT: 0x1180CB6C:loc_1180CB6C
loc_1180CB6C:
  ; XREF IN: 0x1180CB68(Code_Near_Jump)
  1180CB6C  6E3C0000                  LDW     .D2    *B14(0F0h), B0  ; XREF OUT: 0x1182D5F8:dword_1182D5F8
  1180CB70  00400000                  NOP            3
loc_1180CB74:
  ; XREF IN: 0x1180CB48(Code_Near_Jump)
  1180CB74  6E0C                      NOP
  1180CB76  67EA                [!B0] MVK     .L2    1, B4
  1180CB78  90080020          ||[B0]  B       .S1    loc_1180CBA4  ; XREF OUT: 0x1180CBA4:loc_1180CBA4
  1180CB7C  000800E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180CB80  7E3C0032            [!B0] STW     .D2    B4, *B14(0F0h)  ; XREF OUT: 0x1182D5F8:dword_1182D5F8
  1180CB84  6E3D0020            [B0]  LDW     .D2    *B14(0F4h), B0  ; XREF OUT: 0x1182D5FC:dword_1182D5FC
  1180CB88  00400000                  NOP            3
  1180CB8C  1008E70F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180CB90  28E83002                  MVK     .S1    61D0h, A4
  1180CB94  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118161D0:unk_118161D0
  1180CB98  62418701                  ADDKPC  .S2    loc_1180CB9C, B3, 2  ; XREF OUT: 0x1180CB9C:loc_1180CB9C
loc_1180CB9C:
  ; XREF IN: 0x1180CB98(Code_Near_Jump)
  1180CB9C  6E3D0000                  LDW     .D2    *B14(0F4h), B0  ; XREF OUT: 0x1182D5FC:dword_1182D5FC
  1180CBA0  00400000                  NOP            3
loc_1180CBA4:
  ; XREF IN: 0x1180CB78(Code_Near_Jump)
  1180CBA4  6E0C                      NOP
  1180CBA6  67EA                [!B0] MVK     .L2    1, B4
  1180CBA8  20811220          ||[B0]  BNOP    .S1    loc_1180CBC4, 4  ; XREF OUT: 0x1180CBC4:loc_1180CBC4
  1180CBAC  7E3D0032            [!B0] STW     .D2    B4, *B14(0F4h)  ; XREF OUT: 0x1182D5FC:dword_1182D5FC
  1180CBB0  1004E70F                  B       .S1    sub_118003C0  ; XREF OUT: 0x118003C0:sub_118003C0
  1180CBB4  28FC3002                  MVK     .S1    61F8h, A4
  1180CBB8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x118161F8:unk_118161F8
  1180CBBC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180CBC0  62418101                  ADDKPC  .S2    loc_1180CBC4, B3, 2  ; XREF OUT: 0x1180CBC4:loc_1180CBC4
loc_1180CBC4:
  ; XREF IN: 0x1180CBA8(Code_Near_Jump), 0x1180CBC0(Code_Near_Jump)
  1180CBC4  28049701                  MVK     .S1    2E08h, A3
  1180CBC8  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822E08:flt_11822E08
  1180CBCC  64230C02                  LDDW    .D1    *A3(8), A5:A4
  1180CBD0  64030C03                  LDDW    .D1    *A3, A7:A6
  1180CBD4  5A003D02                  ADD     .L2    8, B15, B4
  1180CBD8  6E2C                      NOP            2
  1180CBDA  4520                      STDW    .D2    A5:A4, *B4(8)
  1180CBDC  000004E8          .fphead n, l, DW/NDW, W, nobr, nosat, 1000000b
  1180CBE0  C4031003                  STDW    .D2    A7:A6, *B4
  1180CBE4  2A1C1702                  MVK     .S2    2E38h, B4
  1180CBE8  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822E38:flt_11822E38
  1180CBEC  6D30                      LDDW    .D2    *B4(8), B7:B6
  1180CBEE  4D10                      LDDW    .D2    *B4, B5:B4
  1180CBF0  42093F04                  ADD     .D2    B15, 18h, B8
  1180CBF4  00200000                  NOP            2
  1180CBF8  C6232003                  STDW    .D2    B7:B6, *B8(8)
  1180CBFC  000004E1          .fphead n, l, DW/NDW, W, nobr, nosat, 0001000b
  1180CC00  C6032002                  STDW    .D2    B5:B4, *B8
  1180CC04  2808B005                  MVK     .S1    6010h, A11
  1180CC08  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x11816010:unk_11816010
  1180CC0C  6402AC01                  LDW     .D1    *A11, A3
  1180CC10  08188E01                  EXTU    .S1    A3, 16, 24, A3
  1180CC14  A641                      CMPEQ   .L1    2, A3, A0
  1180CC16  2A0E                [A0]  BNOP    .S1    loc_1180CC70, 0  ; XREF OUT: 0x1180CC70:loc_1180CC70
  1180CC18  2AFCB0C2          ||[A0]  MVK     .S2    61F8h, B5
  1180CC1C  008810E4          .fphead p, l, W, BU, br, nosat, 0100000b
  1180CC20  2BD430C2            [A0]  MVK     .S2    61A8h, B4
  1180CC24  28E830C7          ||[A0]  MVK     .S1    61D0h, A14
  1180CC28  EBC088C2            [A0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118161F8:unk_118161F8
  1180CC2C  E8C008C7          ||[A0]  MVKH    .S1    11810000h, A14  ; XREF OUT: 0x118161D0:unk_118161D0
  1180CC30  EAC008C2            [A0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118161A8:unk_118161A8
  1180CC34  D81F14C5            [A0]  MV      .L1X   B5, A10
  1180CC38  D81F90C7            [A0]  MV      .L1X   B4, A15
  1180CC3C  586A0C00                  CMPEQ   .L1    3, A3, A0
  1180CC40  2BFCB0C2            [A0]  MVK     .S2    61F8h, B5
  1180CC44  28E830C7          ||[A0]  MVK     .S1    61D0h, A14
  1180CC48  2BD430C2            [A0]  MVK     .S2    61A8h, B4
  1180CC4C  E8C008C7          ||[A0]  MVKH    .S1    11810000h, A14  ; XREF OUT: 0x118161D0:unk_118161D0
  1180CC50  2141B8D0            [!A0] BNOP    .S1    loc_1180CF20, 2  ; XREF OUT: 0x1180CF20:loc_1180CF20
  1180CC54  EAC088C2          ||[A0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118161F8:unk_118161F8
  1180CC58  EAC008C2            [A0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x118161A8:unk_118161A8
  1180CC5C  D81F14C5            [A0]  MV      .L1X   B5, A10
  1180CC60  D81F90C7            [A0]  MV      .L1X   B4, A15
  1180CC64  58A38001                  MVK     .L1    0, A3
  1180CC68  68C0DF01                  MVKH    .S1    0BF800000h, A3
  1180CC6C  35CD                      STW     .D2    A7, *-B15(28h)
  1180CC6E  0AA4                      BNOP    .S1    loc_1180CC80, 5  ; XREF OUT: 0x1180CC80:loc_1180CC80
loc_1180CC70:
  ; XREF IN: 0x1180CC16(Code_Near_Jump)
  1180CC70  58A38001                  MVK     .L1    0, A3
  1180CC74  88FD8E01                  SET     .S1    A3, 23, 29, A3
  1180CC78  F442BD01                  STW     .D2    A3, *B15(28h)
  1180CC7C  008000E1          .fphead n, l, W, BU, br, nosat, 0001000b
loc_1180CC80:
  ; XREF IN: 0x1180CC6E(Code_Near_Jump)
  1180CC80  2E080100                  LDB     .D2    *B14(108h), B0  ; XREF OUT: 0x1182D610:byte_1182D610
  1180CC84  20A13030            [!B0] BNOP    .S1    loc_1180CCE0, 5  ; XREF OUT: 0x1180CCE0:loc_1180CCE0
  1180CC88  130BE70F                  B       .S2    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  1180CC8C  28BA3006          ||      MVK     .S1    6174h, A12
  1180CC90  2BC03002                  MVK     .S2    6180h, B4
  1180CC94  E8C00806          ||      MVKH    .S1    11810000h, A12  ; XREF OUT: 0x11816174:off_11816174
  1180CC98  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816180:unk_11816180
  1180CC9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180CCA0  62018301                  ADDKPC  .S2    loc_1180CCAC, B3, 0  ; XREF OUT: 0x1180CCAC:loc_1180CCAC
  1180CCA4  4692                      MV      .L1X   B4, A4
  1180CCA6  0796              ||      MV      .L2X   A12, B4
  1180CCA8  00000000                  NOP
loc_1180CCAC:
  ; XREF IN: 0x1180CCA0(Code_Near_Jump)
  1180CCAC  1307E71F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180CCB0  8687              ||      MV      .L1    A15, A4
  1180CCB2  0796              ||      MV      .L2X   A12, B4
  1180CCB4  28AEB001                  MVK     .S1    615Ch, A3
  1180CCB8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181615C:off_1181615C
  1180CCBC  040140E2          .fphead n, l, W, BU, nobr, nosat, 0010010b
  1180CCC0  0687                      MV      .L1    A14, A4
  1180CCC2  C791                      MV      .L2X   A3, B4
  1180CCC4  1203E71F          ||      CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180CCC8  2AB43002                  MVK     .S2    6168h, B4
  1180CCCC  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816168:off_11816168
  1180CCD0  1303E71F                  CALLP   .S2    sub_118004D8, B3  ; XREF OUT: 0x118004D8:sub_118004D8
  1180CCD4  0685              ||      MV      .L1    A10, A4
  1180CCD6  2706                      MVK     .L2    0, B4
  1180CCD8  3E080102                  STB     .D2    B4, *B14(108h)  ; XREF OUT: 0x1182D610:byte_1182D610
  1180CCDC  020020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
loc_1180CCE0:
  ; XREF IN: 0x1180CC84(Code_Near_Jump)
  1180CCE0  40FDAD01                  ADDAW   .D1    A11, 0Fh, A3
  1180CCE4  64028C01                  LDW     .D1    *A3, A3
  1180CCE8  5AA30002                  MVK     .L2    0, B4
  1180CCEC  6A502002                  MVKH    .S2    40A00000h, B4
  1180CCF0  58A3800F                  MVK     .L1    0, A31
  1180CCF4  68CBA10F                  MVKH    .S1    43960000h, A31
  1180CCF8  08398F01                  EXTU    .S1    A3, 25, 25, A3
  1180CCFC  38098C01                  INTSPU  .L1    A3, A3
  1180CD00  00600000                  NOP            4
  1180CD04  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180CD08  00400000                  NOP            3
  1180CD0C  1A927C02                  ADDSP   .L2X   B4, A31, B4
  1180CD10  00400000                  NOP            3
  1180CD14  7E380002                  STW     .D2    B4, *B14(0E0h)  ; XREF OUT: 0x1182D5E8:dword_1182D5E8
  1180CD18  FD060016                  ADDAW   .D1X   B15, 6, A12
  1180CD1C  5AA31002          ||      MVK     .L2    4, B4
  1180CD20  F7623D02                  STW     .D2    B4, *B15(2Ch)
  1180CD24  5810BD06          ||      ADD     .L1X   8, B15, A13
loc_1180CD28:
  ; XREF IN: 0x1180CE50(Code_Near_Jump)
  1180CD28  6536B401                  LDW     .D1    *A13++(4), A3
  1180CD2C  E6022802          ||      LDW     .D2    *B10, B4
  1180CD30  28C03002                  MVK     .S1    6180h, A4
  1180CD34  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816180:unk_11816180
  1180CD38  9061E70F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180CD3C  62018A01                  ADDKPC  .S2    loc_1180CD48, B3, 0  ; XREF OUT: 0x1180CD48:loc_1180CD48
  1180CD40  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180CD44  00400000                  NOP            3
loc_1180CD48:
  ; XREF IN: 0x1180CD3C(Code_Near_Jump)
  1180CD48  E7362802                  LDW     .D2    *B10++(4), B4
  1180CD4C  6436B001          ||      LDW     .D1    *A12++(4), A3
  1180CD50  7C3E0002                  STW     .D2    A4, *B14(0F8h)  ; XREF OUT: 0x1182D600:dword_1182D600
  1180CD54  8687                      MV      .L1    A15, A4
  1180CD56  6E2C                      NOP            2
  1180CD58  935DE71F                  CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180CD5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  1180CD60  029E0C02          ||      MPYSP   .M2X   B4, A3, B4
  1180CD64  7C3F0002                  STW     .D2    A4, *B14(0FCh)  ; XREF OUT: 0x1182D604:dword_1182D604
  1180CD68  6C3E8001                  LDW     .D2    *B14(0F8h), A3  ; XREF OUT: 0x1182D600:dword_1182D600
  1180CD6C  008E1002                  MPYSP   .M1    A4, A4, A4
  1180CD70  00400000                  NOP            3
  1180CD74  006E8C01                  MPYSP   .M1    A3, A3, A3
  1180CD78  00400000                  NOP            3
  1180CD7C  18828C05                  ADDSP   .L1    A4, A3, A11
  1180CD80  6E4C                      NOP            3
  1180CD82  8685                      MV      .L1    A11, A4
  1180CD84  12CC1110          ||      CALLP   .S2    sub_11815BE0, B3  ; XREF OUT: 0x11815BE0:sub_11815BE0
  1180CD88  DA1F9006                  MV      .L2X   A4, B13
  1180CD8C  A88BDB01                  MVK     .S1    0FFFFB717h, A3
  1180CD90  E8689C01                  MVKH    .S1    38D10000h, A3
  1180CD94  A06E0D00                  CMPLTSP .S1    A11, A3, A0
  1180CD98  D80F8CC5            [A0]  MV      .L1    A3, A11
  1180CD9C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180CDA0  6E418002                  LDW     .D2    *B14(104h), B5  ; XREF OUT: 0x1182D60C:dword_1182D60C
  1180CDA4  6E3E8005                  LDW     .D2    *B14(0F8h), B11  ; XREF OUT: 0x1182D600:dword_1182D600
  1180CDA8  6E3F0006                  LDW     .D2    *B14(0FCh), B12  ; XREF OUT: 0x1182D604:dword_1182D604
  1180CDAC  6E400002                  LDW     .D2    *B14(100h), B4  ; XREF OUT: 0x1182D608:dword_1182D608
  1180CDB0  00400000                  NOP            3
  1180CDB4  026E9502                  MPYSP   .M2    B11, B5, B5
  1180CDB8  028E1102                  MPYSP   .M2    B12, B4, B4
  1180CDBC  00400000                  NOP            3
  1180CDC0  3AA21002                  SUBSP   .L2    B5, B4, B4
  1180CDC4  6E6C                      NOP            4
  1180CDC6  4692                      MV      .L1X   B4, A4
  1180CDC8  13041210          ||      CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180CDCC  DA1F2C02          ||      MV      .L2X   A11, B4
  1180CDD0  7E408005                  STW     .D2    B11, *B14(100h)  ; XREF OUT: 0x1182D608:dword_1182D608
  1180CDD4  7E410006                  STW     .D2    B12, *B14(104h)  ; XREF OUT: 0x1182D60C:dword_1182D60C
  1180CDD8  2833B301                  MVK     .S1    6666h, A3
  1180CDDC  080040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180CDE0  68B3DF01                  MVKH    .S1    0BF660000h, A3
  1180CDE4  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  1180CDE8  D80F0CC2            [A0]  MV      .L1    A3, A4
  1180CDEC  2833B301                  MVK     .S1    6666h, A3
  1180CDF0  68B39F01                  MVKH    .S1    3F660000h, A3
  1180CDF4  608E0C00                  CMPGTSP .S1    A4, A3, A0
  1180CDF8  D80F0CC2            [A0]  MV      .L1    A3, A4
  1180CDFC  00000000                  NOP
  1180CE00  4792                      MV      .L2X   A4, B4
  1180CE02  0687              ||      MV      .L1    A14, A4
  1180CE04  9245E71F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180CE08  E442BD01                  LDW     .D2    *B15(28h), A3
  1180CE0C  A857BB0F                  MVK     .S1    76AFh, A31
  1180CE10  E8F7A20F                  MVKH    .S1    45EF0000h, A31
  1180CE14  6E380002                  LDW     .D2    *B14(0E0h), B4  ; XREF OUT: 0x1182D5E8:dword_1182D5E8
  1180CE18  00000000                  NOP
  1180CE1C  030020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180CE20  008E0C02                  MPYSP   .M1    A4, A3, A4
  1180CE24  00400000                  NOP            3
  1180CE28  00EE9301                  MPYSP   .M1    A31, A4, A3
  1180CE2C  00400000                  NOP            3
  1180CE30  38721009                  SUBSP   .L1X   A3, B4, A18
  1180CE34  D81FB401                  MV      .L1X   B13, A3
  1180CE38  200F8C08                  ABSSP   .S1    A3, A17
  1180CE3C  00000000                  NOP
  1180CE40  8798                      MV      .L2X   A17, B4
  1180CE42  0685              ||      MV      .L1    A10, A4
  1180CE44  923DE71F          ||      CALLP   .S2    sub_1180082C, B3  ; XREF OUT: 0x1180082C:sub_1180082C
  1180CE48  4DFD                      LDW     .D2    *-B15(2Ch), A8
  1180CE4A  6E6C                      NOP            4
  1180CE4C  00FE                      ADD     .L1X   -1, B4, A0
  1180CE4E  41EE              ||      ADD     .L2    -1, B4, B4
  1180CE50  21A174CF            [A0]  BNOP    .S1    loc_1180CD28, 5  ; XREF OUT: 0x1180CD28:loc_1180CD28
  1180CE54  F6623D02          ||      STW     .D2    B4, *B15(2Ch)
  1180CE58  6E348002                  LDW     .D2    *B14(0D0h), B5  ; XREF OUT: 0x1182D5D8:dword_1182D5D8
  1180CE5C  4300A0E1          .fphead n, l, W, BU, nobr, nosat, 0001101b
  1180CE60  6E370002                  LDW     .D2    *B14(0DCh), B4  ; XREF OUT: 0x1182D5E4:dword_1182D5E4
  1180CE64  00400000                  NOP            3
  1180CE68  A2BE4400                  CMPLTSP .S2X   B5, A17, B0
  1180CE6C  DA1F4822            [B0]  MV      .L2X   A18, B4
  1180CE70  7E370022            [B0]  STW     .D2    B4, *B14(0DCh)  ; XREF OUT: 0x1182D5E4:dword_1182D5E4
  1180CE74  6E358002                  LDW     .D2    *B14(0D4h), B5  ; XREF OUT: 0x1182D5DC:dword_1182D5DC
  1180CE78  00600000                  NOP            4
  1180CE7C  A2BE1000                  CMPLTSP .S2X   B5, A4, B0
  1180CE80  E6C9                [!B0] MVK     .L1    0, A3
  1180CE82  E6A9                [B0]  MVK     .L1    1, A3
  1180CE84  A0101002                  SPDP    .S1X   B4, A5:A4
  1180CE88  58A30003                  MVK     .L1    0, A6
  1180CE8C  208B1402                  ABSDP   .S1    A5:A4, A5:A4
  1180CE90  00000000                  NOP
  1180CE94  2800F803                  MVK     .S1    0FFFFF000h, A7
  1180CE98  E83FA003                  MVKH    .S1    407F0000h, A7
  1180CE9C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180CEA0  608A1800                  CMPGTDP .S1    A5:A4, A7:A6, A0
  1180CEA4  00000000                  NOP
  1180CEA8  7C3680D1            [!A0] STW     .D2    A3, *B14(0D8h)  ; XREF OUT: 0x1182D5E0:dword_1182D5E0
  1180CEAC  DA1F18C2            [A0]  MV      .L2X   A6, B4
  1180CEB0  7E3600C2            [A0]  STW     .D2    B4, *B14(0D8h)  ; XREF OUT: 0x1182D5E0:dword_1182D5E0
  1180CEB4  2A0040C2            [A0]  MVK     .S2    0FFFF8000h, B4
  1180CEB8  EAFF21C2            [A0]  MVKH    .S2    43FF0000h, B4
  1180CEBC  D80F98C1            [A0]  MV      .L1    A6, A3
  1180CEC0  7A011002                  SPTRUNC .L2    B4, B4
  1180CEC4  6E4C                      NOP            3
  1180CEC6  2752                      CMPGT   .L2    0, B4, B0
  1180CEC8  52000222            [B0]  ADDK    .S2    1024, B4
  1180CECC  283C3002                  MVK     .S1    6078h, A4
  1180CED0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816078:unk_11816078
  1180CED4  16229302                  LDBU    .D1    *A4(19h), B5
  1180CED8  A2FC0C03                  SHL     .S2X   A3, 7, B6
  1180CEDC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180CEE0  9239                      MVK     .S1    25, A3
  1180CEE2  B081                      ADD     .L1    A4, A3, A3
  1180CEE4  00000000                  NOP
  1180CEE8  0A399702                  EXTU    .S2    B5, 25, 25, B5
  1180CEEC  FACF9402                  OR      .L2    B6, B5, B5
  1180CEF0  36028C02                  STB     .D1    B5, *A3
  1180CEF4  04829102                  LDHU    .D1    *A4(18h), A5
  1180CEF8  0AD61202                  EXTU    .S2    B4, 22, 22, B4
  1180CEFC  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180CF00  00400000                  NOP            3
  1180CF04  C8099402                  CLR     .S1    A5, 0, 9, A5
  1180CF08  F9BF9001                  OR      .L1X   A5, B4, A3
  1180CF0C  A0E18F02          ||      ADD     .S1    -1, A3, A5
  1180CF10  B402                      STH     .D1    A3, *A5
  1180CF12  3CE0                      LDW     .D1    *A4(1Ch), A3
  1180CF14  C196                      ADD     .L2X   4, A5, B4
  1180CF16  6E4C                      NOP            3
  1180CF18  B025                      ADD     .L1    1, A3, A3
  1180CF1A  3500                      STW     .D2    A3, *B4
  1180CF1C  000002EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
loc_1180CF20:
  ; XREF IN: 0x1180CC50(Code_Near_Jump)
  1180CF20  52188007                  ADDK    .S2    48, B15
  1180CF24  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180CF26  77C6                      LDDW    .D2    *++B15(8), A13:A12
  1180CF28  7767                      LDW     .D2    *++B15(8), A14
  1180CF2A  F771                      LDW     .D2    *++B15(8), B3
  1180CF2C  6E0C                      NOP
  1180CF2E  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180CF30  77D6                      LDDW    .D2    *++B15(8), B13:B12
  1180CF32  F767                      LDW     .D2    *++B15(8), A15
  1180CF34  62A38C00                  BNOP    .S2    B3, 5
