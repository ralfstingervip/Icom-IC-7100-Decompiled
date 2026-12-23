; ============================================================================
; Function: sub_118140C4
; Address:  0x118140C4 - 0x118141B0 (size=236 bytes, chunks=1)
; Callers (3):
;   <- 0x11804FD8 (sub_11804FD0) [Code_Near_Call]
;   <- 0x11805030 (sub_11804FE4) [Code_Near_Call]
;   <- 0x11805230 (sub_11805200) [Code_Near_Call]
; Callees (3):
;   -> 0x11813BA8 (sub_11813BA8) [Code_Near_Call]
;   -> 0x11813CD4 (sub_11813CD4) [Code_Near_Call]
;   -> 0x1181427A (sub_118141F0) [Code_Near_Jump]
; ============================================================================

sub_118140C4:
  ; XREF IN: 0x11804FD8(Code_Near_Call), 0x11805030(Code_Near_Call), 0x11805230(Code_Near_Call)
  118140C4  F6D4BC01                  STW     .D2    B3, *B15--(18h)
  118140C8  45DC                      STW     .D2    A8, *-B15(8)
  118140CA  45AC                      STW     .D2    A8, *-B15(4)
  118140CC  4DBC                      LDW     .D2    *-B15(4), A8
  118140CE  C5BC                      STW     .D2    A8, *-B15(14h)
  118140D0  4DDC                      LDW     .D2    *-B15(8), A8
  118140D2  45FC                      STW     .D2    A8, *-B15(0Ch)
  118140D4  DA0A1000                  CMPLT   .L2    0, B4, B0
  118140D8  20A17430            [!B0] BNOP    .S1    loc_118141A8, 5  ; XREF OUT: 0x118141A8:loc_118141A8
  118140DC  0000B0E3          .fphead p, l, W, BU, nobr, nosat, 0011101b
loc_118140E0:
  ; XREF IN: 0x118141A4(Code_Near_Jump)
  118140E0  C59C                      STW     .D2    A8, *-B15(10h)
  118140E2  A706                      MVK     .L2    0, B5
  118140E4  A312                      SET     .S2    B5, 16, 16, B5
  118140E6  A98E                      CMPGT   .L2    B4, B5, B0
  118140E8  20A10830            [!B0] BNOP    .S1    loc_118140F0, 5  ; XREF OUT: 0x118140F0:loc_118140F0
  118140EC  C782                      MV      .L2    B5, B4
  118140EE  C59C                      STW     .D2    A8, *-B15(10h)
loc_118140F0:
  ; XREF IN: 0x118140E8(Code_Near_Jump)
  118140F0  EDBC                      LDW     .D2    *-B15(14h), A10
  118140F2  47E2                      MV      .L2    B4, B7
  118140F4  6E4C                      NOP            3
  118140F6  4783                      MV      .L2    B6, B4
  118140F8  E2E11803          ||      ADD     .S2    B7, B6, B6
  118140FC  000860E7          .fphead n, l, W, BU, nobr, nosat, 0111011b
  11814100  7BAF9002                  AND     .L2    B5, B4, B5
  11814104  CA0F1802          ||      CLR     .S2    B6, 0, 15, B4
  11814108  7AAA1000                  CMPEQ   .L2    B5, B4, B0
  1181410C  20A11620            [B0]  BNOP    .S1    loc_1181412C, 5  ; XREF OUT: 0x1181412C:loc_1181412C
  11814110  CDBC                      LDW     .D2    *-B15(14h), A8
  11814112  DD9C                      LDW     .D2    *-B15(10h), A9
  11814114  6E4C                      NOP            3
  11814116  61E2                      ADD     .L2    B7, B4, B6
  11814118  E2E11002          ||      ADD     .S2    B7, B4, B4
  1181411C  000800E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11814120  CA0F1002                  CLR     .S2    B4, 0, 15, B4
  11814124  41CA                      SUB     .L2    B6, B4, B4
  11814126  41AA                      SUB     .L2    B5, B4, B4
  11814128  F6823C02                  STW     .D2    B4, *B15(10h)
loc_1181412C:
  ; XREF IN: 0x1181410C(Code_Near_Jump)
  1181412C  28F86402                  MVK     .S1    0FFFFC9F0h, A4
  11814130  E9C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x1181C9F0:unk_1181C9F0
  11814134  A6C5              ||      MVK     .L1    6, A3
  11814136  3402                      STB     .D1    A3, *A4
  11814138  9BA8                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  1181413A  2706              ||      MVK     .L2    0, B4
  1181413C  009040EC          .fphead n, l, W, BU, br, nosat, 1100010b
  11814140  4662                      MV      .L1    A4, A3
  11814142  531E              ||      MVK     .S2    216, B4
  11814144  36020C02                  STB     .D1    B4, *A3
  11814148  CDBC                      LDW     .D2    *-B15(14h), A8
  1181414A  C025                      ADD     .L1    1, A3, A4
  1181414C  6E4C                      NOP            3
  1181414E  3A1E                      SHR     .S1X   B4, 10h, A3
  11814150  3402                      STB     .D1    A3, *A4
  11814152  CDBC                      LDW     .D2    *-B15(14h), A8
  11814154  5136                      ADD     .L2X   1, A4, B5
  11814156  6E4C                      NOP            3
  11814158  230E                      SHR     .S2    B4, 8, B4
  1181415A  C512                      STB     .D2    B4, *B5
  1181415C  0100A0EF          .fphead n, l, W, BU, nobr, nosat, 1111101b
  11814160  96823E02                  LDBU    .D2    *B15(14h), B4
  11814164  D126                      ADD     .L2    1, B5, B5
  11814166  6E4C                      NOP            3
  11814168  C512                      STB     .D2    B4, *B5
  1181416A  9BA4                      CALLP   .S2    sub_11813BA8, B3  ; XREF OUT: 0x11813BA8:sub_11813BA8
  1181416C  40EE              ||      ADD     .L1    -1, A4, A4
  1181416E  2766              ||      MVK     .L2    3, B4
  11814170  926EFF1F                  CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  11814174  582F1000                  AND     .L1    1, A4, A0
  11814178  FAA4                [!A0] BNOP    .S1    loc_11814186, 5  ; XREF OUT: 0x11814186:loc_11814186
  1181417A  5BB7                      CALLP   .S2    sub_11813CD4, B3  ; XREF OUT: 0x11813CD4:sub_11813CD4
  1181417C  6080C0E9          .fphead n, l, W, BU, br, nosat, 1001110b
  11814180  582F1000                  AND     .L1    1, A4, A0
  11814184  6ABF                [A0]  BNOP    .S1    loc_11814278+2, 5  ; XREF OUT: 0x1181427A
loc_11814186:
  ; XREF IN: 0x11814178(Code_Near_Jump)
  11814186  CD9C                      LDW     .D2    *-B15(10h), A8
  11814188  5DFC                      LDW     .D2    *-B15(0Ch), A9
  1181418A  6E6C                      NOP            4
  1181418C  41AA                      SUB     .L2    B5, B4, B4
  1181418E  45FC                      STW     .D2    A8, *-B15(0Ch)
  11814190  CDBC                      LDW     .D2    *-B15(14h), A8
  11814192  DD9C                      LDW     .D2    *-B15(10h), A9
  11814194  6E6C                      NOP            4
  11814196  41A2                      ADD     .L2    B5, B4, B4
  11814198  C5BC                      STW     .D2    A8, *-B15(14h)
  1181419A  4DFC                      LDW     .D2    *-B15(0Ch), A8
  1181419C  0080C0EF          .fphead n, l, W, BU, br, nosat, 1111110b
  118141A0  6E6C                      NOP            4
  118141A2  2712                      CMPLT   .L2    0, B4, B0
  118141A4  20A1A02F            [B0]  BNOP    .S1    loc_118140E0, 5  ; XREF OUT: 0x118140E0:loc_118140E0
loc_118141A8:
  ; XREF IN: 0x118140D8(Code_Near_Jump)
  118141A8  E6D2BC01                  LDW     .D2    *++B15(18h), B3
  118141AC  6E6C                      NOP            4
  118141AE  EFA1                      BNOP    .S2    B3, 5
