; ============================================================================
; Function: sub_1180082C
; Address:  0x1180082C - 0x11800964 (size=312 bytes, chunks=1)
; Callers (94):
;   <- 0x11800C98 (sub_11800C0C) [Code_Near_Call]
;   <- 0x118015F4 (sub_11801494) [Code_Near_Call]
;   <- 0x11801608 (sub_11801494) [Code_Near_Call]
;   <- 0x1180164C (sub_11801494) [Code_Near_Call]
;   <- 0x11801674 (sub_11801494) [Code_Near_Call]
;   <- 0x11801688 (sub_11801494) [Code_Near_Call]
;   <- 0x118016CC (sub_11801494) [Code_Near_Call]
;   <- 0x1180196C (sub_118016EC) [Code_Near_Call]
;   <- 0x118019F4 (sub_118016EC) [Code_Near_Call]
;   <- 0x11802280 (sub_11802094) [Code_Near_Call]
;   <- 0x11802290 (sub_11802094) [Code_Near_Call]
;   <- 0x118022C4 (sub_11802094) [Code_Near_Call]
;   <- 0x118022D4 (sub_11802094) [Code_Near_Call]
;   <- 0x11802358 (sub_11802094) [Code_Near_Call]
;   <- 0x11802394 (sub_11802094) [Code_Near_Call]
;   <- 0x11802540 (sub_118023CC) [Code_Near_Call]
;   <- 0x11802548 (sub_118023CC) [Code_Near_Call]
;   <- 0x118027C0 (sub_11802590) [Code_Near_Call]
;   <- 0x118027D0 (sub_11802590) [Code_Near_Call]
;   <- 0x11802818 (sub_11802590) [Code_Near_Call]
;   <- 0x11802858 (sub_11802590) [Code_Near_Call]
;   <- 0x11802B44 (sub_118029EC) [Code_Near_Call]
;   <- 0x118031F8 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803228 (sub_11802B88) [Code_Near_Call]
;   <- 0x1180330C (sub_11802B88) [Code_Near_Call]
;   <- 0x118033D4 (sub_11802B88) [Code_Near_Call]
;   <- 0x118033EC (sub_11802B88) [Code_Near_Call]
;   <- 0x11803450 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803484 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803564 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803630 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803648 (sub_11802B88) [Code_Near_Call]
;   <- 0x118036E8 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803B60 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803C08 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803C48 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803C74 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803CC0 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803CE8 (sub_11802B88) [Code_Near_Call]
;   <- 0x11803DA0 (sub_11802B88) [Code_Near_Call]
;   <- 0x118096A8 (sub_118094B4) [Code_Near_Call]
;   <- 0x11809708 (sub_118094B4) [Code_Near_Call]
;   <- 0x11809DA8 (sub_11809720) [Code_Near_Call]
;   <- 0x11809DE4 (sub_11809720) [Code_Near_Call]
;   <- 0x11809E20 (sub_11809720) [Code_Near_Call]
;   <- 0x11809E40 (sub_11809720) [Code_Near_Call]
;   <- 0x11809E68 (sub_11809720) [Code_Near_Jump]
;   <- 0x1180A0B8 (sub_11809720) [Code_Near_Call]
;   <- 0x1180A12C (sub_11809720) [Code_Near_Call]
;   <- 0x1180A158 (sub_11809720) [Code_Near_Call]
;   ... (44 more callers)
; ============================================================================

sub_1180082C:
  ; XREF IN: 0x11800C98(Code_Near_Call), 0x118015F4(Code_Near_Call), 0x11801608(Code_Near_Call), 0x1180164C(Code_Near_Call), 0x11801674(Code_Near_Call), 0x11801688(Code_Near_Call), 0x118016CC(Code_Near_Call), 0x1180196C(Code_Near_Call), ... (+86)
  1180082C  46C2                      MV      .L1    A4, A6
  1180082E  0C43                      LDB     .D1    *A6(2), A0
  11800830  6E6C                      NOP            4
  11800832  AAD9                [A0]  BNOP    .S1    loc_118008EC, 5  ; XREF OUT: 0x118008EC:loc_118008EC
  11800834  4C41                      LDW     .D1    *A6(8), A4
  11800836  3C29                      LDW     .D1    *A6(24h), A3
  11800838  5C21                      LDW     .D1    *A6(4), A5
  1180083A  6E6C                      NOP            4
  1180083C  008061EF          .fphead n, l, W, HU, br, nosat, 1111011b
  11800840  00BE9002                  MPYSP   .M1X   A5, B4, A5
  11800844  44021803                  LDH     .D1    *A6, A6
  11800848  6E6C                      NOP            4
  1180084A  2613                      CMPLT   .L1    0, A6, A0
  1180084C  FAD4                [!A0] BNOP    .S1    loc_118008E6, 5  ; XREF OUT: 0x118008E6:loc_118008E6
  1180084E  01FF                      ADD     .L2X   -1, A6, B0
  11800850  01400010          ||      DINT
  11800854  2624              ||      MVK     .L1    1, A0
  11800856  C7D1                      MV      .L2X   A3, B6
loc_11800858:
  ; XREF IN: 0x11800894(Code_Near_Jump)
  11800858  18C29403                  ADDSP   .L1    A6, A5, A7
  1180085C  808080E5          .fphead n, l, W, BU, br, nosat, 0101100b
  11800860  00000000                  NOP
  11800864  64200CD3            [!A0] LDW     .D1    *-A3(4), A6
  11800868  00000000                  NOP
  1180086C  18C21C03                  ADDSP   .L1    A6, A7, A6
  11800870  6E2C                      NOP            2
  11800872  4793                      MV      .L2X   A6, B4
  11800874  24378C03          ||      LDNDW   .D1    *A3++(8), A7:A6
  11800878  F75618D2            [!A0] STW     .D2    B4, *B6++(8)
  1180087C  000200E2          .fphead n, l, W, BU, nobr, nosat, 0010000b
  11800880  74600CD3          ||[!A0] STW     .D1    A6, *-A3(0Ch)
  11800884  1BB21802                  ADDSP   .L2X   B5, A6, B4
  11800888  24579004          ||      LDNDW   .D1    *A4++(10h), A9:A8
  1180088C  26219002                  LDNDW   .D1    *-A4(8), B5:B4
  11800890  00000000                  NOP
  11800894  22D07E20            [B0]  BDEC    .S2    loc_11800858, B0  ; XREF OUT: 0x11800858:loc_11800858
  11800898  00000000                  NOP
  1180089C  191292D2            [!A0] ADDSP   .L1X   A16, B4, A5
  118008A0  00CE2003          ||      MPYSP   .M1    A6, A8, A6
  118008A4  039E9802                  MPYSP   .M2X   B4, A6, B5
  118008A8  00EE2403          ||      MPYSP   .M1    A7, A9, A6
  118008AC  00FE1408                  MPYSP   .M1X   A7, B5, A16
  118008B0  A0E103C0            [A0]  ADD     .S1    -1, A0, A0
  118008B4  18C29403                  ADDSP   .L1    A6, A5, A7
  118008B8  00000000                  NOP
  118008BC  64200C02                  LDW     .D1    *-A3(4), A4
  118008C0  00000000                  NOP
  118008C4  18C21C02                  ADDSP   .L1    A6, A7, A4
  118008C8  6E2C                      NOP            2
  118008CA  4792                      MV      .L2X   A4, B4
  118008CC  00600010          ||      RINT
  118008D0  1BB21002                  ADDSP   .L2X   B5, A4, B4
  118008D4  75200C02          ||      STW     .D1    A4, *-A3(4)
  118008D8  453D              ||      STW     .D2    B4, *B6++(8)
  118008DA  6E6C                      NOP            4
  118008DC  200080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  118008E0  18129202                  ADDSP   .L1X   A16, B4, A5
  118008E4  6E4C                      NOP            3
loc_118008E6:
  ; XREF IN: 0x1180084C(Code_Near_Jump)
  118008E6  0AD0                      BNOP    .S1    loc_11800960, 5  ; XREF OUT: 0x11800960:loc_11800960
  118008E8  D80F1402          ||      MV      .L1    A5, A4
loc_118008EC:
  ; XREF IN: 0x11800832(Code_Near_Jump)
  118008EC  7E820002                  STW     .D2    B4, *B14(208h)  ; XREF OUT: 0x1182D710:dword_1182D710
  118008F0  44029802                  LDH     .D1    *A6, A5
  118008F4  4C29                      LDW     .D1    *A6(24h), A4
  118008F6  3C41                      LDW     .D1    *A6(8), A3
  118008F8  6E2C                      NOP            2
  118008FA  80EE                      ADD     .L1    -1, A5, A0
  118008FC  088040EC          .fphead n, l, W, BU, br, nosat, 1100010b
  11800900  7E430002                  STW     .D2    B4, *B14(10Ch)  ; XREF OUT: 0x1182D614:dword_1182D614
  11800904  4414                      STW     .D1    B4, *A4[A0]
  11800906  2706                      MVK     .L2    0, B4
  11800908  3AA9                [!A0] BNOP    .S1    loc_11800948, 5  ; XREF OUT: 0x11800948:loc_11800948
  1180090A  D1FE                      ADD     .L2X   -1, A5, B5
  1180090C  46B2              ||      MV      .L1X   B4, A5
  1180090E  C1EE                      ADD     .L2    -1, B5, B4
  11800910  E70D                      SPLOOPD        4
  11800912  6FDA              ||      MVC     .S2    B4, ILC
  11800914  E62C                      SPMASK         2
  11800916  47B2              ||      MV      .L2X   A4, B5
  11800918  24971003          ||      LDNDW   .D1    *A4++(4), A7:A6
  1180091C  208DC0E7          .fphead n, l, W, BU, br, nosat, 0111110b
  11800920  00200000                  NOP            2
  11800924  64360C04                  LDW     .D1    *A3++(4), A8
  11800928  6E0C                      NOP
  1180092A  C793                      MV      .L2X   A7, B4
  1180092C  C51C                      STW     .D2    B4, *B5++(4)
  1180092E  6E0C                      NOP
  11800930  00CEA003                  MPYSP   .M1    A6, A8, A7
  11800934  6E2C                      NOP            2
  11800936  6E0C                      NOP
  11800938  01404304                  SPKERNEL        34,0
  1180093C  000080E5          .fphead n, l, W, BU, nobr, nosat, 0101100b
  11800940  18E29402          ||      ADDSP   .L1    A7, A5, A5
  11800944  6E6C                      NOP            4
  11800946  C792                      MV      .L2X   A5, B4
loc_11800948:
  ; XREF IN: 0x11800908(Code_Near_Jump)
  11800948  64028C02                  LDW     .D1    *A3, A5
  1180094C  3C00                      LDW     .D1    *A4, A3
  1180094E  6E6C                      NOP            4
  11800950  006E9401                  MPYSP   .M1    A3, A5, A3
  11800954  00400000                  NOP            3
  11800958  18721002                  ADDSP   .L1X   A3, B4, A4
  1180095C  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
loc_11800960:
  ; XREF IN: 0x118008E6(Code_Near_Jump)
  11800960  62A38C00                  BNOP    .S2    B3, 5
