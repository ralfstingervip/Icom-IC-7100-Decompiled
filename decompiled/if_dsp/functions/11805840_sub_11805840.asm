; ============================================================================
; Function: sub_11805840
; Address:  0x11805840 - 0x118058B0 (size=112 bytes, chunks=1)
; ============================================================================

sub_11805840:
  11805840  282AB001                  MVK     .S1    6054h, A3
  11805844  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816054:unk_11816054
  11805848  64028C01                  LDW     .D1    *A3, A3
  1180584C  08F70E02                  EXTU    .S1    A3, 23, 23, A4
  11805850  6E0C                      NOP
  11805852  4792                      MV      .L2X   A4, B4
  11805854  8A6B9103                  SET     .S2    B4, 11, 11, B7
  11805858  AB3A8602                  MVK     .S2    0C75h, B5
  1180585C  000010E2          .fphead p, l, W, BU, nobr, nosat, 0010000b
  11805860  C783              ||      MV      .L2    B7, B4
  11805862  278F                      MVK     .L2    12, B6
  11805864  5BC01B04                  SUB     .L2    B6, 2, B8
  11805868  2A000403          ||      MVK     .S2    800h, B6
  1180586C  01A00301                  SPLOOPD        3
  11805870  A203A006          ||      MVC     .S2    B8, ILC
  11805874  7ACF1000                  AND     .L2    B6, B4, B0
  11805878  FAAD1022            [B0]  XOR     .L2    B5, B4, B4
  1180587C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11805880  4182                      ADD     .L2    B4, B4, B4
  11805882  E61C                      SPKERNEL        0,1
  11805884  A26C1102                  SHL     .S2    B4, 0Bh, B4
  11805888  FAEF1002                  OR      .L2    B7, B4, B4
  1180588C  5AA38002                  MVK     .L2    0, B5
  11805890  7EEC8002                  STW     .D2    B5, *B14(3B0h)  ; XREF OUT: 0x1182D8B8:dword_1182D8B8
  11805894  7EED8002                  STW     .D2    B5, *B14(3B4h)  ; XREF OUT: 0x1182D8BC:dword_1182D8BC
  11805898  08DF0E00                  EXTU    .S1    A3, 22, 31, A0
  1180589C  000020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  118058A0  7EEB00D2            [!A0] STW     .D2    B4, *B14(3ACh)  ; XREF OUT: 0x1182D8B4:dword_1182D8B4
  118058A4  DAED13C2            [A0]  NOT     .L2    B4, B4
  118058A8  7EEB00C2            [A0]  STW     .D2    B4, *B14(3ACh)  ; XREF OUT: 0x1182D8B4:dword_1182D8B4
  118058AC  62A38C00                  BNOP    .S2    B3, 5
