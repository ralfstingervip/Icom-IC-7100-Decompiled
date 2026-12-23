; ============================================================================
; Function: sub_118143B8
; Address:  0x118143B8 - 0x118143EC (size=52 bytes, chunks=1)
; ============================================================================

sub_118143B8:
  118143B8  5A00BF07                  SUB     .L2    B15, 8, B15
  118143BC  000020E2          .fphead n, l, W, BU, nobr, nosat, 0010001b
  118143C0  45AC                      STW     .D2    A8, *-B15(4)
  118143C2  2706                      MVK     .L2    0, B4
  118143C4  45DC                      STW     .D2    A8, *-B15(8)
  118143C6  5DDC                      LDW     .D2    *-B15(8), A9
  118143C8  FABA1000                  CMPLT   .L2X   B5, A4, B0
  118143CC  20A11230            [!B0] BNOP    .S1    loc_118143E4, 5  ; XREF OUT: 0x118143E4:loc_118143E4
loc_118143D0:
  ; XREF IN: 0x118143E0(Code_Near_Jump)
  118143D0  4DDC                      LDW     .D2    *-B15(8), A8
  118143D2  4126                      ADD     .L2    1, B4, B4
  118143D4  45DC                      STW     .D2    A8, *-B15(8)
  118143D6  5DDC                      LDW     .D2    *-B15(8), A9
  118143D8  FABA1000                  CMPLT   .L2X   B5, A4, B0
  118143DC  000070E6          .fphead p, l, W, BU, nobr, nosat, 0110011b
  118143E0  20A1FC2F            [B0]  BNOP    .S1    loc_118143D0, 5  ; XREF OUT: 0x118143D0:loc_118143D0
loc_118143E4:
  ; XREF IN: 0x118143CC(Code_Near_Jump)
  118143E4  5A00BD07                  ADD     .L2    8, B15, B15
  118143E8  62A38C00                  BNOP    .S2    B3, 5
