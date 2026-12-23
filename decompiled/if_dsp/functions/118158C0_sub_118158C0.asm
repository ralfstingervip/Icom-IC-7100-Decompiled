; ============================================================================
; Function: sub_118158C0
; Address:  0x118158C0 - 0x11815960 (size=160 bytes, chunks=1)
; Callers (12):
;   <- 0x118003C8 (sub_118003C0) [Code_Near_Call]
;   <- 0x11800430 (sub_11800428) [Code_Near_Call]
;   <- 0x11800A90 (sub_11800A88) [Code_Near_Call]
;   <- 0x11801004 (sub_11800FF8) [Code_Near_Call]
;   <- 0x1180B4B8 (sub_1180B4B0) [Code_Near_Call]
;   <- 0x1180B4D4 (sub_1180B4B0) [Code_Near_Call]
;   <- 0x1180D84C (sub_1180D844) [Code_Near_Call]
;   <- 0x11811900 (sub_118118F4) [Code_Near_Call]
;   <- 0x11811A18 (sub_11811A0C) [Code_Near_Call]
;   <- 0x11811B14 (sub_11811B0C) [Code_Near_Call]
;   <- 0x11811B48 (sub_11811B40) [Code_Near_Call]
;   <- 0x11815F80 (sub_11815F80) [Code_Near_Jump]
; Callees (1):
;   -> 0x11814C20 (sub_11814C20) [Code_Near_Call]
; ============================================================================

sub_118158C0:
  ; XREF IN: 0x118003C8(Code_Near_Call), 0x11800430(Code_Near_Call), 0x11800A90(Code_Near_Call), 0x11801004(Code_Near_Call), 0x1180B4B8(Code_Near_Call), 0x1180B4D4(Code_Near_Call), 0x1180D84C(Code_Near_Call), 0x11811900(Code_Near_Call), ... (+4)
  118158C0  F736                      STW     .D2    B13, *B15--(8)
  118158C2  7795                      STDW    .D2    B11:B10, *B15--(8)
  118158C4  4602              ||      MV      .L1    A4, A0
  118158C6  7785                      STDW    .D2    A11:A10, *B15--(8)
  118158C8  4646              ||      MV      .L1    A4, A10
  118158CA  EE69              ||[!A0] MVK     .S1    1, A3
  118158CC  D80F0CD5            [!A0] MV      .L1    A3, A10
  118158D0  C7A5                      MV      .L2    B3, B13
  118158D2  0685              ||      MV      .L1    A10, A4
  118158D4  126CFE1F          ||      CALLP   .S2    sub_11814C20, B3  ; XREF OUT: 0x11814C20:sub_11814C20
  118158D8  2B80AF05                  MVK     .S2    5F00h, B11
  118158DC  1A03E0E2          .fphead n, l, W, BU, nobr, nosat, 0010111b
  118158E0  6F6C0100          ||      LDW     .D2    *B14(5B0h), B0  ; XREF OUT: 0x1182DAB8:dword_1182DAB8
  118158E4  4602              ||      MV      .L1    A4, A0
  118158E6  2A6B                [A0]  BNOP    .S1    loc_11815938, 3  ; XREF OUT: 0x11815938:loc_11815938
  118158E8  EAC08805          ||      MVKH    .S2    11810000h, B11  ; XREF OUT: 0x11815F00:sub_11815F00
  118158EC  DA0F2C35            [!B0] MV      .L2    B11, B10
  118158F0  DA0F0025            [B0]  MV      .L2    B0, B10
  118158F4  62032800                  B       .S2    B10
loc_118158F8:
  ; XREF IN: 0x11815928(Code_Near_Jump)
  118158F8  62818801                  ADDKPC  .S2    loc_11815900, B3, 4  ; XREF OUT: 0x11815900:loc_11815900
  118158FC  088040E0          .fphead n, l, W, BU, br, nosat, 0000010b
loc_11815900:
  ; XREF IN: 0x118158F8(Code_Near_Jump)
  11815900  7A4A2D00                  CMPEQ   .L2    B10, B11, B0
  11815904  10080020            [B0]  B       .S1    loc_11815940  ; XREF OUT: 0x11815940:loc_11815940
  11815908  1064FE3F            [!B0] B       .S1    sub_11814C20  ; XREF OUT: 0x11814C20:sub_11814C20
  1181590C  58A38025            [B0]  MVK     .L1    0, A11
  11815910  D80F2832            [!B0] MV      .L1    A10, A4
  11815914  00200000                  NOP            2
  11815918  63018801                  ADDKPC  .S2    loc_11815920, B3, 0  ; XREF OUT: 0x11815920:loc_11815920
  1181591C  00000000          ||      NOP
loc_11815920:
  ; XREF IN: 0x11815918(Code_Near_Jump)
  11815920  6F6C0100                  LDW     .D2    *B14(5B0h), B0  ; XREF OUT: 0x1182DAB8:dword_1182DAB8
  11815924  D80F1000          ||      MV      .L1    A4, A0
  11815928  2061F6DF            [!A0] BNOP    .S1    loc_118158F8, 3  ; XREF OUT: 0x118158F8:loc_118158F8
  1181592C  DB0F0025            [B0]  MV      .L2    B0, B10
  11815930  A2062C35          ||[!B0] MV      .S2    B11, B10
  11815934  620328D0            [!A0] B       .S2    B10
loc_11815938:
  ; XREF IN: 0x118158E6(Code_Near_Jump)
  11815938  D90F8005                  MV      .L1    A0, A11
  1181593C  00000000          ||      NOP
loc_11815940:
  ; XREF IN: 0x11815904(Code_Near_Jump)
  11815940  DB0FB401                  MV      .L2    B13, B3
  11815944  D90F2C02          ||      MV      .L1    A11, A4
  11815948  E4333C05          ||      LDDW    .D2    *++B15(8), A11:A10
  1181594C  63030C00                  B       .S2    B3
  11815950  E6333C05          ||      LDDW    .D2    *++B15(8), B11:B10
  11815954  E652BC06                  LDW     .D2    *++B15(8), B13
  11815958  00600000                  NOP            4
  1181595C  00000000                  NOP
