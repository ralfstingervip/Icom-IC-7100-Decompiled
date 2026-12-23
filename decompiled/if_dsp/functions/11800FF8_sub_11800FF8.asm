; ============================================================================
; Function: sub_11800FF8
; Address:  0x11800FF8 - 0x11801098 (size=160 bytes, chunks=1)
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_11800FF8:
  11800FF8  7735                      STW     .D2    B10, *B15--(8)
  11800FFA  35BC                      STW     .D2    A7, *-B15(4)
  11800FFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  11801000  4602                      MV      .L1    A4, A0
  11801002  2A03                [A0]  BNOP    .S1    loc_11801018, 0  ; XREF OUT: 0x11801018:loc_11801018
  11801004  101829D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11801008  121A                      MVK     .S1    24, A4
  1180100A  4746                      MV      .L2    B4, B10
  1180100C  00200000                  NOP            2
  11801010  62018501                  ADDKPC  .S2    loc_11801014, B3, 0  ; XREF OUT: 0x11801014:loc_11801014
loc_11801014:
  ; XREF IN: 0x11801010(Code_Near_Jump)
  11801014  4602                      MV      .L1    A4, A0
  11801016  BAD1                [!A0] BNOP    .S1    loc_1180108C, 5  ; XREF OUT: 0x1180108C:loc_1180108C
loc_11801018:
  ; XREF IN: 0x11801002(Code_Near_Jump)
  11801018  76020005                  STW     .D1    B10, *A0
  1180101C  0080A0E4          .fphead n, l, W, BU, br, nosat, 0100101b
  11801020  58A38002                  MVK     .L1    0, A5
  11801024  74228002                  STW     .D1    A5, *A0(4)
  11801028  74428002                  STW     .D1    A5, *A0(8)
  1180102C  58A38001                  MVK     .L1    0, A3
  11801030  68C0DF01                  MVKH    .S1    0BF800000h, A3
  11801034  74628001                  STW     .D1    A3, *A0(0Ch)
  11801038  74428002                  STW     .D1    A5, *A0(8)
  1180103C  A3002802                  SPDP    .S2    B10, B5:B4
  11801040  59A30003          ||      MVK     .L1    0, A6
  11801044  A87BE303          ||      MVK     .S1    0FFFFC6F7h, A7
  11801048  68589F03                  MVKH    .S1    3EB00000h, A7
  1180104C  238B1402                  ABSDP   .S2    B5:B4, B5:B4
  11801050  68005003          ||      MVKH    .S1    0A0000000h, A6
  11801054  00000000                  NOP
  11801058  A29A1800                  CMPLTDP .S2X   B5:B4, A7:A6, B0
  1180105C  00000000                  NOP
  11801060  76020035            [!B0] STW     .D1    B10, *A0
  11801064  A866E632            [!B0] MVK     .S1    0FFFFCCCDh, A5
  11801068  68E6DE32            [!B0] MVKH    .S1    0BDCC0000h, A5
  1180106C  74A28032            [!B0] STW     .D1    A5, *A0(14h)
  11801070  74828031            [!B0] STW     .D1    A3, *A0(10h)
  11801074  21A10D30            [!B0] BNOP    .S1    loc_11801094, 5  ; XREF OUT: 0x11801094:loc_11801094
  11801078  E722BC31          ||[!B0] LDW     .D2    *B15(4), B3
  1180107C  D80F0032          ||[!B0] MV      .L1    A0, A4
  11801080  A866E601                  MVK     .S1    0FFFFCCCDh, A3
  11801084  68E69E01                  MVKH    .S1    3DCC0000h, A3
  11801088  74A28001                  STW     .D1    A3, *A0(14h)
loc_1180108C:
  ; XREF IN: 0x11801016(Code_Near_Jump)
  1180108C  3DBC                      LDW     .D2    *-B15(4), A7
  1180108E  4680                      MV      .L1    A0, A4
  11801090  00200000                  NOP            2
loc_11801094:
  ; XREF IN: 0x11801074(Code_Near_Jump)
  11801094  7775                      LDW     .D2    *++B15(8), B10
  11801096  EFA1                      BNOP    .S2    B3, 5
