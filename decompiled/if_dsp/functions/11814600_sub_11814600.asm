; ============================================================================
; Function: sub_11814600
; Address:  0x11814600 - 0x11814880 (size=640 bytes, chunks=1)
; Callers (1):
;   <- 0x11815F28 (sub_11815F20) [Code_Near_Jump]
; Callees (3):
;   -> 0x11815B40 (sub_11815B40) [Code_Near_Jump]
;   -> 0x11815AA0 (sub_11815AA0) [Code_Near_Call]
;   -> 0x11815B40 (sub_11815B40) [Code_Near_Call]
; ============================================================================

sub_11814600:
  ; XREF IN: 0x11815F28(Code_Near_Jump)
  11814600  F725                      STW     .D2    A11, *B15--(8)
  11814602  4602              ||      MV      .L1    A4, A0
  11814604  2B4A6602          ||      MVK     .S2    0FFFFCC94h, B4
  11814608  4E66              ||      MV      .S1    A4, A11
  1181460A  C6B5                      MV      .L1X   B3, A13
  1181460C  914A00D0          ||[!A0] B       .S1    loc_11814854  ; XREF OUT: 0x11814854:loc_11814854
  11814610  7786              ||      STDW    .D2    A13:A12, *B15--(8)
  11814612  7725                      STW     .D2    A10, *B15--(8)
  11814614  EAC00802          ||      MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181CC94:off_1181CC94
  11814618  E60210C2            [A0]  LDW     .D2    *B4, B4
  1181461C  2302A0E2          .fphead n, l, W, BU, nobr, nosat, 0010101b
  11814620  28A83706                  MVK     .S1    6F50h, A12
  11814624  68C10806                  MVKH    .S1    11820000h, A12  ; XREF OUT: 0x11826F50:__sysmem
  11814628  D80F3005                  MV      .L1    A12, A10
  1181462C  6E0C                      NOP
  1181462E  6F02                      BNOP    .S2    B4, 0
  11814630  63818801                  ADDKPC  .S2    loc_11814640, B3, 4  ; XREF OUT: 0x11814640:loc_11814640
  11814634  6E0C              ||      NOP
  11814636  6E0C              ||      NOP
  11814638  6E0C              ||      NOP
  1181463A  6E0C              ||      NOP
  1181463C  001C00ED          .fphead n, l, W, BU, nobr, nosat, 1101000b
loc_11814640:
  ; XREF IN: 0x11814630(Code_Near_Jump)
  11814640  5900AF01                  SUB     .L1    A11, 8, A3
  11814644  0EA5              ||      MV      .S1    A10, A5
  11814646  2705              ||      MVK     .L2    0, B2
  11814648  C009AD05          ||      SUB     .D1    A11, 8, A11
  1181464C  F84B0D00                  CMPLTU  .L1    A10, A3, A0
  11814650  21A130D0            [!A0] BNOP    .S1    loc_118146A0, 5  ; XREF OUT: 0x118146A0:loc_118146A0
  11814654  640294C1          ||[A0]  LDW     .D1    *A5, A3
  11814658  86C5                      MV      .L1    A11, A6
  1181465A  0EE5              ||      MV      .S1    A10, A7
  1181465C  0C3040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11814660  F1C98F04          ||      AND     .D1    -2, A3, A9
  11814664  00400010          ||      DINT
loc_11814668:
  ; XREF IN: 0x11814678(Code_Near_Jump)
  11814668  F1401704                  MVD     .M1    A5, A8
  1181466C  78E02402          ||      ADD     .L1    A7, A9, A4
  11814670  4006                      ADD     .L1    8, A4, A4
  11814672  488F                      CMPLTU  .L1    A4, A6, A0
  11814674  A0069002          ||      MV      .S1    A4, A5
  11814678  236104C0            [A0]  BNOP    .S2    loc_11814668, 3  ; XREF OUT: 0x11814668:loc_11814668
  1181467C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11814680  640294C1          ||[A0]  LDW     .D1    *A5, A3
  11814684  D80F9403                  MV      .L1    A5, A7
  11814688  A0C78F04                  AND     .S1    -2, A3, A9
  1181468C  4646                      MV      .L1    A4, A10
  1181468E  0754              ||      MV      .L2X   A8, B2
  11814690  01600010          ||      RINT
  11814694  4E67              ||      MV      .S1    A6, A11
  11814696  6E0C              ||      NOP
  11814698  00000000          ||      NOP
  1181469C  C00C00E5          .fphead n, l, W, BU, nobr, nosat, 0101000b
loc_118146A0:
  ; XREF IN: 0x11814650(Code_Near_Jump)
  118146A0  2B4E6602                  MVK     .S2    0FFFFCC9Ch, B4
  118146A4  784A2D00          ||      CMPEQ   .L1    A10, A11, A0
  118146A8  EBC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x1181CC9C:dword_1181CC9C
  118146AC  113300D0          ||[!A0] B       .S1    loc_11814838  ; XREF OUT: 0x11814838:loc_11814838
  118146B0  6402A8C1          ||[A0]  LDW     .D1    *A10, A3
  118146B4  E60210C2            [A0]  LDW     .D2    *B4, B4
  118146B8  00600000                  NOP            4
  118146BC  592F0C00                  AND     .L1    1, A3, A0
  118146C0  E0911102          ||      ADD     .S1X   A12, B4, A4
  118146C4  3AEF                [!A0] BNOP    .S1    loc_11814838, 5  ; XREF OUT: 0x11814838:loc_11814838
  118146C6  300E              ||      ADD     .L1    -8, A4, A3
  118146C8  F0C90F02          ||      AND     .D1    -2, A3, A4
  118146CC  74022802                  STW     .D1    A4, *A10
  118146D0  64022802                  LDW     .D1    *A10, A4
  118146D4  5AA30002                  MVK     .L2    0, B4
  118146D8  5AA30462            [B2]  MVK     .L2    1, B4
  118146DC  0C8040E0          .fphead n, l, W, BU, br, nosat, 0000010b
  118146E0  DA0F1000                  MV      .L2    B4, B0
  118146E4  E6028822            [B0]  LDW     .D2    *B2, B5
  118146E8  78401102                  ADD     .L1    A10, A4, A4
  118146EC  2006                      ADD     .L1    8, A4, A2
  118146EE  E84D                      CMPGTU  .L1    A2, A3, A0
  118146F0  9201              ||      MVK     .S1    0, A3
  118146F2  6609                [A0]  MVK     .L1    0, A2
  118146F4  58A384A1            [A2]  MVK     .L1    1, A3
  118146F8  D80F0C00                  MV      .L1    A3, A0
  118146FC  800000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11814700  640208C2            [A0]  LDW     .D1    *A2, A4
  11814704  2A4C6603                  MVK     .S2    0FFFFCC98h, B6
  11814708  5AA38030            [!B0] MVK     .L2    0, B1
  1181470C  5A2F9420            [B0]  AND     .L2    1, B5, B1
  11814710  58A380D0            [!A0] MVK     .L1    0, A1
  11814714  582F90C0            [A0]  AND     .L1    1, A4, A1
  11814718  58A38081            [A1]  MVK     .L1    0, A3
  1181471C  5AA30042            [B1]  MVK     .L2    0, B4
  11814720  7A9F0C00                  AND     .L2X   B4, A3, B0
  11814724  101A0020            [B0]  B       .S1    loc_118147F0  ; XREF OUT: 0x118147F0:loc_118147F0
  11814728  10840220            [B0]  B       .S1    sub_11815B40  ; XREF OUT: 0x11815B40:sub_11815B40
  1181472C  5AA30041            [B1]  MVK     .L2    0, B2
  11814730  EAC00803                  MVKH    .S2    11810000h, B6  ; XREF OUT: 0x1181CC98:off_1181CC98
  11814734  D81F0802                  MV      .L1X   B2, A4
  11814738  58A30081            [A1]  MVK     .L1    0, A2
  1181473C  11140060            [B2]  B       .S1    loc_118147C0  ; XREF OUT: 0x118147C0:loc_118147C0
  11814740  58A30061          ||[B2]  MVK     .L1    0, A2
  11814744  100800A0            [A2]  B       .S1    loc_11814780  ; XREF OUT: 0x11814780:loc_11814780
  11814748  10800260            [B2]  B       .S1    sub_11815B40  ; XREF OUT: 0x11815B40:sub_11815B40
  1181474C  D80F2872            [!B2] MV      .L1    A10, A4
  11814750  DA0F9872            [!B2] MV      .L2    B6, B5
  11814754  00000000                  NOP
  11814758  108002A0            [A2]  B       .S1    sub_11815B40  ; XREF OUT: 0x11815B40:sub_11815B40
  1181475C  106C0200                  B       .S1    sub_11815AA0  ; XREF OUT: 0x11815AA0:sub_11815AA0
  11814760  62818101                  ADDKPC  .S2    loc_11814764, B3, 4  ; XREF OUT: 0x11814764:loc_11814764
loc_11814764:
  ; XREF IN: 0x11814760(Code_Near_Jump)
  11814764  CD10                      LDW     .D2    *B5, B4
  11814766  6E6C                      NOP            4
  11814768  62031000                  B       .S2    B4
  1181476C  62818401                  ADDKPC  .S2    loc_11814770, B3, 4  ; XREF OUT: 0x11814770:loc_11814770
loc_11814770:
  ; XREF IN: 0x1181476C(Code_Near_Jump)
  11814770  7765                      LDW     .D2    *++B15(8), A10
  11814772  8776              ||      MV      .L2X   A13, B3
  11814774  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11814776  EF01              ||      BNOP    .S2    B3, 0
  11814778  F765                      LDW     .D2    *++B15(8), A11
  1181477A  6E6C                      NOP            4
  1181477C  000540EE          .fphead n, l, W, BU, nobr, nosat, 1110010b
loc_11814780:
  ; XREF IN: 0x11814744(Code_Near_Jump)
  11814780  62618201                  ADDKPC  .S2    loc_11814788, B3, 3  ; XREF OUT: 0x11814788:loc_11814788
  11814784  D80F0802                  MV      .L1    A2, A4
loc_11814788:
  ; XREF IN: 0x11814780(Code_Near_Jump)
  11814788  6402A801                  LDW     .D1    *A10, A3
  1181478C  64020802                  LDW     .D1    *A2, A4
  11814790  6E6C                      NOP            4
  11814792  B081                      ADD     .L1    A4, A3, A3
  11814794  B005                      ADD     .L1    8, A3, A3
  11814796  0685                      MV      .L1    A10, A4
  11814798  7502A801          ||      STW     .D1    A3, *A10
  1181479C  000800E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  118147A0  12600210          ||      CALLP   .S2    sub_11815AA0, B3  ; XREF OUT: 0x11815AA0:sub_11815AA0
  118147A4  4D11                      LDW     .D2    *B6, B4
  118147A6  6E6C                      NOP            4
  118147A8  62031000                  B       .S2    B4
  118147AC  62818401                  ADDKPC  .S2    loc_118147B0, B3, 4  ; XREF OUT: 0x118147B0:loc_118147B0
loc_118147B0:
  ; XREF IN: 0x118147AC(Code_Near_Jump)
  118147B0  7765                      LDW     .D2    *++B15(8), A10
  118147B2  8776              ||      MV      .L2X   A13, B3
  118147B4  77C6                      LDDW    .D2    *++B15(8), A13:A12
  118147B6  EF01              ||      BNOP    .S2    B3, 0
  118147B8  F765                      LDW     .D2    *++B15(8), A11
  118147BA  6E6C                      NOP            4
  118147BC  000540EE          .fphead n, l, W, BU, nobr, nosat, 1110010b
loc_118147C0:
  ; XREF IN: 0x1181473C(Code_Near_Jump)
  118147C0  62218101                  ADDKPC  .S2    loc_118147C4, B3, 1  ; XREF OUT: 0x118147C4:loc_118147C4
loc_118147C4:
  ; XREF IN: 0x118147C0(Code_Near_Jump)
  118147C4  E7020802                  LDW     .D2    *B2, B4
  118147C8  6402A801          ||      LDW     .D1    *A10, A3
  118147CC  3072                      ADD     .L1X   A3, B4, A3
  118147CE  B005                      ADD     .L1    8, A3, A3
  118147D0  135C0210                  CALLP   .S2    sub_11815AA0, B3  ; XREF OUT: 0x11815AA0:sub_11815AA0
  118147D4  F4028801          ||      STW     .D2    A3, *B2
  118147D8  4D11                      LDW     .D2    *B6, B4
  118147DA  6F02                      BNOP    .S2    B4, 0
  118147DC  000010E9          .fphead p, l, W, BU, nobr, nosat, 1001000b
  118147E0  62818101                  ADDKPC  .S2    loc_118147E4, B3, 4  ; XREF OUT: 0x118147E4:loc_118147E4
loc_118147E4:
  ; XREF IN: 0x118147E0(Code_Near_Jump)
  118147E4  7765                      LDW     .D2    *++B15(8), A10
  118147E6  8776              ||      MV      .L2X   A13, B3
  118147E8  77C6                      LDDW    .D2    *++B15(8), A13:A12
  118147EA  EF01              ||      BNOP    .S2    B3, 0
  118147EC  F765                      LDW     .D2    *++B15(8), A11
  118147EE  6E6C                      NOP            4
loc_118147F0:
  ; XREF IN: 0x11814724(Code_Near_Jump)
  118147F0  62018501                  ADDKPC  .S2    loc_118147F4, B3, 0  ; XREF OUT: 0x118147F4:loc_118147F4
loc_118147F4:
  ; XREF IN: 0x118147F0(Code_Near_Jump)
  118147F4  136C0210                  CALLP   .S2    sub_11815B40, B3  ; XREF OUT: 0x11815B40:sub_11815B40
  118147F8  D80F0802          ||      MV      .L1    A2, A4
  118147FC  1400C0E1          .fphead n, l, W, BU, nobr, nosat, 0001110b
  11814800  E7020802                  LDW     .D2    *B2, B4
  11814804  6402A801          ||      LDW     .D1    *A10, A3
  11814808  64020802                  LDW     .D1    *A2, A4
  1181480C  6E4C                      NOP            3
  1181480E  3072                      ADD     .L1X   A3, B4, A3
  11814810  B081                      ADD     .L1    A4, A3, A3
  11814812  AE15                      ADDK    .S1    16, A3
  11814814  13540210                  CALLP   .S2    sub_11815AA0, B3  ; XREF OUT: 0x11815AA0:sub_11815AA0
  11814818  F5028801          ||      STW     .D2    A3, *B2
  1181481C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11814820  4691              ||      MV      .L1X   B2, A4
  11814822  4D11                      LDW     .D2    *B6, B4
  11814824  6E6C                      NOP            4
  11814826  6F02                      BNOP    .S2    B4, 0
  11814828  62818301                  ADDKPC  .S2    loc_1181482C, B3, 4  ; XREF OUT: 0x1181482C:loc_1181482C
loc_1181482C:
  ; XREF IN: 0x11814828(Code_Near_Jump)
  1181482C  7765                      LDW     .D2    *++B15(8), A10
  1181482E  8776              ||      MV      .L2X   A13, B3
  11814830  77C6                      LDDW    .D2    *++B15(8), A13:A12
  11814832  EF01              ||      BNOP    .S2    B3, 0
  11814834  F765                      LDW     .D2    *++B15(8), A11
  11814836  6E6C                      NOP            4
loc_11814838:
  ; XREF IN: 0x118146AC(Code_Near_Jump), 0x118146C4(Code_Near_Jump)
  11814838  284CE601                  MVK     .S1    0FFFFCC98h, A3
  1181483C  400160E7          .fphead n, l, W, BU, nobr, nosat, 0111011b
  11814840  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181CC98:off_1181CC98
  11814844  64028C01                  LDW     .D1    *A3, A3
  11814848  00600000                  NOP            4
  1181484C  62130C00                  B       .S2X   A3
  11814850  62818501                  ADDKPC  .S2    loc_11814854, B3, 4  ; XREF OUT: 0x11814854:loc_11814854
loc_11814854:
  ; XREF IN: 0x1181460C(Code_Near_Jump), 0x11814850(Code_Near_Jump)
  11814854  7765                      LDW     .D2    *++B15(8), A10
  11814856  8776              ||      MV      .L2X   A13, B3
  11814858  77C6                      LDDW    .D2    *++B15(8), A13:A12
  1181485A  EF01              ||      BNOP    .S2    B3, 0
  1181485C  001400EC          .fphead n, l, W, BU, nobr, nosat, 1100000b
  11814860  E452BC05                  LDW     .D2    *++B15(8), A11
  11814864  00600000                  NOP            4
  11814868  00000000                  NOP
  1181486C  00000000                  NOP
  11814870  00000000                  NOP
  11814874  00000000                  NOP
  11814878  00000000                  NOP
  1181487C  00000000                  NOP
