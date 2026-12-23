; ============================================================================
; Function: sub_118058B0
; Address:  0x118058B0 - 0x11805980 (size=208 bytes, chunks=1)
; ============================================================================

sub_118058B0:
  ; XREF IN: 0x11816A1C(Data_Offset), 0x1182B7CC(Data_Offset)
  118058B0  DA1F1002                  MV      .L2X   A4, B4
  118058B4  282A3002                  MVK     .S1    6054h, A4
  118058B8  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816054:unk_11816054
  118058BC  64029001                  LDW     .D1    *A4, A3
  118058C0  2876B602                  MVK     .S1    6CECh, A5
  118058C4  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x11816CEC:unk_11816CEC
  118058C8  6E2C                      NOP            2
  118058CA  B400                      STW     .D1    A3, *A5
  118058CC  76021002                  STW     .D1    B4, *A4
  118058D0  0A189102                  EXTU    .S2    B4, 8, 24, B5
  118058D4  08180D02                  EXTU    .S1    A3, 8, 24, A4
  118058D8  789A1400                  CMPEQ   .L1X   A4, B5, A0
  118058DC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  118058E0  4A1897D2            [!A0] EXT     .S2    B5, 24, 24, B5
  118058E4  281A00D2            [!A0] MVK     .S1    34h, A4
  118058E8  F89894D0            [!A0] CMPGT   .L1X   A4, B5, A1
  118058EC  58A384C0            [A0]  MVK     .L1    1, A1
  118058F0  AA198092            [!A1] MVK     .S2    33h, B5
  118058F4  2A440AD3            [!A0] MVK     .S2    1488h, B6
  118058F8  6AC108D3            [!A0] MVKH    .S2    11820000h, B6  ; XREF OUT: 0x11821488:flt_11821488
  118058FC  E6AA98D2            [!A0] LDW     .D2    *B6[B5], B5
  11805900  00600000                  NOP            4
  11805904  7EF380D2            [!A0] STW     .D2    B5, *B14(3CCh)  ; XREF OUT: 0x1182D8D4:dword_1182D8D4
  11805908  09F70E02                  EXTU    .S1    A3, 23, 23, A4
  1180590C  0ADF9200          ||      EXTU    .S2    B4, 22, 31, B1
  11805910  09DF8E01                  EXTU    .S1    A3, 22, 31, A3
  11805914  0AF79202          ||      EXTU    .S2    B4, 23, 23, B5
  11805918  7ABA1001                  CMPEQ   .L2X   B5, A4, B2
  1180591C  7B3A0C00                  CMPEQ   .L2X   B1, A3, B0
  11805920  0ADF9270          ||[!B2] EXTU    .S2    B4, 22, 31, B1
  11805924  5AA30070            [!B2] MVK     .L2    0, B0
  11805928  20A12E20            [B0]  BNOP    .S1    loc_1180597C, 5  ; XREF OUT: 0x1180597C:loc_1180597C
  1180592C  8A6B9503                  SET     .S2    B5, 11, 11, B7
  11805930  AB3A8602                  MVK     .S2    0C75h, B5
  11805934  C783              ||      MV      .L2    B7, B4
  11805936  278F                      MVK     .L2    12, B6
  11805938  5BC01B04                  SUB     .L2    B6, 2, B8
  1180593C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11805940  2A000403          ||      MVK     .S2    800h, B6
  11805944  01A00301                  SPLOOPD        3
  11805948  A203A006          ||      MVC     .S2    B8, ILC
  1180594C  7ACF1000                  AND     .L2    B6, B4, B0
  11805950  FAAD1022            [B0]  XOR     .L2    B5, B4, B4
  11805954  4182                      ADD     .L2    B4, B4, B4
  11805956  E61C                      SPKERNEL        0,1
  11805958  A26C1102                  SHL     .S2    B4, 0Bh, B4
  1180595C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11805960  FAEF1002                  OR      .L2    B7, B4, B4
  11805964  5AA38002                  MVK     .L2    0, B5
  11805968  7EEC8002                  STW     .D2    B5, *B14(3B0h)  ; XREF OUT: 0x1182D8B8:dword_1182D8B8
  1180596C  7EED8002                  STW     .D2    B5, *B14(3B4h)  ; XREF OUT: 0x1182D8BC:dword_1182D8BC
  11805970  7EEB0052            [!B1] STW     .D2    B4, *B14(3ACh)  ; XREF OUT: 0x1182D8B4:dword_1182D8B4
  11805974  DAED1342            [B1]  NOT     .L2    B4, B4
  11805978  7EEB0042            [B1]  STW     .D2    B4, *B14(3ACh)  ; XREF OUT: 0x1182D8B4:dword_1182D8B4
loc_1180597C:
  ; XREF IN: 0x11805928(Code_Near_Jump)
  1180597C  62A38C00                  BNOP    .S2    B3, 5
