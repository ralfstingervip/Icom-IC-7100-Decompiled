; ============================================================================
; Function: sub_1180D844
; Address:  0x1180D844 - 0x1180D86C (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0x1180E878 (sub_1180DAC0) [Code_Near_Call]
; Callees (2):
;   -> 0x118158C0 (sub_118158C0) [Code_Near_Call]
;   -> 0x118003C0 (sub_118003C0) [Code_Near_Call]
; ============================================================================

sub_1180D844:
  ; XREF IN: 0x1180E878(Code_Near_Call)
  1180D844  F731                      STW     .D2    B3, *B15--(8)
  1180D846  4602                      MV      .L1    A4, A0
  1180D848  100400C0            [A0]  B       .S1    loc_1180D860  ; XREF OUT: 0x1180D860:loc_1180D860
  1180D84C  101010D0            [!A0] B       .S1    sub_118158C0  ; XREF OUT: 0x118158C0:sub_118158C0
  1180D850  320A                      MVK     .S1    40, A4
  1180D852  6E4C                      NOP            3
  1180D854  62018601                  ADDKPC  .S2    loc_1180D858, B3, 0  ; XREF OUT: 0x1180D858:loc_1180D858
loc_1180D858:
  ; XREF IN: 0x1180D854(Code_Near_Jump)
  1180D858  4602                      MV      .L1    A4, A0
  1180D85A  FAA4                [!A0] BNOP    .S1    loc_1180D866, 5  ; XREF OUT: 0x1180D866:loc_1180D866
  1180D85C  008040EA          .fphead n, l, W, BU, br, nosat, 1010010b
loc_1180D860:
  ; XREF IN: 0x1180D848(Code_Near_Jump)
  1180D860  136CE51F                  CALLP   .S2    sub_118003C0, B3  ; XREF OUT: 0x118003C0:sub_118003C0
  1180D864  4680              ||      MV      .L1    A0, A4
loc_1180D866:
  ; XREF IN: 0x1180D85A(Code_Near_Jump)
  1180D866  F771                      LDW     .D2    *++B15(8), B3
  1180D868  6E6C                      NOP            4
  1180D86A  EFA1                      BNOP    .S2    B3, 5
