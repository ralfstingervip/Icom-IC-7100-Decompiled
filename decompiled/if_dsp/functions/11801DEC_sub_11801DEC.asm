; ============================================================================
; Function: sub_11801DEC
; Address:  0x11801DEC - 0x11802094 (size=680 bytes, chunks=1)
; Callers (1):
;   <- 0x118022F0 (sub_11802094) [Code_Near_Call]
; Callees (2):
;   -> 0x11815DE0 (sub_11815DE0) [Code_Near_Call]
;   -> 0x11814F80 (sub_11814F80) [Code_Near_Call]
; ============================================================================

sub_11801DEC:
  ; XREF IN: 0x118022F0(Code_Near_Call)
  11801DEC  F727                      STW     .D2    A15, *B15--(8)
  11801DEE  7736                      STW     .D2    B12, *B15--(8)
  11801DF0  7795                      STDW    .D2    B11:B10, *B15--(8)
  11801DF2  F731                      STW     .D2    B3, *B15--(8)
  11801DF4  7727                      STW     .D2    A14, *B15--(8)
  11801DF6  7786                      STDW    .D2    A13:A12, *B15--(8)
  11801DF8  7785                      STDW    .D2    A11:A10, *B15--(8)
  11801DFA  F7CC                      SUBAW   .D2    B15, 6, B15
  11801DFC  000080EF          .fphead n, l, W, BU, nobr, nosat, 1111100b
  11801E00  4742                      MV      .L2    B4, B2
  11801E02  4F32              ||      MV      .S2X   A4, B1
  11801E04  2606                      MVK     .L1    0, A4
  11801E06  9201              ||      MVK     .S1    0, A3
  11801E08  59A38471            [!B2] MVK     .L1    1, A3
  11801E0C  A8000052          ||[!B1] MVK     .S1    1, A4
  11801E10  F86F1000                  OR      .L1    A3, A4, A0
  11801E14  20A13EC1            [A0]  BNOP    .S1    loc_1180207C, 5  ; XREF OUT: 0x1180207C:loc_1180207C
  11801E18  6E2E0100                  LDW     .D2    *B14(4B8h), B0  ; XREF OUT: 0x1182D9C0:dword_1182D9C0
  11801E1C  050060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11801E20  5AA30402                  MVK     .L2    1, B4
  11801E24  6C2F8105                  LDW     .D2    *B14(4BCh), A11  ; XREF OUT: 0x1182D9C4:dword_1182D9C4
  11801E28  00200000                  NOP            2
  11801E2C  7E2E0132            [!B0] STW     .D2    B4, *B14(4B8h)  ; XREF OUT: 0x1182D9C0:dword_1182D9C0
  11801E30  28249431            [!B0] MVK     .S1    2848h, A3
  11801E34  68C18831            [!B0] MVKH    .S1    11820000h, A3  ; XREF OUT: 0x11822848:flt_11822848
  11801E38  64028C35            [!B0] LDW     .D1    *A3, A11
  11801E3C  00600000                  NOP            4
  11801E40  7C2F8135            [!B0] STW     .D2    A11, *B14(4BCh)  ; XREF OUT: 0x1182D9C4:dword_1182D9C4
  11801E44  2812B001                  MVK     .S1    6024h, A3
  11801E48  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816024:unk_11816024
  11801E4C  64028C01                  LDW     .D1    *A3, A3
  11801E50  1EC00402                  LDBU    .D2    *B14(4C0h), B4  ; XREF OUT: 0x1182D9C8:byte_1182D9C8
  11801E54  00400000                  NOP            3
  11801E58  08188D01                  EXTU    .S1    A3, 8, 24, A3
  11801E5C  00000000                  NOP
  11801E60  7A9A0C00                  CMPEQ   .L2X   B4, A3, B0
  11801E64  3CC08431            [!B0] STB     .D2    A3, *B14(4C0h)  ; XREF OUT: 0x1182D9C8:byte_1182D9C8
  11801E68  08188F31            [!B0] EXTU    .S1    A3, 24, 24, A3
  11801E6C  D84B0D30            [!B0] CMPLTU  .L1    0Ah, A3, A0
  11801E70  58A30020            [B0]  MVK     .L1    0, A0
  11801E74  58A3A8C1            [A0]  MVK     .L1    10, A3
  11801E78  2A241432            [!B0] MVK     .S2    2848h, B4
  11801E7C  6AC10832            [!B0] MVKH    .S2    11820000h, B4  ; XREF OUT: 0x11822848:flt_11822848
  11801E80  00000000                  NOP
  11801E84  D81F1032            [!B0] MV      .L1X   B4, A4
  11801E88  646A9035            [!B0] LDW     .D1    *A4[A3], A11
  11801E8C  00600000                  NOP            4
  11801E90  7C2F8135            [!B0] STW     .D2    A11, *B14(4BCh)  ; XREF OUT: 0x1182D9C4:dword_1182D9C4
  11801E94  2ECC0400                  LDB     .D2    *B14(4CCh), B0  ; XREF OUT: 0x1182D9D4:byte_1182D9D4
  11801E98  00600000                  NOP            4
  11801E9C  23212130            [!B0] BNOP    .S2    loc_11801F04, 1  ; XREF OUT: 0x11801F04:loc_11801F04
  11801EA0  6F320132          ||[!B0] LDW     .D2    *B14(4C8h), B4  ; XREF OUT: 0x1182D9D0:dword_1182D9D0
  11801EA4  281A4F33          ||[!B0] MVK     .S1    0FFFF9E34h, A6
  11801EA8  E8C00833            [!B0] MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11819E34:unk_11819E34
  11801EAC  5A800733            [!B0] SUB     .L2    B1, 4, B6
  11801EB0  DA1F9832            [!B0] MV      .L2X   A6, B5
  11801EB4  429C9432            [!B0] ADDAW   .D2    B5, B4, B5
  11801EB8  2706                      MVK     .L2    0, B4
  11801EBA  9302              ||      MVK     .S2    0, B5
  11801EBC  001000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11801EC0  3ECC0402                  STB     .D2    B4, *B14(4CCh)  ; XREF OUT: 0x1182D9D4:byte_1182D9D4
  11801EC4  9313                      MVK     .S2    16, B7
  11801EC6  4692              ||      MV      .L1X   B4, A4
  11801EC8  F18F                      ADD     .L2    -4, B7, B7
  11801ECA  C6B2              ||      MV      .L1X   B5, A5
  11801ECC  2A1C4F03          ||      MVK     .S2    0FFFF9E38h, B6
  11801ED0  A2039C06                  MVC     .S2    B7, ILC
  11801ED4  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11819E38:unk_11819E38
  11801ED8  670C                      SPLOOPD        1
  11801EDA  3017              ||      ADD     .L1X   8, B6, A3
  11801EDC  3410C0E8          .fphead n, l, W, BU, nobr, nosat, 1000110b
  11801EE0  C7571802                  STDW    .D2    B5:B4, *B6++(10h)
  11801EE4  44570C02          ||      STDW    .D1    A5:A4, *A3++(10h)
  11801EE8  00400308                  SPKERNEL        1,0
  11801EEC  6E320102                  LDW     .D2    *B14(4C8h), B4  ; XREF OUT: 0x1182D9D0:dword_1182D9D0
  11801EF0  281A4F03                  MVK     .S1    0FFFF9E34h, A6
  11801EF4  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x11819E34:unk_11819E34
  11801EF8  E18C                      ADD     .L2    -4, B1, B6
  11801EFA  47B3                      MV      .L2X   A6, B5
  11801EFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11801F00  429C9402                  ADDAW   .D2    B5, B4, B5
loc_11801F04:
  ; XREF IN: 0x11801E9C(Code_Near_Jump)
  11801F04  5A809004                  ADD     .L2    4, B4, B9
  11801F08  5B003D04                  ADD     .L2    8, B15, B8
  11801F0C  58A31002          ||      MVK     .L1    4, A4
  11801F10  E6329803                  LDW     .D2    *++B6(4), B7
  11801F14  C03E9802                  ADDAD   .D1    A6, 1, A5
  11801F18  00400000                  NOP            3
  11801F1C  F6329403                  STW     .D2    B7, *++B5(4)
  11801F20  33FA                      MVK     .S2    63, B4
  11801F22  10EE              ||      ADD     .L1    -1, A4, A1
  11801F24  A3031007                  MVC     .S2    B4, RILC
  11801F28  5AC01302          ||      SUB     .L2    B4, 2, B4
  11801F2C  01A08380            [A1]  SPLOOPD        2
  11801F30  6FDA              ||      MVC     .S2    B4, ILC
  11801F32  BC0C                      LDW     .D1    *A5++(4), A3
  11801F34  6E4C                      NOP            3
  11801F36  672C                      SPMASK         1
  11801F38  D81F1C02          ||      MV      .L1X   B7, A4
  11801F3C  010820E6          .fphead n, l, W, BU, nobr, nosat, 0110001b
  11801F40  A08E0C00                  CMPLTSP .S1    A4, A3, A0
  11801F44  01404304                  SPKERNEL        2,1
  11801F48  D80F0CC2          ||[A0]  MV      .L1    A3, A4
loc_11801F4C:
  ; XREF IN: 0x11801F68(Code_Near_Jump)
  11801F4C  6E0C                      NOP
  11801F4E  4792                      MV      .L2X   A4, B4
  11801F50  F6362002                  STW     .D2    B4, *B8++(4)
  11801F54  E6321882            [A1]  LDW     .D2    *++B6(4), B4
  11801F58  C13E9802                  ADDAD   .D1    A6, 1, A5
  11801F5C  000010E1          .fphead p, l, W, BU, nobr, nosat, 0001000b
  11801F60  F6321482          ||[A1]  STW     .D2    B4, *++B5(4)
  11801F64  00200300                  SPMASKR
  11801F68  2221F68F            [A1]  BNOP    .S2    loc_11801F4C, 1  ; XREF OUT: 0x11801F4C:loc_11801F4C
  11801F6C  90EC                      ADD     .L1    -1, A1, A1
  11801F6E  6E0C                      NOP
  11801F70  4692                      MV      .L1X   B4, A4
  11801F72  B3FB              ||      MVK     .S2    63, B7
  11801F74  5AC09F03                  SUB     .L2    B7, 2, B7
  11801F78  7E310102                  STW     .D2    B4, *B14(4C4h)  ; XREF OUT: 0x1182D9CC:dword_1182D9CC
  11801F7C  000100E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11801F80  00000000                  NOP
  11801F84  0A5A2702                  EXTU    .S2    B9, 26, 26, B4
  11801F88  A947E101                  MVK     .S1    0FFFFC28Fh, A3
  11801F8C  7F320102          ||      STW     .D2    B4, *B14(4C8h)  ; XREF OUT: 0x1182D9D0:dword_1182D9D0
  11801F90  5AA30802          ||      MVK     .L2    2, B4
  11801F94  E93A9E01                  MVKH    .S1    3C750000h, A3
  11801F98  ABEB5105          ||      MVK     .S2    0FFFFA3D7h, B10
  11801F9C  D81F3C07          ||      MV      .L1X   B15, A14
  11801FA0  C6E5                      MV      .L1    A3, A15
  11801FA2  4E56              ||      MV      .S1X   B4, A10
  11801FA4  6B1F2105          ||      MVKH    .S2    423E0000h, B10
  11801FA8  5B008B05          ||      SUB     .L2    B2, 8, B11
  11801FAC  C2090506          ||      SUB     .D2    B1, 8, B12
loc_11801FB0:
  ; XREF IN: 0x11802024(Code_Near_Jump)
  11801FB0  64333806                  LDDW    .D1    *++A14(8), A13:A12
  11801FB4  A08E2D00                  CMPLTSP .S1    A12, A11, A0
  11801FB8  7402B8C5            [A0]  STW     .D1    A11, *A14
  11801FBC  030030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  11801FC0  10C42700                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11801FC4  66023802                  LDW     .D1    *A14, B4
  11801FC8  62418401                  ADDKPC  .S2    loc_11801FD0, B3, 2  ; XREF OUT: 0x11801FD0:loc_11801FD0
  11801FCC  D80F3C02                  MV      .L1    A15, A4
loc_11801FD0:
  ; XREF IN: 0x11801FC8(Code_Near_Jump)
  11801FD0  E6523002                  LDW     .D2    *++B12(8), B4
  11801FD4  00600000                  NOP            4
  11801FD8  029E1002                  MPYSP   .M2X   B4, A4, B4
  11801FDC  00400000                  NOP            3
  11801FE0  024E1102                  MPYSP   .M2    B10, B4, B4
  11801FE4  00400000                  NOP            3
  11801FE8  F6522C02                  STW     .D2    B4, *++B11(8)
  11801FEC  A0AE2D00                  CMPLTSP .S1    A13, A11, A0
  11801FF0  7422B8C5            [A0]  STW     .D1    A11, *A14(4)
  11801FF4  13C02710                  CALLP   .S2    sub_11815DE0, B3  ; XREF OUT: 0x11815DE0:sub_11815DE0
  11801FF8  67223802          ||      LDW     .D1    *A14(4), B4
  11801FFC  D80F3C02          ||      MV      .L1    A15, A4
  11802000  E6223002                  LDW     .D2    *B12(4), B4
  11802004  009E9001                  MPYSP   .M1X   A4, B4, A3
  11802008  00600000                  NOP            4
  1180200C  025E0D02                  MPYSP   .M2X   B10, A3, B4
  11802010  00400000                  NOP            3
  11802014  F6222C02                  STW     .D2    B4, *B11(4)
  11802018  59E02B00                  SUB     .L1    A10, 1, A0
  1180201C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11802020  A0E12B05          ||      ADD     .S1    -1, A10, A10
  11802024  20A1E4CF            [A0]  BNOP    .S1    loc_11801FB0, 5  ; XREF OUT: 0x11801FB0:loc_11801FB0
  11802028  11B82700                  B       .S1    sub_11815DE0  ; XREF OUT: 0x11815DE0:sub_11815DE0
  1180202C  7CE70002          ||      STW     .D2    A4, *B14(39Ch)  ; XREF OUT: 0x1182D8A4:dword_1182D8A4
  11802030  E4423C02                  LDW     .D2    *B15(8), A4
  11802034  62418701                  ADDKPC  .S2    loc_1180203C, B3, 2  ; XREF OUT: 0x1180203C:loc_1180203C
  11802038  DA1F2C02                  MV      .L2X   A11, B4
loc_1180203C:
  ; XREF IN: 0x11802034(Code_Near_Jump)
  1180203C  12EC2510                  CALLP   .S2    sub_11814F80, B3  ; XREF OUT: 0x11814F80:sub_11814F80
  11802040  58A38001                  MVK     .L1    0, A3
  11802044  68A4A101                  MVKH    .S1    43480000h, A3
  11802048  006E9001                  MPYSP   .M1    A3, A4, A3
  1180204C  00400000                  NOP            3
  11802050  78018C01                  SPTRUNC .L1    A3, A3
  11802054  6E4C                      NOP            3
  11802056  A651                      CMPGT   .L1    0, A3, A0
  11802058  E609                [A0]  MVK     .L1    0, A3
  1180205A  6728                [A0]  MVK     .L2    1, B0
  1180205C  002000EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11802060  2A8000D2          ||[!A0] MVK     .S2    100h, B4
  11802064  FA980CD0            [!A0] CMPGT   .L2X   B4, A3, B0
  11802068  23A10400                  BNOP    .S2    loc_11802070, 5  ; XREF OUT: 0x11802070:loc_11802070
  1180206C  A87F8031          ||[!B0] MVK     .S1    0FFh, A3
loc_11802070:
  ; XREF IN: 0x11802068(Code_Near_Jump)
  11802070  28453002                  MVK     .S1    608Ah, A4
  11802074  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181608A:unk_1181608A
  11802078  34029001                  STB     .D1    A3, *A4
loc_1180207C:
  ; XREF IN: 0x11801E14(Code_Near_Jump)
  1180207C  520C8007                  ADDK    .S2    24, B15
  11802080  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11802082  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11802084  7767                      LDW     .D2    *++B15(8), A14
  11802086  F771                      LDW     .D2    *++B15(8), B3
  11802088  6E0C                      NOP
  1180208A  77D5                      LDDW    .D2    *++B15(8), B11:B10
  1180208C  7776                      LDW     .D2    *++B15(8), B12
  1180208E  F767                      LDW     .D2    *++B15(8), A15
  11802090  62A38C00                  BNOP    .S2    B3, 5
