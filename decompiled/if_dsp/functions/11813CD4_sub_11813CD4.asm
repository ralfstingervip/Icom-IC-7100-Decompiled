; ============================================================================
; Function: sub_11813CD4
; Address:  0x11813CD4 - 0x11813D00 (size=44 bytes, chunks=1)
; Callers (10):
;   <- 0x11813E64 (sub_11813DA8) [Code_Near_Call]
;   <- 0x11813E6E (sub_11813DA8) [Code_Near_Call]
;   <- 0x11813F8C (sub_11813EA4) [Code_Near_Call]
;   <- 0x11813F96 (sub_11813EA4) [Code_Near_Call]
;   <- 0x11814084 (sub_11813FCC) [Code_Near_Call]
;   <- 0x1181408E (sub_11813FCC) [Code_Near_Call]
;   <- 0x11814170 (sub_118140C4) [Code_Near_Call]
;   <- 0x1181417A (sub_118140C4) [Code_Near_Call]
;   <- 0x118141D4 (sub_118141B0) [Code_Near_Call]
;   <- 0x118141E2 (sub_118141B0) [Code_Near_Call]
; Callees (1):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
; ============================================================================

sub_11813CD4:
  ; XREF IN: 0x11813E64(Code_Near_Call), 0x11813E6E(Code_Near_Call), 0x11813F8C(Code_Near_Call), 0x11813F96(Code_Near_Call), 0x11814084(Code_Near_Call), 0x1181408E(Code_Near_Call), 0x11814170(Code_Near_Call), 0x1181417A(Code_Near_Call), ... (+2)
  11813CD4  F654BC01                  STW     .D2    B3, *B15--(8)
  11813CD8  287C6502                  MVK     .S1    0FFFFCAF8h, A4
  11813CDC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11813CE0  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181CAF8:unk_1181CAF8
  11813CE4  A6A5              ||      MVK     .L1    5, A3
  11813CE6  3402                      STB     .D1    A3, *A4
  11813CE8  4026                      ADD     .L1    1, A4, A4
  11813CEA  9201              ||      MVK     .S1    0, A3
  11813CEC  3402                      STB     .D1    A3, *A4
  11813CEE  9BEC                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  11813CF0  40EE              ||      ADD     .L1    -1, A4, A4
  11813CF2  2746              ||      MVK     .L2    2, B4
  11813CF4  4136                      ADD     .L2X   1, A4, B4
  11813CF6  4D02                      LDBU    .D2    *B4, A4
  11813CF8  F771                      LDW     .D2    *++B15(8), B3
  11813CFA  EFA1                      BNOP    .S2    B3, 5
  11813CFC  9081D0EF          .fphead p, l, W, BU, br, nosat, 1111110b
