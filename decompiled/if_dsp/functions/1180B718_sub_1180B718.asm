; ============================================================================
; Function: sub_1180B718
; Address:  0x1180B718 - 0x1180B804 (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0x1180BBA8 (sub_1180B804) [Code_Near_Call]
; Callees (2):
;   -> 0x11815EC0 (sub_11815EC0) [Code_Near_Call]
;   -> 0x11815100 (sub_11815100) [Code_Near_Call]
; ============================================================================

sub_1180B718:
  ; XREF IN: 0x1180BBA8(Code_Near_Call)
  1180B718  F614BE01                  STW     .D2    B3, *B15--(40h)
  1180B71C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  1180B720  D80F9003                  MV      .L1    A4, A7
  1180B724  2AD01202                  MVK     .S2    25A0h, B4
  1180B728  6AC10802                  MVKH    .S2    11820000h, B4  ; XREF OUT: 0x118225A0:flt_118225A0
  1180B72C  13F41410                  CALLP   .S2    sub_11815EC0, B3  ; XREF OUT: 0x11815EC0:sub_11815EC0
  1180B730  59103D02          ||      ADD     .L1X   8, B15, A4
  1180B734  281A0003          ||      MVK     .S1    34h, A6
  1180B738  6C248001                  LDW     .D2    *B14(90h), A3  ; XREF OUT: 0x1182D598:dword_1182D598
  1180B73C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180B740  58EA0F00                  CMPEQ   .L1    -1, A3, A0
  1180B744  BAA4                [!A0] BNOP    .S1    loc_1180B764, 5  ; XREF OUT: 0x1180B764:loc_1180B764
  1180B746  A606                      MVK     .L1    0, A5
  1180B748  1202              ||      MVK     .S1    0, A4
  1180B74A  276E                      MVK     .L2    11, B4
  1180B74C  2864B001          ||      MVK     .S1    60C8h, A3
  1180B750  6FDA                      MVC     .S2    B4, ILC
  1180B752  670C                      SPLOOPD        1
  1180B754  E8C08801          ||      MVKH    .S1    11810000h, A3  ; XREF OUT: 0x118160C8:unk_118160C8
  1180B758  44370C02                  STDW    .D1    A5:A4, *A3++(8)
  1180B75C  2882C0E2          .fphead n, l, W, BU, br, nosat, 0010110b
  1180B760  671C                      SPKERNEL        1,0
  1180B762  A605                      MVK     .L1    0, A3
loc_1180B764:
  ; XREF IN: 0x1180B744(Code_Near_Jump)
  1180B764  2864B002                  MVK     .S1    60C8h, A5
  1180B768  E8C08802                  MVKH    .S1    11810000h, A5  ; XREF OUT: 0x118160C8:unk_118160C8
  1180B76C  CC64                      LDW     .D1    *A5[A3], A4
  1180B76E  F464                      STW     .D1    A7, *A5[A3]
  1180B770  B025                      ADD     .L1    1, A3, A3
  1180B772  92DA              ||      MVK     .S1    30, A5
  1180B774  F86A1400                  CMPLT   .L1    A3, A5, A0
  1180B778  7C2480C1            [A0]  STW     .D2    A3, *B14(90h)  ; XREF OUT: 0x1182D598:dword_1182D598
  1180B77C  000120E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  1180B780  58A380D1            [!A0] MVK     .L1    0, A3
  1180B784  7C2480D1            [!A0] STW     .D2    A3, *B14(90h)  ; XREF OUT: 0x1182D598:dword_1182D598
  1180B788  2A856B02                  MVK     .S2    0FFFFD70Ah, B4
  1180B78C  EA511F02                  MVKH    .S2    3EA30000h, B4
  1180B790  BA921002                  SUBSP   .L2X   A4, B4, B4
  1180B794  AA72F902                  MVK     .S2    0FFFFF2E5h, B5
  1180B798  6A92E002                  MVKH    .S2    0C1240000h, B5
  1180B79C  00000000                  NOP
  1180B7A0  02AE9002                  MPYSP   .M2    B5, B4, B5
  1180B7A4  6E2C                      NOP            2
  1180B7A6  2706                      MVK     .L2    0, B4
  1180B7A8  A2AE1000                  CMPLTSP .S2    B5, B4, B0
  1180B7AC  DA0F9022            [B0]  MV      .L2    B4, B5
  1180B7B0  7A011403                  SPTRUNC .L2    B5, B6
  1180B7B4  00600000                  NOP            4
  1180B7B8  D8981900                  CMPGT   .L1X   12, B6, A0
  1180B7BC  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180B7C0  5AA32CD3            [!A0] MVK     .L2    11, B6
  1180B7C4  42DC3C02                  ADDAW   .D2    B15, B6, B4
  1180B7C8  A6239004                  LDNDW   .D2    *B4(8), B9:B8
  1180B7CC  5A091802                  INTSP   .L2    B6, B4
  1180B7D0  00400000                  NOP            3
  1180B7D4  3BA21002                  SUBSP   .L2    B5, B4, B4
  1180B7D8  3A2EA102          ||      SUBSP   .S2    B9, B8, B5
  1180B7DC  00400000                  NOP            3
  1180B7E0  028E1402                  MPYSP   .M2    B4, B5, B4
  1180B7E4  00400000                  NOP            3
  1180B7E8  1A822002                  ADDSP   .L2    B4, B8, B4
  1180B7EC  58A30002                  MVK     .L1    0, A4
  1180B7F0  13241310                  CALLP   .S2    sub_11815100, B3  ; XREF OUT: 0x11815100:sub_11815100
  1180B7F4  68902002          ||      MVKH    .S1    41200000h, A4
  1180B7F8  7C030002                  STW     .D2    A4, *B14(0Ch)  ; XREF OUT: 0x1182D514:dword_1182D514
  1180B7FC  E612BE01                  LDW     .D2    *++B15(40h), B3
  1180B800  6E6C                      NOP            4
  1180B802  EFA1                      BNOP    .S2    B3, 5
