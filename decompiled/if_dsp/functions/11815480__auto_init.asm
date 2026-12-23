; ============================================================================
; Function: _auto_init
; Address:  0x11815480 - 0x11815560 (size=224 bytes, chunks=1)
; Callers (2):
;   <- 0x11815442 (sub_11815380) [Code_Near_Jump]
;   <- 0x11815D28 (_c_int00) [Code_Near_Call]
; Callees (2):
;   -> 0x11815A00 (memcpy) [Code_Near_Call]
;   -> 0x11815A00 (memcpy) [Code_Near_Jump]
; ============================================================================

_auto_init:
  ; XREF IN: 0x11815D28(Code_Near_Call), 0x11815D24(Data_Offset)
  11815480  59EA1300                  CMPEQ   .L1    -1, A4, A0
  11815484  7735              ||      STW     .D2    B10, *B15--(8)
  11815486  7786                      STDW    .D2    A13:A12, *B15--(8)
  11815488  111100C0          ||[A0]  B       .S1    loc_11815508  ; XREF OUT: 0x11815508:loc_11815508
  1181548C  4620              ||      MV      .L1    A0, A1
  1181548E  D6B5              ||      MV      .D1X   B3, A13
  11815490  7785                      STDW    .D2    A11:A10, *B15--(8)
  11815492  4646              ||      MV      .L1    A4, A10
  11815494  643628D0            [!A0] LDW     .D1    *A10++(4), A0
  11815498  28ACED81            [A1]  MVK     .S1    0FFFFDB58h, A3
  1181549C  480140E3          .fphead n, l, W, BU, nobr, nosat, 0011010b
  118154A0  68C18881            [A1]  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x1182DB58:__pinit_table
  118154A4  58EA0F80            [A1]  CMPEQ   .L1    -1, A3, A0
  118154A8  58A36006                  MVK     .L1    -8, A12
  118154AC  BAAB                [!A0] BNOP    .S1    loc_118154FC, 5  ; XREF OUT: 0x118154FC:loc_118154FC
  118154AE  4660              ||      MV      .L1    A0, A3
  118154B0  10AC0000                  B       .S1    memcpy  ; XREF OUT: 0x11815A00:memcpy
  118154B4  64022802                  LDW     .D1    *A10, A4
  118154B8  5A902802                  ADD     .L2X   4, A10, B4
  118154BC  408000E1          .fphead n, l, W, BU, br, nosat, 0001000b
  118154C0  C665                      MV      .L1    A3, A11
  118154C2  C6C1                      MV      .L1    A3, A6
loc_118154C4:
  ; XREF IN: 0x11815442(Code_Near_Jump), 0x118154E0(Code_Near_Jump)
  118154C4  62018201                  ADDKPC  .S2    loc_118154C8, B3, 0  ; XREF OUT: 0x118154C8:loc_118154C8
loc_118154C8:
  ; XREF IN: 0x118154C4(Code_Near_Jump)
  118154C8  7840AD01                  ADD     .L1    A10, A11, A3
  118154CC  58608D01                  ADD     .L1    0Bh, A3, A3
  118154D0  788F8D01                  AND     .L1    A12, A3, A3
  118154D4  58800C05                  ADD     .L1    4, A3, A10
  118154D8  64202800                  LDW     .D1    *-A10(4), A0
  118154DC  000030E0          .fphead p, l, W, BU, nobr, nosat, 0000001b
  118154E0  91FCFFCF            [A0]  B       .S1    loc_118154C4  ; XREF OUT: 0x118154C4:loc_118154C4
  118154E4  640228C2          ||[A0]  LDW     .D1    *A10, A4
  118154E8  10A400C0            [A0]  B       .S1    memcpy  ; XREF OUT: 0x11815A00:memcpy
  118154EC  5A9028C2            [A0]  ADD     .L2X   4, A10, B4
  118154F0  D80F8001                  MV      .L1    A0, A3
  118154F4  D80F8CC5            [A0]  MV      .L1    A3, A11
  118154F8  D80F0CC3            [A0]  MV      .L1    A3, A6
loc_118154FC:
  ; XREF IN: 0x118154AC(Code_Near_Jump)
  118154FC  28ACED01                  MVK     .S1    0FFFFDB58h, A3
  11815500  68C18801                  MVKH    .S1    11820000h, A3  ; XREF OUT: 0x1182DB58:__pinit_table
  11815504  58EA0F00                  CMPEQ   .L1    -1, A3, A0
loc_11815508:
  ; XREF IN: 0x11815488(Code_Near_Jump)
  11815508  AA48                [A0]  BNOP    .S1    loc_11815544, 2  ; XREF OUT: 0x11815544:loc_11815544
  1181550A  4620              ||      MV      .L1    A0, A1
  1181550C  64020CD0          ||[!A0] LDW     .D1    *A3, A0
  11815510  DA1F0C95            [!A1] MV      .L2X   A3, B10
  11815514  58A30480            [A1]  MVK     .L1    1, A0
  11815518  DB1F0090            [!A1] MV      .L2X   A0, B0
  1181551C  308080E0          .fphead n, l, W, BU, br, nosat, 0000100b
  11815520  BA04              ||[!A0] BNOP    .S1    loc_11815544, 0  ; XREF OUT: 0x11815544:loc_11815544
  11815522  6E8C                      NOP            5
  11815524  6F00                      BNOP    .S2    B0, 0
  11815526  6E6C                      NOP            4
loc_11815528:
  ; XREF IN: 0x11815534(Code_Near_Jump)
  11815528  62018301                  ADDKPC  .S2    loc_1181552C, B3, 0  ; XREF OUT: 0x1181552C:loc_1181552C
loc_1181552C:
  ; XREF IN: 0x11815528(Code_Near_Jump)
  1181552C  E6322800                  LDW     .D2    *++B10(4), B0
  11815530  00600000                  NOP            4
  11815534  10010020            [B0]  B       .S1    loc_11815528  ; XREF OUT: 0x11815528:loc_11815528
  11815538  62030020            [B0]  B       .S2    B0
  1181553C  008060E0          .fphead n, l, W, BU, br, nosat, 0000011b
  11815540  00600000                  NOP            4
loc_11815544:
  ; XREF IN: 0x11815508(Code_Near_Jump), 0x11815520(Code_Near_Jump)
  11815544  E5333C05                  LDDW    .D2    *++B15(8), A11:A10
  11815548  DA1FB401          ||      MV      .L2X   A13, B3
  1181554C  63030C00                  B       .S2    B3
  11815550  E4333C06          ||      LDDW    .D2    *++B15(8), A13:A12
  11815554  E6523C05                  LDW     .D2    *++B15(8), B10
  11815558  00600000                  NOP            4
  1181555C  00000000                  NOP
