; ============================================================================
; Function: sub_11800638
; Address:  0x11800638 - 0x11800650 (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11800638:
  11800638  F731                      STW     .D2    B3, *B15--(8)
  1180063A  4702                      MV      .L2    B4, B0
  1180063C  0000A0EE          .fphead n, l, W, BU, nobr, nosat, 1110101b
  11800640  20A10630            [!B0] BNOP    .S1    loc_1180064C, 5  ; XREF OUT: 0x1180064C:loc_1180064C
  11800644  10D3FF0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11800648  62818301                  ADDKPC  .S2    loc_1180064C, B3, 4  ; XREF OUT: 0x1180064C:loc_1180064C
loc_1180064C:
  ; XREF IN: 0x11800640(Code_Near_Jump), 0x11800648(Code_Near_Jump)
  1180064C  F771                      LDW     .D2    *++B15(8), B3
  1180064E  EFA1                      BNOP    .S2    B3, 5
