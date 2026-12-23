; ============================================================================
; Function: sub_11811B0C
; Address:  0x11811B0C - 0x11811B40 (size=52 bytes, chunks=1)
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_11811B0C:
  11811B0C  7735                      STW     .D2    B10, *B15--(8)
  11811B0E  35BC                      STW     .D2    A7, *-B15(4)
  11811B10  4602                      MV      .L1    A4, A0
  11811B12  AA05                [A0]  BNOP    .S1    loc_11811B2C, 0  ; XREF OUT: 0x11811B2C:loc_11811B2C
  11811B14  10B807D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11811B18  2686                      MVK     .L1    4, A4
  11811B1A  4746                      MV      .L2    B4, B10
  11811B1C  008040EB          .fphead n, l, W, BU, br, nosat, 1011010b
  11811B20  00200000                  NOP            2
  11811B24  62018201                  ADDKPC  .S2    loc_11811B28, B3, 0  ; XREF OUT: 0x11811B28:loc_11811B28
loc_11811B28:
  ; XREF IN: 0x11811B24(Code_Near_Jump)
  11811B28  4602                      MV      .L1    A4, A0
  11811B2A  3AA2                [!A0] BNOP    .S1    loc_11811B30, 5  ; XREF OUT: 0x11811B30:loc_11811B30
loc_11811B2C:
  ; XREF IN: 0x11811B12(Code_Near_Jump)
  11811B2C  76020005                  STW     .D1    B10, *A0
loc_11811B30:
  ; XREF IN: 0x11811B2A(Code_Near_Jump)
  11811B30  3DBC                      LDW     .D2    *-B15(4), A7
  11811B32  4680              ||      MV      .L1    A0, A4
  11811B34  7775                      LDW     .D2    *++B15(8), B10
  11811B36  6E4C                      NOP            3
  11811B38  62A38C00                  BNOP    .S2    B3, 5
  11811B3C  008180E6          .fphead n, l, W, BU, br, nosat, 0110100b
