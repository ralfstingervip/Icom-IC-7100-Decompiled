; ============================================================================
; Function: sub_118141B0
; Address:  0x118141B0 - 0x118141F0 (size=64 bytes, chunks=1)
; Callees (2):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
;   -> 0x11813CD4 (sub_11813CD4) [Code_Near_Call]
; ============================================================================

sub_118141B0:
  118141B0  F654BC01                  STW     .D2    B3, *B15--(8)
  118141B4  2AF86402                  MVK     .S2    0FFFFC9F0h, B4
  118141B8  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  118141BC  000020E1          .fphead n, l, W, BU, nobr, nosat, 0001001b
  118141C0  A6C5              ||      MVK     .L1    6, A3
  118141C2  3502                      STB     .D2    A3, *B4
  118141C4  9B9E                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  118141C6  4692              ||      MV      .L1X   B4, A4
  118141C8  2706              ||      MVK     .L2    0, B4
  118141CA  D2E5                      MVK     .S1    199, A3
  118141CC  4792              ||      MV      .L2X   A4, B4
  118141CE  3502                      STB     .D2    A3, *B4
  118141D0  9B9E                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  118141D2  2706              ||      MVK     .L2    0, B4
  118141D4  9262FF1F                  CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  118141D8  582F1000                  AND     .L1    1, A4, A0
  118141DC  2C81E0E3          .fphead n, l, W, BU, br, nosat, 0011111b
  118141E0  7AA1                [!A0] BNOP    .S1    loc_118141EA, 5  ; XREF OUT: 0x118141EA:loc_118141EA
loc_118141E2:
  ; XREF IN: 0x118141E8(Code_Near_Jump)
  118141E2  5BAF                      CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  118141E4  582F1000                  AND     .L1    1, A4, A0
  118141E8  6AA0                [A0]  BNOP    .S1    loc_118141E2, 5  ; XREF OUT: 0x118141E2:loc_118141E2
loc_118141EA:
  ; XREF IN: 0x118141E0(Code_Near_Jump)
  118141EA  F771                      LDW     .D2    *++B15(8), B3
  118141EC  6E6C                      NOP            4
  118141EE  EFA1                      BNOP    .S2    B3, 5
