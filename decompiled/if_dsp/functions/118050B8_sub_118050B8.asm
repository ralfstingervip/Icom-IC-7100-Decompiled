; ============================================================================
; Function: sub_118050B8
; Address:  0x118050B8 - 0x11805200 (size=328 bytes, chunks=1)
; Callers (1):
;   <- 0x1180504C (sub_11804FE4) [Code_Near_Jump]
; ============================================================================

sub_118050B8:
  ; XREF IN: 0x11816C18(Data_Offset), 0x1182B9C8(Data_Offset)
  118050B8  2A34B002                  MVK     .S2    6068h, B5
  118050BC  008040E6          .fphead n, l, W, BU, br, nosat, 0110010b
  118050C0  EAC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x11816068:unk_11816068
  118050C4  E6021402                  LDW     .D2    *B5, B4
  118050C8  2A803603                  MVK     .S2    6D00h, B6
  118050CC  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x11816D00:unk_11816D00
  118050D0  6E2C                      NOP            2
  118050D2  4511                      STW     .D2    B4, *B6
  118050D4  F4021402                  STW     .D2    A4, *B5
  118050D8  582F9001                  AND     .L1    1, A4, A3
  118050DC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  118050E0  299C1702                  MVK     .S1    2F38h, A4
  118050E4  407C8C02          ||      ADDAW   .D1    A3, A3, A5
  118050E8  68C10802                  MVKH    .S1    11820000h, A4  ; XREF OUT: 0x11822F38:flt_11822F38
  118050EC  148A1403                  LDBU    .D1    *A5[A4], A6
  118050F0  2851B003                  MVK     .S1    60A2h, A7
  118050F4  E8C08803                  MVKH    .S1    11810000h, A7  ; XREF OUT: 0x118160A2:unk_118160A2
  118050F8  6E2C                      NOP            2
  118050FA  E403                      STB     .D1    A6, *A7
  118050FC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11805100  78A01003                  ADD     .L1    A5, A4, A6
  11805104  14221804                  LDBU    .D1    *A6(1), A8
  11805108  00600000                  NOP            4
  1180510C  34201C04                  STB     .D1    A8, *-A7(1)
  11805110  14421804                  LDBU    .D1    *A6(2), A8
  11805114  00600000                  NOP            4
  11805118  34401C04                  STB     .D1    A8, *-A7(2)
  1180511C  24621803                  LDB     .D1    *A6(3), A6
  11805120  D082                      ADD     .L1    A4, A5, A5
  11805122  DC62                      LDB     .D1    *A5(3), A5
  11805124  335A                      MVK     .S2    58, B4
  11805126  6E0C                      NOP
  11805128  299F                      CMPGT   .L2X   B4, A6, B0
  1180512A  3312                      MVK     .S2    48, B4
  1180512C  FA989400                  CMPGT   .L2X   B4, A5, B1
loc_11805130:
  ; XREF IN: 0x1180504C(Code_Near_Jump)
  11805130  5AA30040            [B1]  MVK     .L2    0, B0
  11805134  20A15220            [B0]  BNOP    .S1    loc_118051C4, 5  ; XREF OUT: 0x118051C4:loc_118051C4
  11805138  407C8C01                  ADDAW   .D1    A3, A3, A3
  1180513C  0000E1E0          .fphead n, l, W, HU, nobr, nosat, 0000111b
  11805140  78808C01                  ADD     .L1    A4, A3, A3
  11805144  24628C01                  LDB     .D1    *A3(3), A3
  11805148  A823800F                  MVK     .S1    47h, A31
  1180514C  5302                      MVK     .S2    64, B4
  1180514E  6E2C                      NOP            2
  11805150  F96A7C00                  CMPLT   .L1    A3, A31, A0
  11805154  899D              ||      CMPLT   .L2X   B4, A3, B0
  11805156  66C8                [!B0] MVK     .L1    0, A0
  11805158  2AAD                [A0]  BNOP    .S1    loc_118051A8, 5  ; XREF OUT: 0x118051A8:loc_118051A8
  1180515A  7202                      MVK     .S1    96, A4
  1180515C  00A000ED          .fphead n, l, W, BU, br, nosat, 1101000b
  11805160  AA330002          ||      MVK     .S2    67h, B4
  11805164  F8681002                  CMPGT   .L1    A3, A4, A4
  11805168  FA980C02                  CMPGT   .L2X   B4, A3, B4
  1180516C  7A9F1000                  AND     .L2X   B4, A4, B0
  11805170  58201C22            [B0]  ADD     .L1    1, A7, A4
  11805174  14021022            [B0]  LDBU    .D1    *A4, A4
  11805178  58208F21            [B0]  SUB     .L1    A3, 7, A3
  1180517C  00400000                  NOP            3
  11805180  590F9221            [B0]  AND     .L1    -16, A4, A3
  11805184  A0E70D22          ||[B0]  AND     .S1    15, A3, A4
  11805188  F98F8C21            [B0]  OR      .L1    A4, A3, A3
  1180518C  A0211C22          ||[B0]  ADD     .S1    1, A7, A4
  11805190  34029021            [B0]  STB     .D1    A3, *A4
  11805194  58209C31            [!B0] ADD     .L1    1, A7, A3
  11805198  14020C32            [!B0] LDBU    .D1    *A3, A4
  1180519C  20611A00                  BNOP    .S1    loc_118051E8, 3  ; XREF OUT: 0x118051E8:loc_118051E8
  118051A0  580F1232            [!B0] AND     .L1    -16, A4, A4
  118051A4  34020C32            [!B0] STB     .D1    A4, *A3
loc_118051A8:
  ; XREF IN: 0x11805158(Code_Near_Jump)
  118051A8  C027                      ADD     .L1    1, A7, A4
  118051AA  5C02                      LDBU    .D1    *A4, A5
  118051AC  B02D                      ADD     .L1    -7, A3, A3
  118051AE  6E4C                      NOP            3
  118051B0  590F9601                  AND     .L1    -16, A5, A3
  118051B4  A0E78D02          ||      AND     .S1    15, A3, A5
  118051B8  F8AF8C01                  OR      .L1    A5, A3, A3
  118051BC  000080E1          .fphead n, l, W, BU, nobr, nosat, 0001100b
  118051C0  3402                      STB     .D1    A3, *A4
  118051C2  0AA5                      BNOP    .S1    loc_118051E8, 5  ; XREF OUT: 0x118051E8:loc_118051E8
loc_118051C4:
  ; XREF IN: 0x11805134(Code_Near_Jump)
  118051C4  417C8C01                  ADDAW   .D1    A3, A3, A3
  118051C8  D027              ||      ADD     .L1    1, A7, A5
  118051CA  C081                      ADD     .L1    A4, A3, A4
  118051CC  14029401          ||      LDBU    .D1    *A5, A3
  118051D0  4C62                      LDB     .D1    *A4(3), A4
  118051D2  6E4C                      NOP            3
  118051D4  580F8E01                  AND     .L1    -16, A3, A3
  118051D8  58EF1102                  AND     .L1    15, A4, A4
  118051DC  2080A1E2          .fphead n, l, W, HU, br, nosat, 0010101b
  118051E0  F88F8C01                  OR      .L1    A4, A3, A3
  118051E4  34029401                  STB     .D1    A3, *A5
loc_118051E8:
  ; XREF IN: 0x1180519C(Code_Near_Jump), 0x118051C2(Code_Near_Jump)
  118051E8  58409C01                  ADD     .L1    2, A7, A3
  118051EC  64020C02                  LDW     .D1    *A3, A4
  118051F0  6E6C                      NOP            4
  118051F2  4026                      ADD     .L1    1, A4, A4
  118051F4  74020C02                  STW     .D1    A4, *A3
  118051F8  62A38C00                  BNOP    .S2    B3, 5
  118051FC  000000E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
