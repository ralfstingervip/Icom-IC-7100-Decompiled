; ============================================================================
; Function: sub_1180EE70
; Address:  0x1180EE70 - 0x1180F1A4 (size=820 bytes, chunks=1)
; Callers (1):
;   <- 0x1180F940 (sub_1180F498) [Code_Near_Call]
; Callees (3):
;   -> 0x11815E40 (sub_11815E40) [Code_Near_Call]
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x11801098 (sub_11801098) [Code_Near_Call]
; ============================================================================

sub_1180EE70:
  ; XREF IN: 0x1180F940(Code_Near_Call)
  1180EE70  7736                      STW     .D2    B12, *B15--(8)
  1180EE72  7795                      STDW    .D2    B11:B10, *B15--(8)
  1180EE74  F731                      STW     .D2    B3, *B15--(8)
  1180EE76  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180EE78  6E680000                  LDW     .D2    *B14(1A0h), B0  ; XREF OUT: 0x1182D6A8:dword_1182D6A8
  1180EE7C  000000E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  1180EE80  4756                      MV      .L2X   A4, B10
  1180EE82  6E4C                      NOP            3
  1180EE84  21813020            [B0]  BNOP    .S1    loc_1180EEE0, 4  ; XREF OUT: 0x1180EEE0:loc_1180EEE0
  1180EE88  5AA30432          ||[!B0] MVK     .L2    1, B4
  1180EE8C  7E680032            [!B0] STW     .D2    B4, *B14(1A0h)  ; XREF OUT: 0x1182D6A8:dword_1182D6A8
  1180EE90  294EB101                  MVK     .S1    629Ch, A3
  1180EE94  5AA30002          ||      MVK     .L2    0, B4
  1180EE98  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181629C:unk_1181629C
  1180EE9C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180EEA0  76020C02                  STW     .D1    B4, *A3
  1180EEA4  58808C01                  ADD     .L1    4, A3, A3
  1180EEA8  76020C02                  STW     .D1    B4, *A3
  1180EEAC  2606                      MVK     .L1    0, A4
  1180EEAE  930A              ||      MVK     .S2    8, B5
  1180EEB0  69C05F02                  MVKH    .S1    0BF800000h, A4
  1180EEB4  D1B1              ||      ADD     .L2X   B5, A3, B5
  1180EEB6  C500                      STW     .D2    A4, *B5
  1180EEB8  D18E                      ADD     .L2    -4, B5, B5
  1180EEBA  C510                      STW     .D2    B4, *B5
  1180EEBC  400000ED          .fphead n, l, W, BU, nobr, nosat, 1101000b
  1180EEC0  AB666603                  MVK     .S2    0FFFFCCCDh, B6
  1180EEC4  427D1402          ||      ADDAW   .D2    B5, 3, B4
  1180EEC8  6AE61E03                  MVKH    .S2    3DCC0000h, B6
  1180EECC  F6021003                  STW     .D2    B6, *B4
  1180EED0  10F00D00                  B       .S1    sub_11815E40  ; XREF OUT: 0x11815E40:sub_11815E40
  1180EED4  28403402                  MVK     .S1    6880h, A4
  1180EED8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816880:unk_11816880
  1180EEDC  62418801                  ADDKPC  .S2    loc_1180EEE0, B3, 2  ; XREF OUT: 0x1180EEE0:loc_1180EEE0
loc_1180EEE0:
  ; XREF IN: 0x1180EE84(Code_Near_Jump), 0x1180EEDC(Code_Near_Jump)
  1180EEE0  28143005                  MVK     .S1    6028h, A10
  1180EEE4  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x11816028:unk_11816028
  1180EEE8  6402A801                  LDW     .D1    *A10, A3
  1180EEEC  4E8A0002                  LDH     .D2    *B14(114h), B4  ; XREF OUT: 0x1182D61C:word_1182D61C
  1180EEF0  2E168102                  LDB     .D2    *B14(116h), B5  ; XREF OUT: 0x1182D61E:byte_1182D61E
  1180EEF4  00200000                  NOP            2
  1180EEF8  08398E01                  EXTU    .S1    A3, 17, 25, A3
  1180EEFC  00000000                  NOP
  1180EF00  7A9A0C02                  CMPEQ   .L2X   B4, A3, B4
  1180EF04  67FA                      XOR     .L2    B4, 1, B4
  1180EF06  29A6                      OR      .L2    B5, B4, B0
  1180EF08  20A16430            [!B0] BNOP    .S1    loc_1180EFC8, 5  ; XREF OUT: 0x1180EFC8:loc_1180EFC8
  1180EF0C  5C8A8001                  STH     .D2    A3, *B14(114h)  ; XREF OUT: 0x1182D61C:word_1182D61C
  1180EF10  2B543106                  MVK     .S2    62A8h, B12
  1180EF14  58A30002          ||      MVK     .L1    0, A4
  1180EF18  69C05F02                  MVKH    .S1    0BF800000h, A4
  1180EF1C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180EF20  EAC00806          ||      MVKH    .S2    11810000h, B12  ; XREF OUT: 0x118162A8:unk_118162A8
  1180EF24  D80F9005                  MV      .L1    A4, A11
  1180EF28  F402B005                  STW     .D2    A11, *B12
  1180EF2C  5B80B305                  SUB     .L2    B12, 4, B11
  1180EF30  2A000002          ||      MVK     .S2    0, B4
  1180EF34  F6022C02                  STW     .D2    B4, *B11
  1180EF38  38098C01                  INTSPU  .L1    A3, A3
  1180EF3C  5AA30002                  MVK     .L2    0, B4
  1180EF40  58A30002                  MVK     .L1    0, A4
  1180EF44  68502002                  MVKH    .S1    40A00000h, A4
  1180EF48  008E8C01                  MPYSP   .M1    A4, A3, A3
  1180EF4C  6ACB2102                  MVKH    .S2    43960000h, B4
  1180EF50  10D40D00                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180EF54  62018A01                  ADDKPC  .S2    loc_1180EF68, B3, 0  ; XREF OUT: 0x1180EF68:loc_1180EF68
  1180EF58  18721002                  ADDSP   .L1X   A3, B4, A4
  1180EF5C  5AA30002                  MVK     .L2    0, B4
  1180EF60  6AFD2202                  MVKH    .S2    45FA0000h, B4
  1180EF64  00000000                  NOP
loc_1180EF68:
  ; XREF IN: 0x1180EF54(Code_Near_Jump)
  1180EF68  A0001003                  SPDP    .S1    A4, A7:A6
  1180EF6C  58A30004                  MVK     .L1    0, A8
  1180EF70  20CB1C03                  ABSDP   .S1    A7:A6, A7:A6
  1180EF74  00000000                  NOP
  1180EF78  A87BE304                  MVK     .S1    0FFFFC6F7h, A9
  1180EF7C  68589F04                  MVKH    .S1    3EB00000h, A9
  1180EF80  68005004                  MVKH    .S1    0A0000000h, A8
  1180EF84  A0CA2000                  CMPLTDP .S1    A7:A6, A9:A8, A0
  1180EF88  00000000                  NOP
  1180EF8C  C25D2CD2            [!A0] SUBAW   .D2    B11, 2, B4
  1180EF90  F40210D2            [!A0] STW     .D2    A4, *B4
  1180EF94  AA66E6D2            [!A0] MVK     .S2    0FFFFCCCDh, B5
  1180EF98  6BE6DED2            [!A0] MVKH    .S2    0BDCC0000h, B5
  1180EF9C  427D2CD2          ||[!A0] ADDAW   .D2    B11, 3, B4
  1180EFA0  F60290D2            [!A0] STW     .D2    B5, *B4
  1180EFA4  5A8030D2            [!A0] ADD     .L2    4, B12, B4
  1180EFA8  F40290D5            [!A0] STW     .D2    A11, *B4
  1180EFAC  280680C1            [A0]  MVK     .S1    0Ch, A3
  1180EFB0  A86666C2            [A0]  MVK     .S1    0FFFFCCCDh, A4
  1180EFB4  7970ACC1            [A0]  ADD     .L1X   A3, B11, A3
  1180EFB8  68E61EC2          ||[A0]  MVKH    .S1    3DCC0000h, A4
  1180EFBC  74020CC2            [A0]  STW     .D1    A4, *A3
  1180EFC0  5AA30002                  MVK     .L2    0, B4
  1180EFC4  3E160102                  STB     .D2    B4, *B14(116h)  ; XREF OUT: 0x1182D61E:byte_1182D61E
loc_1180EFC8:
  ; XREF IN: 0x1180EF08(Code_Near_Jump)
  1180EFC8  C15DA901                  SUBAW   .D1    A10, 0Ah, A3
  1180EFCC  6E460002          ||      LDW     .D2    *B14(118h), B4  ; XREF OUT: 0x1182D620:dword_1182D620
  1180EFD0  64020C02                  LDW     .D1    *A3, A4
  1180EFD4  6E4C                      NOP            3
  1180EFD6  4656                      MV      .L1X   B4, A10
  1180EFD8  024A                      EXTU    .S1    A4, 10, 31, A0
  1180EFDA  2AD5                [A0]  BNOP    .S1    loc_1180F068, 5  ; XREF OUT: 0x1180F068:loc_1180F068
  1180EFDC  008000EC          .fphead n, l, W, BU, br, nosat, 1100000b
  1180EFE0  64828C01                  LDW     .D1    *A3(10h), A3
  1180EFE4  28443102                  MVK     .S1    6288h, A4
  1180EFE8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816288:unk_11816288
  1180EFEC  6E2C                      NOP            2
  1180EFEE  C245                      SHRU    .S1    A3, 2, A3
  1180EFF0  588F8D01                  AND     .L1    12, A3, A3
  1180EFF4  78808C01                  ADD     .L1    A4, A3, A3
  1180EFF8  64028C01                  LDW     .D1    *A3, A3
  1180EFFC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180F000  00600000                  NOP            4
  1180F004  38420D05                  SUBSP   .L1    A10, A3, A10
  1180F008  3A920C02                  SUBSP   .L2X   B4, A3, B4
  1180F00C  A706                      MVK     .L2    0, B5
  1180F00E  6E2C                      NOP            2
  1180F010  A28E1400                  CMPLTSP .S2    B4, B5, B0
  1180F014  7E460032            [!B0] STW     .D2    B4, *B14(118h)  ; XREF OUT: 0x1182D620:dword_1182D620
  1180F018  A83DB031            [!B0] MVK     .S1    607Bh, A3
  1180F01C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180F020  E8C08831            [!B0] MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181607B:unk_1181607B
  1180F024  14028C31            [!B0] LDBU    .D1    *A3, A3
  1180F028  AA3D3032            [!B0] MVK     .S2    607Bh, B4
  1180F02C  EAC00832            [!B0] MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181607B:unk_1181607B
  1180F030  00200000                  NOP            2
  1180F034  D84F8C31            [!B0] OR      .L1    2, A3, A3
  1180F038  B4029031            [!B0] STB     .D2    A3, *B4
  1180F03C  D81F1425            [B0]  MV      .L1X   B5, A10
  1180F040  7C460025            [B0]  STW     .D2    A10, *B14(118h)  ; XREF OUT: 0x1182D620:dword_1182D620
  1180F044  AA3D3022            [B0]  MVK     .S2    607Bh, B4
  1180F048  EAC00822            [B0]  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181607B:unk_1181607B
  1180F04C  96021022            [B0]  LDBU    .D2    *B4, B4
  1180F050  AA3DB022            [B0]  MVK     .S2    607Bh, B5
  1180F054  EAC08822            [B0]  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x1181607B:unk_1181607B
  1180F058  00200000                  NOP            2
  1180F05C  5AAF1322            [B0]  AND     .L2    -3, B4, B4
  1180F060  B6021422            [B0]  STB     .D2    B4, *B5
  1180F064  20A13400                  BNOP    .S1    loc_1180F0C8, 5  ; XREF OUT: 0x1180F0C8:loc_1180F0C8
loc_1180F068:
  ; XREF IN: 0x1180EFDA(Code_Near_Jump)
  1180F068  C05E0C02                  ADDAD   .D1    A3, 2, A4
  1180F06C  64029001                  LDW     .D1    *A4, A3
  1180F070  2A443102                  MVK     .S2    6288h, B4
  1180F074  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816288:unk_11816288
  1180F078  6E2C                      NOP            2
  1180F07A  C245                      SHRU    .S1    A3, 2, A3
  1180F07C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F080  588F8D01                  AND     .L1    12, A3, A3
  1180F084  6E0C                      NOP
  1180F086  C191                      ADD     .L2X   B4, A3, B4
  1180F088  4D10                      LDW     .D2    *B4, B4
  1180F08A  6E6C                      NOP            4
  1180F08C  18521105                  ADDSP   .L1X   A10, B4, A10
  1180F090  58A38001                  MVK     .L1    0, A3
  1180F094  88FD8E01                  SET     .S1    A3, 23, 29, A3
  1180F098  00000000                  NOP
  1180F09C  0000C0E0          .fphead n, l, W, BU, nobr, nosat, 0000110b
  1180F0A0  604E0D00                  CMPGTSP .S1    A10, A3, A0
  1180F0A4  7C4600D5            [!A0] STW     .D2    A10, *B14(118h)  ; XREF OUT: 0x1182D620:dword_1182D620
  1180F0A8  D90F0CC5            [A0]  MV      .L1    A3, A10
  1180F0AC  7C4680C1          ||[A0]  STW     .D2    A3, *B14(118h)  ; XREF OUT: 0x1182D620:dword_1182D620
  1180F0B0  AA3D3002                  MVK     .S2    607Bh, B4
  1180F0B4  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181607B:unk_1181607B
  1180F0B8  5D12                      LDBU    .D2    *B4, B5
  1180F0BA  6E6C                      NOP            4
  1180F0BC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180F0C0  DA4F9402                  OR      .L2    2, B5, B5
  1180F0C4  B6029002                  STB     .D2    B5, *B4
loc_1180F0C8:
  ; XREF IN: 0x1180F064(Code_Near_Jump)
  1180F0C8  10FBE30F                  B       .S1    sub_11801098  ; XREF OUT: 0x11801098:sub_11801098
  1180F0CC  284E3102                  MVK     .S1    629Ch, A4
  1180F0D0  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181629C:unk_1181629C
  1180F0D4  62418601                  ADDKPC  .S2    loc_1180F0D8, B3, 2  ; XREF OUT: 0x1180F0D8:loc_1180F0D8
loc_1180F0D8:
  ; XREF IN: 0x1180F0D4(Code_Near_Jump)
  1180F0D8  004E9101                  MPYSP   .M1    A10, A4, A3
  1180F0DC  AA960402                  MVK     .S2    92Dh, B4
  1180F0E0  6AD81E02                  MVKH    .S2    3DB00000h, B4
  1180F0E4  00200000                  NOP            2
  1180F0E8  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180F0EC  00400000                  NOP            3
  1180F0F0  F6022802                  STW     .D2    B4, *B10
  1180F0F4  2A3AB102                  MVK     .S2    6274h, B5
  1180F0F8  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816274:unk_11816274
  1180F0FC  E6029402                  LDW     .D2    *B5, B5
  1180F100  00600000                  NOP            4
  1180F104  02AE1005                  MPYSP   .M2    B5, B4, B10
  1180F108  282E3105                  MVK     .S1    625Ch, A10
  1180F10C  E8C00805                  MVKH    .S1    11810000h, A10  ; XREF OUT: 0x1181625C:unk_1181625C
  1180F110  13F3E31F                  CALLP   .S2    sub_11801098, B3  ; XREF OUT: 0x11801098:sub_11801098
  1180F114  D80F2802          ||      MV      .L1    A10, A4
  1180F118  28FEF001                  MVK     .S1    0FFFFE1FCh, A3
  1180F11C  E8939E01                  MVKH    .S1    3D270000h, A3
  1180F120  006E9001                  MPYSP   .M1    A3, A4, A3
  1180F124  2A3C3102                  MVK     .S2    6278h, B4
  1180F128  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816278:unk_11816278
  1180F12C  4D10                      LDW     .D2    *B4, B4
  1180F12E  6E6C                      NOP            4
  1180F130  029E0C02                  MPYSP   .M2X   B4, A3, B4
  1180F134  00400000                  NOP            3
  1180F138  1A822804                  ADDSP   .L2    B4, B10, B8
  1180F13C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180F140  0795                      MV      .L2X   A10, B4
  1180F142  6D10                      LDW     .D2    *B4, B6
  1180F144  AA7BE302                  MVK     .S2    0FFFFC6F7h, B5
  1180F148  5AA30002                  MVK     .L2    0, B4
  1180F14C  6A589F02                  MVKH    .S2    3EB00000h, B5
  1180F150  6A005002                  MVKH    .S2    0A0000000h, B4
  1180F154  A2001803                  SPDP    .S2    B6, B7:B6
  1180F158  00000000                  NOP
  1180F15C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  1180F160  22CB1C03                  ABSDP   .S2    B7:B6, B7:B6
  1180F164  00600000                  NOP            4
  1180F168  A2CA1000                  CMPLTDP .S2    B7:B6, B5:B4, B0
  1180F16C  6E0C                      NOP
  1180F16E  E6E9                [!B0] MVK     .L1    1, A3
  1180F170  58A38021            [B0]  MVK     .L1    0, A3
  1180F174  283C3002                  MVK     .S1    6078h, A4
  1180F178  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816078:unk_11816078
  1180F17C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  1180F180  14029002                  LDBU    .D1    *A4, A5
  1180F184  08F98F01                  EXTU    .S1    A3, 31, 25, A3
  1180F188  6E4C                      NOP            3
  1180F18A  C2C2                      CLR     .S1    A5, 6, 6, A5
  1180F18C  F86F9401                  OR      .L1    A3, A5, A3
  1180F190  3402                      STB     .D1    A3, *A4
  1180F192  0694                      MV      .L1X   B8, A4
  1180F194  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180F196  F771                      LDW     .D2    *++B15(8), B3
  1180F198  6E2C                      NOP            2
  1180F19A  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180F19C  000080EE          .fphead n, l, W, BU, nobr, nosat, 1110100b
  1180F1A0  7776                      LDW     .D2    *++B15(8), B12
  1180F1A2  EFA1                      BNOP    .S2    B3, 5
