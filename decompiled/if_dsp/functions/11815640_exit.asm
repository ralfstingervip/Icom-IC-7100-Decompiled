; ============================================================================
; Function: exit
; Address:  0x11815640 - 0x11815720 (size=224 bytes, chunks=1)
; Callers (1):
;   <- 0x11815D54 (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x11815FC0 (sub_11815FC0) [Code_Near_Call]
; ============================================================================

exit:
  ; XREF IN: 0x11815D54(Code_Near_Call), 0x11815D50(Data_Offset)
  11815640  2948E601                  MVK     .S1    0FFFFCC90h, A3
  11815644  F454BC05          ||      STW     .D2    A11, *B15--(8)
  11815648  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC90:dword_1181CC90
  1181564C  64028C01                  LDW     .D1    *A3, A3
  11815650  5AA3FC02                  MVK     .L2    -1, B5
  11815654  AAFF7F02                  MVK     .S2    0FFFFFFFFh, B4
  11815658  EAFF7F02                  MVKH    .S2    0FFFF0000h, B4
  1181565C  7A8A9402                  CMPEQ   .L2    B4, B5, B5
  11815660  580A8C01                  CMPEQ   .L1    0, A3, A3
  11815664  F4223C05                  STW     .D2    A10, *B15(4)
  11815668  A9B5                      OR      .L2X   B5, A3, B0
  1181566A  EB06                [B0]  BNOP    .S2    loc_11815696, 0  ; XREF OUT: 0x11815696:loc_11815696
  1181566C  284AE621          ||[B0]  MVK     .S1    0FFFFCC94h, A3
  11815670  63031030            [!B0] B       .S2    B4
  11815674  E8C08821          ||[B0]  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC94:off_1181CC94
  11815678  64028C21            [B0]  LDW     .D1    *A3, A3
  1181567C  208080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  11815680  4646                      MV      .L1    A4, A10
  11815682  6E2C                      NOP            2
  11815684  62018201                  ADDKPC  .S2    loc_11815688, B3, 0  ; XREF OUT: 0x11815688:loc_11815688
loc_11815688:
  ; XREF IN: 0x11815684(Code_Near_Jump)
  11815688  284AE601                  MVK     .S1    0FFFFCC94h, A3
  1181568C  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC94:off_1181CC94
  11815690  64028C01                  LDW     .D1    *A3, A3
  11815694  6E4C                      NOP            3
loc_11815696:
  ; XREF IN: 0x1181566A(Code_Near_Jump)
  11815696  6E0C                      NOP
  11815698  62130C00                  B       .S2X   A3
  1181569C  000020E4          .fphead n, l, W, BU, nobr, nosat, 0100001b
  118156A0  62818101                  ADDKPC  .S2    loc_118156A4, B3, 4  ; XREF OUT: 0x118156A4:loc_118156A4
loc_118156A4:
  ; XREF IN: 0x118156A0(Code_Near_Jump)
  118156A4  2A466602                  MVK     .S2    0FFFFCC8Ch, B4
  118156A8  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181CC8C:dword_1181CC8C
  118156AC  0D10                      LDW     .D2    *B4, B0
  118156AE  0685                      MV      .L1    A10, A4
  118156B0  00400000                  NOP            3
  118156B4  10050030            [!B0] B       .S1    loc_118156C8  ; XREF OUT: 0x118156C8:loc_118156C8
  118156B8  62030020            [B0]  B       .S2    B0
  118156BC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  118156C0  00600000                  NOP            4
  118156C4  62018201                  ADDKPC  .S2    loc_118156C8, B3, 0  ; XREF OUT: 0x118156C8:loc_118156C8
loc_118156C8:
  ; XREF IN: 0x118156B4(Code_Near_Jump), 0x118156C4(Code_Near_Jump)
  118156C8  2844E601                  MVK     .S1    0FFFFCC88h, A3
  118156CC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC88:dword_1181CC88
  118156D0  64020C00                  LDW     .D1    *A3, A0
  118156D4  6E6C                      NOP            4
  118156D6  3A05                [!A0] BNOP    .S1    loc_118156E8, 0  ; XREF OUT: 0x118156E8:loc_118156E8
  118156D8  621300C0            [A0]  B       .S2X   A0
  118156DC  008000E4          .fphead n, l, W, BU, br, nosat, 0100000b
  118156E0  00600000                  NOP            4
  118156E4  62018201                  ADDKPC  .S2    loc_118156E8, B3, 0  ; XREF OUT: 0x118156E8:loc_118156E8
loc_118156E8:
  ; XREF IN: 0x118156D6(Code_Near_Jump), 0x118156E4(Code_Near_Jump)
  118156E8  284CE601                  MVK     .S1    0FFFFCC98h, A3
  118156EC  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC98:off_1181CC98
  118156F0  64028C01                  LDW     .D1    *A3, A3
  118156F4  62130C00                  B       .S2X   A3
  118156F8  62818801                  ADDKPC  .S2    loc_11815700, B3, 4  ; XREF OUT: 0x11815700:loc_11815700
  118156FC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11815700:
  ; XREF IN: 0x118156F8(Code_Near_Jump)
  11815700  12180110                  CALLP   .S2    sub_11815FC0, B3  ; XREF OUT: 0x11815FC0:sub_11815FC0
loc_11815704:
  ; XREF IN: 0x11815704(Code_Near_Jump)
  11815704  20A10100                  BNOP    .S1    loc_11815704, 5  ; XREF OUT: 0x11815704:loc_11815704
  11815708  00000000                  NOP
  1181570C  00000000                  NOP
  11815710  00000000                  NOP
  11815714  00000000                  NOP
  11815718  00000000                  NOP
  1181571C  00000000                  NOP
