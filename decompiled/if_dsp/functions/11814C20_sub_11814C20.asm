; ============================================================================
; Function: sub_11814C20
; Address:  0x11814C20 - 0x11814DC0 (size=416 bytes, chunks=1)
; Callers (2):
;   <- 0x118158D4 (sub_118158C0) [Code_Near_Call]
;   <- 0x11815908 (sub_118158C0) [Code_Near_Call]
; Callees (2):
;   -> 0x11815B40 (sub_11815B40) [Code_Near_Jump]
;   -> 0x11815AA0 (sub_11815AA0) [Code_Near_Call]
; ============================================================================

sub_11814C20:
  ; XREF IN: 0x118158D4(Code_Near_Call), 0x11815908(Code_Near_Call)
  11814C20  7735                      STW     .D2    B10, *B15--(8)
  11814C22  4602              ||      MV      .L1    A4, A0
  11814C24  2B4A6602          ||      MVK     .S2    0FFFFCC94h, B4
  11814C28  A1E19001          ||      ADD     .S1    7, A4, A3
  11814C2C  5AA36005          ||      MVK     .L2    -8, B10
  11814C30  7786                      STDW    .D2    A13:A12, *B15--(8)
  11814C32  C6B5              ||      MV      .L1X   B3, A13
  11814C34  29506606          ||      MVK     .S1    0FFFFCCA0h, A12
  11814C38  122E00D0          ||[!A0] B       .S2    loc_11814D90  ; XREF OUT: 0x11814D90:loc_11814D90
  11814C3C  030320E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  11814C40  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181CC94:off_1181CC94
  11814C44  C4353C05          ||      STDW    .D2    A11:A10, *B15--(8)
  11814C48  E60210C2            [A0]  LDW     .D2    *B4, B4
  11814C4C  E8C00806                  MVKH    .S1    11810000h, A12  ; XREF OUT: 0x1181CCA0:off_1181CCA0
  11814C50  580F0F05                  AND     .L1    -8, A3, A10
  11814C54  58A38005                  MVK     .L1    0, A11
  11814C58  6E0C                      NOP
  11814C5A  6F02                      BNOP    .S2    B4, 0
  11814C5C  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11814C60  62818101                  ADDKPC  .S2    loc_11814C64, B3, 4  ; XREF OUT: 0x11814C64:loc_11814C64
loc_11814C64:
  ; XREF IN: 0x11814C60(Code_Near_Jump)
  11814C64  64023000                  LDW     .D1    *A12, A0
  11814C68  6E6C                      NOP            4
  11814C6A  47D0                      MV      .L2X   A0, B6
  11814C6C  111300D0          ||[!A0] B       .S1    loc_11814CF8  ; XREF OUT: 0x11814CF8:loc_11814CF8
  11814C70  2B4CE6D3          ||[!A0] MVK     .S2    0FFFFCC98h, B7
  11814C74  D80F0001          ||      MV      .L1    A0, A2
  11814C78  EAC088D3            [!A0] MVKH    .S2    11810000h, B7  ; XREF OUT: 0x1181CC98:off_1181CC98
  11814C7C  200080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11814C80  D81F9801                  MV      .L1X   B6, A3
  11814C84  65028CC1            [A0]  LDW     .D1    *A3, A3
  11814C88  D81F18D0          ||[!A0] MV      .L1X   B6, A0
  11814C8C  59A300A0            [A2]  MVK     .L1    0, A0
  11814C90  A01618B2          ||[!A2] MV      .S1X   B6, A4
  11814C94  101400C0            [A0]  B       .S1    loc_11814D20  ; XREF OUT: 0x11814D20:loc_11814D20
  11814C98  00200000                  NOP            2
  11814C9C  F86B2800                  CMPLTU  .L1    A3, A10, A0
  11814CA0  3AA9                [!A0] BNOP    .S1    loc_11814CE8, 5  ; XREF OUT: 0x11814CE8:loc_11814CE8
  11814CA2  E728              ||[A0]  MVK     .L2    1, B1
  11814CA4  00E08345            [B1]  SPLOOPW        0Ch
  11814CA8  6ECC                      NOP            7
  11814CAA  672C                      SPMASK         1
  11814CAC  D81F9800          ||      MV      .L1X   B6, A1
  11814CB0  64228440            [B1]  LDW     .D1    *A1(4), A1
  11814CB4  6E2C                      NOP            2
  11814CB6  E72C                      SPMASK         3
  11814CB8  06A5              ||      MV      .L1    A10, A5
  11814CBA  C700              ||      MV      .L2    B1, B0
  11814CBC  2198A0EC          .fphead n, l, W, BU, br, nosat, 1100101b
  11814CC0  58A38050            [!B1] MVK     .L1    0, A1
  11814CC4  D90F8421            [B0]  MV      .L1    A1, A3
  11814CC8  64020482          ||[A1]  LDW     .D1    *A1, A4
  11814CCC  29000090            [!A1] MVK     .S1    0, A0
  11814CD0  F88B1480          ||[A1]  CMPLTU  .L1    A4, A5, A0
  11814CD4  E748                [!A0] MVK     .L2    0, B1
  11814CD6  6E0C                      NOP
  11814CD8  C700                      MV      .L2    B1, B0
  11814CDA  6E0C                      NOP
  11814CDC  000010EC          .fphead p, l, W, BU, nobr, nosat, 1100000b
  11814CE0  00400300                  SPKERNEL        0,0
  11814CE4  C7D1                      MV      .L2X   A3, B6
  11814CE6  C646              ||      MV      .L1    A5, A10
loc_11814CE8:
  ; XREF IN: 0x11814CA0(Code_Near_Jump)
  11814CE8  D91F1800                  MV      .L1X   B6, A0
  11814CEC  2A4CE603          ||      MVK     .S2    0FFFFCC98h, B7
  11814CF0  2A08                [A0]  BNOP    .S1    loc_11814D20, 0  ; XREF OUT: 0x11814D20:loc_11814D20
  11814CF2  4693              ||      MV      .L1X   B6, A4
  11814CF4  EAC08803          ||      MVKH    .S2    11810000h, B7  ; XREF OUT: 0x1181CC98:off_1181CC98
loc_11814CF8:
  ; XREF IN: 0x11814C6C(Code_Near_Jump)
  11814CF8  E6021CD2            [!A0] LDW     .D2    *B7, B4
  11814CFC  048340E2          .fphead n, l, W, BU, br, nosat, 0010010b
  11814D00  10C801C0            [A0]  B       .S1    sub_11815B40  ; XREF OUT: 0x11815B40:sub_11815B40
  11814D04  6E4C                      NOP            3
  11814D06  6F02                      BNOP    .S2    B4, 0
  11814D08  62818301                  ADDKPC  .S2    loc_11814D0C, B3, 4  ; XREF OUT: 0x11814D0C:loc_11814D0C
loc_11814D0C:
  ; XREF IN: 0x11814D08(Code_Near_Jump)
  11814D0C  8685                      MV      .L1    A11, A4
  11814D0E  77C5              ||      LDDW    .D2    *++B15(8), A11:A10
  11814D10  8776              ||      MV      .L2X   A13, B3
  11814D12  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11814D14  EF01              ||      BNOP    .S2    B3, 0
  11814D16  7775                      LDW     .D2    *++B15(8), B10
  11814D18  00600000                  NOP            4
  11814D1C  C00240E7          .fphead n, l, W, BU, nobr, nosat, 0111010b
loc_11814D20:
  ; XREF IN: 0x11814C94(Code_Near_Jump), 0x11814CF0(Code_Near_Jump)
  11814D20  D81F9803                  MV      .L1X   B6, A7
  11814D24  63018301                  ADDKPC  .S2    loc_11814D2C, B3, 0  ; XREF OUT: 0x11814D2C:loc_11814D2C
  11814D28  64021C04          ||      LDW     .D1    *A7, A8
loc_11814D2C:
  ; XREF IN: 0x11814D24(Code_Near_Jump)
  11814D2C  78401D02                  ADD     .L1    A10, A7, A4
  11814D30  5006                      ADD     .L1    8, A4, A5
  11814D32  4006                      ADD     .L1    8, A4, A4
  11814D34  F800A901                  SUB     .L1    A8, A10, A3
  11814D38  D8EB0D00                  CMPLTU  .L1    0Fh, A3, A0
  11814D3C  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11814D40  7B500D02                  ADD     .L2X   B10, A3, B4
  11814D44  E7021CD2          ||[!A0] LDW     .D2    *B7, B4
  11814D48  100800D0          ||[!A0] B       .S1    loc_11814D80  ; XREF OUT: 0x11814D80:loc_11814D80
  11814D4C  10AC01C0            [A0]  B       .S1    sub_11815AA0  ; XREF OUT: 0x11815AA0:sub_11815AA0
  11814D50  D81F18D5            [!A0] MV      .L1X   B6, A10
  11814D54  6402A8D1            [!A0] LDW     .D1    *A10, A3
  11814D58  00000000                  NOP
  11814D5C  620310D0            [!A0] B       .S2    B4
  11814D60  63018201                  ADDKPC  .S2    loc_11814D68, B3, 0  ; XREF OUT: 0x11814D68:loc_11814D68
  11814D64  76021402          ||      STW     .D1    B4, *A5
loc_11814D68:
  ; XREF IN: 0x11814D60(Code_Near_Jump)
  11814D68  CD11                      LDW     .D2    *B7, B4
  11814D6A  4673                      MV      .L1X   B6, A3
  11814D6C  74020C05                  STW     .D1    A10, *A3
  11814D70  D81F1805                  MV      .L1X   B6, A10
  11814D74  6402A801                  LDW     .D1    *A10, A3
  11814D78  62031000                  B       .S2    B4
  11814D7C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
loc_11814D80:
  ; XREF IN: 0x11814D48(Code_Near_Jump)
  11814D80  62418301                  ADDKPC  .S2    loc_11814D8C, B3, 2  ; XREF OUT: 0x11814D8C:loc_11814D8C
  11814D84  D82F8C01                  OR      .L1    1, A3, A3
  11814D88  7402A801                  STW     .D1    A3, *A10
loc_11814D8C:
  ; XREF IN: 0x11814D80(Code_Near_Jump)
  11814D8C  5800A905                  ADD     .L1    8, A10, A11
loc_11814D90:
  ; XREF IN: 0x11814C38(Code_Near_Jump)
  11814D90  8776                      MV      .L2X   A13, B3
  11814D92  8685              ||      MV      .L1    A11, A4
  11814D94  77C5              ||      LDDW    .D2    *++B15(8), A11:A10
  11814D96  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11814D98  EF01              ||      BNOP    .S2    B3, 0
  11814D9A  7775                      LDW     .D2    *++B15(8), B10
  11814D9C  000B00EE          .fphead n, l, W, BU, nobr, nosat, 1110000b
  11814DA0  00600000                  NOP            4
  11814DA4  00000000                  NOP
  11814DA8  00000000                  NOP
  11814DAC  00000000                  NOP
  11814DB0  00000000                  NOP
  11814DB4  00000000                  NOP
  11814DB8  00000000                  NOP
  11814DBC  00000000                  NOP
