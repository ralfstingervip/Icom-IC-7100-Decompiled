; ============================================================================
; Function: sub_11800650
; Address:  0x11800650 - 0x118006C0 (size=112 bytes, chunks=1)
; ============================================================================

sub_11800650:
  11800650  47B3                      MV      .L2X   A6, B5
  11800652  4672              ||      MV      .L1X   B4, A3
  11800654  7C430002                  STW     .D2    A4, *B14(10Ch)  ; XREF OUT: 0x1182D614:dword_1182D614
  11800658  41EF                      ADD     .L2    -1, B6, B4
  1180065A  C584                      STW     .D2    A4, *B5[B4]
  1180065C  000110EB          .fphead p, l, W, BU, nobr, nosat, 1011000b
  11800660  4612                      MV      .L1X   B4, A0
  11800662  A606                      MVK     .L1    0, A5
  11800664  5BE013C2            [A0]  SUB     .L2    B4, 1, B4
  11800668  BAA8              ||[!A0] BNOP    .S1    loc_118006A4, 5  ; XREF OUT: 0x118006A4:loc_118006A4
  1180066A  E70D                      SPLOOPD        4
  1180066C  C692              ||      MV      .L1X   B5, A4
  1180066E  6FDA              ||      MVC     .S2    B4, ILC
  11800670  24971003                  LDNDW   .D1    *A4++(4), A7:A6
  11800674  00200000                  NOP            2
  11800678  64360C04                  LDW     .D1    *A3++(4), A8
  1180067C  6080A0E1          .fphead n, l, W, BU, br, nosat, 0001101b
  11800680  6E0C                      NOP
  11800682  C793                      MV      .L2X   A7, B4
  11800684  C51C                      STW     .D2    B4, *B5++(4)
  11800686  6E0C                      NOP
  11800688  00CEA003                  MPYSP   .M1    A6, A8, A7
  1180068C  6E2C                      NOP            2
  1180068E  6E0C                      NOP
  11800690  01408300                  SPKERNEL        0,2
  11800694  18E29402          ||      ADDSP   .L1    A7, A5, A5
  11800698  6E0C                      NOP
  1180069A  47B2                      MV      .L2X   A4, B5
  1180069C  000060E9          .fphead n, l, W, BU, nobr, nosat, 1001011b
  118006A0  00800000                  NOP            5
loc_118006A4:
  ; XREF IN: 0x11800668(Code_Near_Jump)
  118006A4  65028C01                  LDW     .D1    *A3, A3
  118006A8  CD10              ||      LDW     .D2    *B5, B4
  118006AA  6E6C                      NOP            4
  118006AC  007E9001                  MPYSP   .M1X   A3, B4, A3
  118006B0  00400000                  NOP            3
  118006B4  18621402                  ADDSP   .L1    A3, A5, A4
  118006B8  62A38C00                  BNOP    .S2    B3, 5
  118006BC  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
