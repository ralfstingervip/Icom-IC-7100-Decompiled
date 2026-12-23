; ============================================================================
; Function: sub_1180540C
; Address:  0x1180540C - 0x11805544 (size=312 bytes, chunks=1)
; Callers (1):
;   <- 0x1180558C (sub_11805544) [Code_Near_Call]
; Callees (1):
;   -> 0x11804748 (sub_11804748) [Code_Near_Call]
; ============================================================================

sub_1180540C:
  ; XREF IN: 0x1180558C(Code_Near_Call)
  1180540C  F731                      STW     .D2    B3, *B15--(8)
  1180540E  4672                      MV      .L1X   B4, A3
  11805410  0C8A                      LDB     .D1    *A4(0Ch), A0
  11805412  2AAC                [A0]  BNOP    .S1    loc_11805460, 5  ; XREF OUT: 0x11805460:loc_11805460
  11805414  6E280002                  LDW     .D2    *B14(0A0h), B4  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  11805418  76021102                  STW     .D1    B4, *A4(20h)
  1180541C  008031E3          .fphead p, l, W, HU, br, nosat, 0011001b
  11805420  280E3003                  MVK     .S1    601Ch, A6
  11805424  E8C00803                  MVKH    .S1    11810000h, A6  ; XREF OUT: 0x1181601C:unk_1181601C
  11805428  5C01                      LDW     .D1    *A6, A5
  1180542A  6E6C                      NOP            4
  1180542C  54C0                      STW     .D1    A5, *A4(18h)
  1180542E  139A                      MVK     .S2    28, B4
  11805430  FAD21002                  SUB     .L2X   A6, B4, B4
  11805434  5D00                      LDW     .D2    *B4, A5
  11805436  6E6C                      NOP            4
  11805438  083F9702                  EXTU    .S1    A5, 25, 31, A5
  1180543C  000080E5          .fphead n, l, W, BU, nobr, nosat, 0101100b
  11805440  34829302                  STB     .D1    A5, *A4(1Ch)
  11805444  E4029002                  LDW     .D2    *B4, A5
  11805448  081F9702                  EXTU    .S1    A5, 24, 31, A5
  1180544C  34A29302                  STB     .D1    A5, *A4(1Dh)
  11805450  4D18                      LDW     .D2    *B4(20h), B4
  11805452  430E                      SHRU    .S2    B4, 8, B4
  11805454  36C21302                  STB     .D1    B4, *A4(1Eh)
  11805458  A626                      MVK     .L1    1, A5
  1180545A  548A                      STB     .D1    A5, *A4(0Ch)
  1180545C  000010EA          .fphead p, l, W, BU, nobr, nosat, 1010000b
loc_11805460:
  ; XREF IN: 0x11805412(Code_Near_Jump)
  11805460  58098C01                  INTSP   .L1    A3, A3
  11805464  6E4C                      NOP            3
  11805466  3400                      STW     .D1    A3, *A4
  11805468  59A38004                  MVK     .L1    0, A9
  1180546C  28000004          ||      MVK     .S1    0, A8
  11805470  88BDA604                  SET     .S1    A9, 21, 29, A9
  11805474  B0652003                  MPYSPDP .M1    A3, A9:A8, A7:A6
  11805478  2706                      MVK     .L2    0, B4
  1180547A  A706                      MVK     .L2    0, B5
  1180547C  000040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11805480  EA16A002                  MVKH    .S2    402D0000h, B5
  11805484  2A33B303                  MVK     .S2    6666h, B7
  11805488  2A333303                  MVK     .S2    6666h, B6
  1180548C  6A03A003                  MVKH    .S2    40060000h, B7
  11805490  6A333303                  MVKH    .S2    66660000h, B6
  11805494  1A931802                  ADDDP   .L2X   B5:B4, A7:A6, B5:B4
  11805498  00A00000                  NOP            6
  1180549C  1AC31002                  ADDDP   .L2    B7:B6, B5:B4, B5:B4
  118054A0  00A00000                  NOP            6
  118054A4  3A811402                  DPSP    .L2    B5:B4, B4
  118054A8  6E4C                      NOP            3
  118054AA  4410                      STW     .D1    B4, *A4
  118054AC  2804B001                  MVK     .S1    6008h, A3
  118054B0  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816008:unk_11816008
  118054B4  64028C02                  LDW     .D1    *A3, A5
  118054B8  6E6C                      NOP            4
  118054BA  820A                      EXTU    .S1    A5, 8, 31, A0
  118054BC  000080E8          .fphead n, l, W, BU, nobr, nosat, 1000100b
  118054C0  A20010C2            [A0]  SPDP    .S2    B4, B5:B4
  118054C4  00200000                  NOP            2
  118054C8  181311C3            [A0]  ADDDP   .L1X   A9:A8, B5:B4, A7:A6
  118054CC  00A00000                  NOP            6
  118054D0  38C19CC2            [A0]  DPSP    .L1    A7:A6, A5
  118054D4  00400000                  NOP            3
  118054D8  740290C2            [A0]  STW     .D1    A5, *A4
  118054DC  28B08402                  MVK     .S1    960h, A5
  118054E0  74A29002                  STW     .D1    A5, *A4(14h)
  118054E4  AA4C3002                  MVK     .S2    6099h, B4
  118054E8  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816099:unk_11816099
  118054EC  5D12                      LDBU    .D2    *B4, B5
  118054EE  6E6C                      NOP            4
  118054F0  DA2F9402                  OR      .L2    1, B5, B5
  118054F4  B6029002                  STB     .D2    B5, *B4
  118054F8  C05D0C03                  SUBAW   .D1    A3, 2, A6
  118054FC  000000E1          .fphead n, l, W, BU, nobr, nosat, 0001000b
  11805500  3C01                      LDW     .D1    *A6, A3
  11805502  6E6C                      NOP            4
  11805504  88E88C01                  SET     .S1    A3, 7, 8, A3
  11805508  3401                      STW     .D1    A3, *A6
  1180550A  5C09                      LDW     .D1    *A6(20h), A5
  1180550C  C09E9801                  ADDAD   .D1    A6, 4, A3
  11805510  00400000                  NOP            3
  11805514  C80F9502                  CLR     .S1    A5, 8, 15, A5
  11805518  88CE9502                  SET     .S1    A5, 14, 14, A5
  1180551C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  11805520  74028C02                  STW     .D1    A5, *A3
  11805524  1045FE0F                  B       .S1    sub_11804748  ; XREF OUT: 0x11804748:sub_11804748
  11805528  5AA30402                  MVK     .L2    1, B4
  1180552C  62618401                  ADDKPC  .S2    loc_11805530, B3, 3  ; XREF OUT: 0x11805530:loc_11805530
loc_11805530:
  ; XREF IN: 0x1180552C(Code_Near_Jump)
  11805530  289AA701                  MVK     .S1    4F34h, A3
  11805534  68C08801                  MVKH    .S1    11800000h, A3  ; XREF OUT: 0x11804F34:sub_11804F34
  11805538  7C288001                  STW     .D2    A3, *B14(0A0h)  ; XREF OUT: 0x1182D5A8:off_1182D5A8
  1180553C  E652BC01                  LDW     .D2    *++B15(8), B3
  11805540  6E6C                      NOP            4
  11805542  EFA1                      BNOP    .S2    B3, 5
