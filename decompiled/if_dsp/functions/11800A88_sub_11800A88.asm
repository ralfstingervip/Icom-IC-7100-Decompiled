; ============================================================================
; Function: sub_11800A88
; Address:  0x11800A88 - 0x11800AAC (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0x1180A80C (sub_11809720) [Code_Near_Call]
;   <- 0x1180E864 (sub_1180DAC0) [Code_Near_Call]
; Callees (2):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
; ============================================================================

sub_11800A88:
  ; XREF IN: 0x1180A80C(Code_Near_Call), 0x1180E864(Code_Near_Call)
  11800A88  F731                      STW     .D2    B3, *B15--(8)
  11800A8A  4602                      MV      .L1    A4, A0
  11800A8C  900400C0            [A0]  B       .S1    loc_11800AA4  ; XREF OUT: 0x11800AA4:loc_11800AA4
  11800A90  10C829D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11800A94  320A                      MVK     .S1    40, A4
  11800A96  6E4C                      NOP            3
  11800A98  62018801                  ADDKPC  .S2    loc_11800AA0, B3, 0  ; XREF OUT: 0x11800AA0:loc_11800AA0
  11800A9C  0000C0E4          .fphead n, l, W, BU, nobr, nosat, 0100110b
loc_11800AA0:
  ; XREF IN: 0x11800A98(Code_Near_Jump)
  11800AA0  4602                      MV      .L1    A4, A0
  11800AA2  3AA1                [!A0] BNOP    .S1    loc_11800AA8, 5  ; XREF OUT: 0x11800AA8:loc_11800AA8
loc_11800AA4:
  ; XREF IN: 0x11800A8C(Code_Near_Jump)
  11800AA4  1B92                      CALLP   .S2    sub_118003C0, B3  ; XREF OUT: 0x118003C0:sub_118003C0
  11800AA6  4680              ||      MV      .L1    A0, A4
loc_11800AA8:
  ; XREF IN: 0x11800AA2(Code_Near_Jump)
  11800AA8  F771                      LDW     .D2    *++B15(8), B3
  11800AAA  EFA1                      BNOP    .S2    B3, 5
