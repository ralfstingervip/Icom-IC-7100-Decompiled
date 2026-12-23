; ============================================================================
; Function: sub_118002D4
; Address:  0x118002D4 - 0x118003C0 (size=236 bytes, chunks=1)
; ============================================================================

sub_118002D4:
  118002D4  2816B001                  MVK     .S1    602Ch, A3
  118002D8  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x1181602C:unk_1181602C
  118002DC  64028C01                  LDW     .D1    *A3, A3
  118002E0  6E630002                  LDW     .D2    *B14(18Ch), B4  ; XREF OUT: 0x1182D694:dword_1182D694
  118002E4  6E4C                      NOP            3
  118002E6  E2B9                      EXTU    .S1    A3, 24, 24, A3
  118002E8  6C658001                  LDW     .D2    *B14(194h), A3  ; XREF OUT: 0x1182D69C:dword_1182D69C
  118002EC  7A9A1400                  CMPEQ   .L2X   B4, A5, B0
  118002F0  20A14A20            [B0]  BNOP    .S1    loc_11800374, 5  ; XREF OUT: 0x11800374:loc_11800374
  118002F4  DB591400                  CMPGTU  .L2X   2, A5, B0
  118002F8  C662              ||      MV      .L1    A5, A3
  118002FA  E689                [B0]  MVK     .L1    0, A3
  118002FC  000040E8          .fphead n, l, W, BU, nobr, nosat, 1000010b
  11800300  38098C01                  INTSPU  .L1    A3, A3
  11800304  58A30003                  MVK     .L1    0, A6
  11800308  68C01D03                  MVKH    .S1    3B800000h, A6
  1180030C  00000000                  NOP
  11800310  00CE8C01                  MPYSP   .M1    A6, A3, A3
  11800314  2A66E602                  MVK     .S2    0FFFFCCCCh, B5
  11800318  AA666602                  MVK     .S2    0FFFFCCCDh, B4
  1180031C  6AFE9F02                  MVKH    .S2    3FFC0000h, B5
  11800320  6A666602                  MVKH    .S2    0CCCC0000h, B4
  11800324  A828DC04                  MVK     .S1    0FFFFB851h, A9
  11800328  B0751003                  MPYSPDP .M1X   A3, B5:B4, A7:A6
  1180032C  285C0F04                  MVK     .S1    1EB8h, A8
  11800330  68CF9F04                  MVKH    .S1    3F9E0000h, A9
  11800334  E8C27504                  MVKH    .S1    0EB850000h, A8
  11800338  00400000                  NOP            3
  1180033C  B0651803                  MPYSPDP .M1    A3, A7:A6, A7:A6
  11800340  00A00000                  NOP            6
  11800344  B0651803                  MPYSPDP .M1    A3, A7:A6, A7:A6
  11800348  00400000                  NOP            3
  1180034C  B0652004                  MPYSPDP .M1    A3, A9:A8, A9:A8
  11800350  00A00000                  NOP            6
  11800354  18031903                  ADDDP   .L1    A9:A8, A7:A6, A7:A6
  11800358  00A00000                  NOP            6
  1180035C  38C11C03                  DPSP    .L1    A7:A6, A6
  11800360  00400000                  NOP            3
  11800364  606E1800                  CMPGTSP .S1    A3, A6, A0
  11800368  D80F98C1            [A0]  MV      .L1    A6, A3
  1180036C  7C658001                  STW     .D2    A3, *B14(194h)  ; XREF OUT: 0x1182D69C:dword_1182D69C
  11800370  7C638002                  STW     .D2    A5, *B14(18Ch)  ; XREF OUT: 0x1182D694:dword_1182D694
loc_11800374:
  ; XREF IN: 0x118002F0(Code_Near_Jump)
  11800374  6E640003                  LDW     .D2    *B14(190h), B6  ; XREF OUT: 0x1182D698:dword_1182D698
  11800378  2A0AD702                  MVK     .S2    0FFFFAE14h, B5
  1180037C  2BD72302                  MVK     .S2    47AEh, B4
  11800380  A83D0A03          ||      MVK     .S1    147Bh, A6
  11800384  EBF79F02                  MVKH    .S2    3FEF0000h, B5
  11800388  A870BD03          ||      MVK     .S1    7AE1h, A7
  1180038C  EB703D02                  MVKH    .S2    7AE10000h, B4
  11800390  68D72303          ||      MVKH    .S1    47AE0000h, A6
  11800394  B3C51002                  MPYSPDP .M2    B6, B5:B4, B5:B4
  11800398  68C29F03          ||      MVKH    .S1    3F840000h, A7
  1180039C  B0651803                  MPYSPDP .M1    A3, A7:A6, A7:A6
  118003A0  00A00000                  NOP            6
  118003A4  18D31003                  ADDDP   .L1X   A7:A6, B5:B4, A7:A6
  118003A8  00A00000                  NOP            6
  118003AC  38C19C01                  DPSP    .L1    A7:A6, A3
  118003B0  00400000                  NOP            3
  118003B4  7C648001                  STW     .D2    A3, *B14(190h)  ; XREF OUT: 0x1182D698:dword_1182D698
  118003B8  008E0C02                  MPYSP   .M1    A4, A3, A4
  118003BC  62A38C00                  BNOP    .S2    B3, 5
