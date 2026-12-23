; ============================================================================
; Function: sub_11815B40
; Address:  0x11815B40 - 0x11815BE0 (size=160 bytes, chunks=1)
; Callers (5):
;   <- 0x11814728 (sub_11814600) [Code_Near_Jump]
;   <- 0x11814748 (sub_11814600) [Code_Near_Jump]
;   <- 0x11814758 (sub_11814600) [Code_Near_Jump]
;   <- 0x118147F4 (sub_11814600) [Code_Near_Call]
;   <- 0x11814D00 (sub_11814C20) [Code_Near_Jump]
; ============================================================================

sub_11815B40:
  ; XREF IN: 0x11814728(Code_Near_Jump), 0x11814748(Code_Near_Jump), 0x11814758(Code_Near_Jump), 0x118147F4(Code_Near_Call), 0x11814D00(Code_Near_Jump)
  11815B40  28506603                  MVK     .S1    0FFFFCCA0h, A6
  11815B44  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x1181CCA0:off_1181CCA0
  11815B48  1C01                      LDW     .D1    *A6, A1
  11815B4A  2706                      MVK     .L2    0, B4
  11815B4C  A706                      MVK     .L2    0, B5
  11815B4E  6E2C                      NOP            2
  11815B50  6826                      CMPEQ   .L1    A1, A4, A0
  11815B52  CEA0              ||      MV      .S1    A1, A5
  11815B54  5AA38482          ||[A1]  MVK     .L2    1, B5
  11815B58  676A                [!A0] MVK     .L2    1, B4
  11815B5A  8986                      AND     .L2    B4, B5, B0
  11815B5C  002380EB          .fphead n, l, W, BU, nobr, nosat, 1011100b
  11815B60  1302              ||      MVK     .S2    0, B4
  11815B62  4720                      MV      .L2    B0, B1
  11815B64  65229420          ||[B0]  LDW     .D1    *A5(4), A1
  11815B68  21812630          ||[!B0] BNOP    .S1    loc_11815BAC, 4  ; XREF OUT: 0x11815BAC:loc_11815BAC
  11815B6C  AA000020          ||[B0]  MVK     .S2    1, B0
  11815B70  DA0F9042            [B1]  MV      .L2    B4, B5
  11815B74  DB0F8082            [A1]  MV      .L2    B0, B5
  11815B78  01400010          ||      DINT
  11815B7C  020020E0          .fphead n, l, W, BU, nobr, nosat, 0000001b
  11815B80  782A1000          ||      CMPEQ   .L1    A1, A4, A0
loc_11815B84:
  ; XREF IN: 0x11815B90(Code_Near_Jump)
  11815B84  F1409701                  MVD     .M1    A5, A3
  11815B88  676A              ||[!A0] MVK     .L2    1, B4
  11815B8A  8986                      AND     .L2    B4, B5, B0
  11815B8C  D80F8402          ||      MV      .L1    A1, A5
  11815B90  21610220            [B0]  BNOP    .S1    loc_11815B84, 3  ; XREF OUT: 0x11815B84:loc_11815B84
  11815B94  64229420          ||[B0]  LDW     .D1    *A5(4), A1
  11815B98  A706                      MVK     .L2    0, B5
  11815B9A  2706                      MVK     .L2    0, B4
  11815B9C  202080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  11815BA0  AB008082          ||[A1]  MVK     .S2    1, B5
  11815BA4  6826              ||      CMPEQ   .L1    A1, A4, A0
  11815BA6  C791                      MV      .L2X   A3, B4
  11815BA8  00600010          ||      RINT
loc_11815BAC:
  ; XREF IN: 0x11815B68(Code_Near_Jump)
  11815BAC  DA0F1000                  MV      .L2    B4, B0
  11815BB0  5AA30490            [!A1] MVK     .L2    1, B0
  11815BB4  64229031            [!B0] LDW     .D1    *A4(4), A3
  11815BB8  A706                      MVK     .L2    0, B5
  11815BBA  4722                      MV      .L2    B4, B1
  11815BBC  080040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11815BC0  DA0F9490            [!A1] MV      .L2    B5, B1
  11815BC4  D80F9802                  MV      .L1    A6, A5
  11815BC8  74029831            [!B0] STW     .D1    A3, *A6
  11815BCC  63838C00                  BNOP    .S2    B3, 4
  11815BD0  64229041          ||[B1]  LDW     .D1    *A4(4), A3
  11815BD4  F5229041            [B1]  STW     .D2    A3, *B4(4)
  11815BD8  76029492          ||[!A1] STW     .D1    B5, *A5
  11815BDC  00000000                  NOP
