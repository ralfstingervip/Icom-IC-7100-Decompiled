; ============================================================================
; Function: sub_11813448
; Address:  0x11813448 - 0x118134B0 (size=104 bytes, chunks=1)
; Callers (1):
;   <- 0x11813070 (sub_11812F24) [Code_Near_Call]
; Callees (1):
;   -> 0x118135A4 (sub_118135A4) [Code_Near_Call]
; ============================================================================

sub_11813448:
  ; XREF IN: 0x11813070(Code_Near_Call)
  11813448  F614BE01                  STW     .D2    B3, *B15--(40h)
  1181344C  F6C23C04                  STW     .D2    B8, *B15(18h)
  11813450  F4A23C04                  STW     .D2    A8, *B15(14h)
  11813454  E59C                      STW     .D2    A10, *-B15(10h)
  11813456  65EC                      STW     .D2    A10, *-B15(0Ch)
  11813458  4672                      MV      .L1X   B4, A3
  1181345A  45AC              ||      STW     .D2    A8, *-B15(4)
  1181345C  001040EC          .fphead n, l, W, BU, nobr, nosat, 1100010b
  11813460  35CC                      STW     .D2    A7, *-B15(8)
  11813462  0784                      MV      .L2    B8, B4
  11813464  00000000                  NOP
  11813468  A09C9101                  SHL     .S1X   B4, 0Ch, A3
  1181346C  A291                      SET     .S1    A3, 20, 20, A3
  1181346E  B5EC                      STW     .D2    A7, *-B15(1Ch)
  11813470  4792                      MV      .L2X   A4, B4
  11813472  459D                      STW     .D2    A8, *-B15(20h)
  11813474  4663                      MV      .L1    A6, A3
  11813476  A211                      SET     .S1    A3, 16, 16, A3
  11813478  35AD                      STW     .D2    A7, *-B15(24h)
  1181347A  4DDC                      LDW     .D2    *-B15(8), A8
  1181347C  000030EF          .fphead p, l, W, BU, nobr, nosat, 1111001b
  11813480  45DD                      STW     .D2    A8, *-B15(28h)
  11813482  A605                      MVK     .L1    0, A3
  11813484  35ED                      STW     .D2    A7, *-B15(2Ch)
  11813486  4783                      MV      .L2    B6, B4
  11813488  03A6                      SHL     .S2    B4, 5, B4
  1181348A  2312                      SET     .S2    B4, 16, 16, B4
  1181348C  C59D                      STW     .D2    A8, *-B15(30h)
  1181348E  C791                      MV      .L2X   A3, B4
  11813490  C5BD                      STW     .D2    A8, *-B15(34h)
  11813492  2726                      MVK     .L2    1, B4
  11813494  C5DD                      STW     .D2    A8, *-B15(38h)
  11813496  37E6                      ADDAW   .D2    B15, 7, B4
  11813498  5B12                      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  1181349A  CDAC              ||      LDW     .D2    *-B15(14h), A8
  1181349C  0090E0EF          .fphead n, l, W, BU, br, nosat, 1111111b
  118134A0  37E6                      ADDAW   .D2    B15, 7, B4
  118134A2  CD8C                      LDW     .D2    *-B15(10h), A8
  118134A4  92200010          ||      CALLP   .S2    sub_118135A4, B3  ; XREF OUT: 0x118135A4:sub_118135A4
  118134A8  E612BE01                  LDW     .D2    *++B15(40h), B3
  118134AC  6E6C                      NOP            4
  118134AE  EFA1                      BNOP    .S2    B3, 5
