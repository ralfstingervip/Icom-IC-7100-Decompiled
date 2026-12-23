; ============================================================================
; Function: sub_11800428
; Address:  0x11800428 - 0x11800454 (size=44 bytes, chunks=1)
; Callees (1):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
; ============================================================================

sub_11800428:
  11800428  F731                      STW     .D2    B3, *B15--(8)
  1180042A  4602                      MV      .L1    A4, A0
  1180042C  900400C0            [A0]  B       .S1    loc_11800444  ; XREF OUT: 0x11800444:loc_11800444
  11800430  10942AD0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  11800434  2686                      MVK     .L1    4, A4
  11800436  6E4C                      NOP            3
  11800438  62018801                  ADDKPC  .S2    loc_11800440, B3, 0  ; XREF OUT: 0x11800440:loc_11800440
  1180043C  0100E0E4          .fphead n, l, W, BU, nobr, nosat, 0100111b
loc_11800440:
  ; XREF IN: 0x11800438(Code_Near_Jump)
  11800440  4602                      MV      .L1    A4, A0
  11800442  BAA1                [!A0] BNOP    .S1    loc_1180044C, 5  ; XREF OUT: 0x1180044C:loc_1180044C
loc_11800444:
  ; XREF IN: 0x1180042C(Code_Near_Jump)
  11800444  58A38001                  MVK     .L1    0, A3
  11800448  74028001                  STW     .D1    A3, *A0
loc_1180044C:
  ; XREF IN: 0x11800442(Code_Near_Jump)
  1180044C  F771                      LDW     .D2    *++B15(8), B3
  1180044E  4680              ||      MV      .L1    A0, A4
  11800450  6E6C                      NOP            4
  11800452  EFA1                      BNOP    .S2    B3, 5
