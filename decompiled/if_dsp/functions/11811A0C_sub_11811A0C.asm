; ============================================================================
; Function: sub_11811A0C
; Address:  0x11811A0C - 0x11811AC4 (size=184 bytes, chunks=1)
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_11811A0C:
  11811A0C  7735                      STW     .D2    B10, *B15--(8)
  11811A0E  F731                      STW     .D2    B3, *B15--(8)
  11811A10  7725                      STW     .D2    A10, *B15--(8)
  11811A12  4602                      MV      .L1    A4, A0
  11811A14  100600C0            [A0]  B       .S1    loc_11811A30  ; XREF OUT: 0x11811A30:loc_11811A30
  11811A18  10D807D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11811A1C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11811A20  129A                      MVK     .S1    28, A4
  11811A22  4647                      MV      .L1    A6, A10
  11811A24  4746                      MV      .L2    B4, B10
  11811A26  6E0C                      NOP
  11811A28  62018301                  ADDKPC  .S2    loc_11811A2C, B3, 0  ; XREF OUT: 0x11811A2C:loc_11811A2C
loc_11811A2C:
  ; XREF IN: 0x11811A28(Code_Near_Jump)
  11811A2C  4602                      MV      .L1    A4, A0
  11811A2E  7AD2                [!A0] BNOP    .S1    loc_11811AB2, 5  ; XREF OUT: 0x11811AB2:loc_11811AB2
loc_11811A30:
  ; XREF IN: 0x11811A14(Code_Near_Jump)
  11811A30  76020005                  STW     .D1    B10, *A0
  11811A34  74220005                  STW     .D1    A10, *A0(4)
  11811A38  5AA30002                  MVK     .L2    0, B4
  11811A3C  008060E1          .fphead n, l, W, BU, br, nosat, 0001011b
  11811A40  76820002                  STW     .D1    B4, *A0(10h)
  11811A44  76A20002                  STW     .D1    B4, *A0(14h)
  11811A48  76620002                  STW     .D1    B4, *A0(0Ch)
  11811A4C  76420002                  STW     .D1    B4, *A0(8)
  11811A50  5AA30402                  MVK     .L2    1, B4
  11811A54  36020302                  STB     .D1    B4, *A0(18h)
  11811A58  5AA30002                  MVK     .L2    0, B4
  11811A5C  36220302                  STB     .D1    B4, *A0(19h)
  11811A60  66628002                  LDW     .D1    *A0(0Ch), B5
  11811A64  64428001                  LDW     .D1    *A0(8), A3
  11811A68  6E6C                      NOP            4
  11811A6A  89BD                      CMPLT   .L2X   B5, A3, B0
  11811A6C  36220332            [!B0] STB     .D1    B4, *A0(19h)
  11811A70  58A38421            [B0]  MVK     .L1    1, A3
  11811A74  34228321            [B0]  STB     .D1    A3, *A0(19h)
  11811A78  64228002                  LDW     .D1    *A0(4), A5
  11811A7C  000080E0          .fphead n, l, W, BU, nobr, nosat, 0000100b
  11811A80  64620002                  LDW     .D1    *A0(0Ch), A4
  11811A84  64428001                  LDW     .D1    *A0(8), A3
  11811A88  58A3840F                  MVK     .L1    1, A31
  11811A8C  6E2C                      NOP            2
  11811A8E  D082                      ADD     .L1    A4, A5, A5
  11811A90  F8A88C00                  CMPGT   .L1    A5, A3, A1
  11811A94  3402838F            [A1]  STB     .D1    A31, *A0(18h)
  11811A98  F98A8C90            [!A1] CMPLT   .L1    A4, A3, A1
  11811A9C  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11811AA0  28008080          ||[A1]  MVK     .S1    0, A1
  11811AA4  D81F9081            [A1]  MV      .L1X   B4, A3
  11811AA8  34028381            [A1]  STB     .D1    A3, *A0(18h)
  11811AAC  CAA2                      BNOP    .S1    loc_11811AB6, 5  ; XREF OUT: 0x11811AB6:loc_11811AB6
  11811AAE  7765              ||      LDW     .D2    *++B15(8), A10
  11811AB0  4680              ||      MV      .L1    A0, A4
loc_11811AB2:
  ; XREF IN: 0x11811A2E(Code_Near_Jump)
  11811AB2  7765                      LDW     .D2    *++B15(8), A10
  11811AB4  4680              ||      MV      .L1    A0, A4
loc_11811AB6:
  ; XREF IN: 0x11811AAC(Code_Near_Jump)
  11811AB6  F771                      LDW     .D2    *++B15(8), B3
  11811AB8  7775                      LDW     .D2    *++B15(8), B10
  11811ABA  6E4C                      NOP            3
  11811ABC  C08200EF          .fphead n, l, W, BU, br, nosat, 1111000b
  11811AC0  62A38C00                  BNOP    .S2    B3, 5
