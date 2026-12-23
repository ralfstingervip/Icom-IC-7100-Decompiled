; ============================================================================
; Function: sub_11810CC4
; Address:  0x11810CC4 - 0x11810D00 (size=60 bytes, chunks=1)
; ============================================================================

sub_11810CC4:
  11810CC4  4602                      MV      .L1    A4, A0
  11810CC6  4EF2              ||      MV      .S1X   B4, A7
  11810CC8  7AA7                [!A0] BNOP    .S1    loc_11810CFA, 5  ; XREF OUT: 0x11810CFA:loc_11810CFA
  11810CCA  664A              ||[!A0] MVK     .L1    0, A4
  11810CCC  64020002                  LDW     .D1    *A0, A4
  11810CD0  D80A9800                  CMPLT   .L1    0, A6, A1
  11810CD4  20A11D90            [!A1] BNOP    .S1    loc_11810CFA, 5  ; XREF OUT: 0x11810CFA:loc_11810CFA
  11810CD8  58800004                  ADD     .L1    4, A0, A8
  11810CDC  1480C0E0          .fphead n, l, W, BU, br, nosat, 0000110b
  11810CE0  DA1F1800                  MV      .L2X   A6, B0
loc_11810CE4:
  ; XREF IN: 0x11810CF0(Code_Near_Jump)
  11810CE4  6436A002                  LDW     .D1    *A8++(4), A5
  11810CE8  01EE9001                  MPYSP   .M1    A7, A4, A3
  11810CEC  5AE00300          ||      SUB     .L2    B0, 1, B0
  11810CF0  20410220            [B0]  BNOP    .S1    loc_11810CE4, 2  ; XREF OUT: 0x11810CE4:loc_11810CE4
  11810CF4  18A20C02                  ADDSP   .L1    A5, A3, A4
  11810CF8  6E2C                      NOP            2
loc_11810CFA:
  ; XREF IN: 0x11810CC8(Code_Near_Jump), 0x11810CD4(Code_Near_Jump)
  11810CFA  EFA1                      BNOP    .S2    B3, 5
  11810CFC  000000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
