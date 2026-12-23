; ============================================================================
; Function: sub_1180B474
; Address:  0x1180B474 - 0x1180B4B0 (size=60 bytes, chunks=1)
; ============================================================================

sub_1180B474:
  1180B474  28883702                  MVK     .S1    6F10h, A4
  1180B478  E8C00802                  MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11816F10:unk_11816F10
  1180B47C  010020E3          .fphead n, l, W, BU, nobr, nosat, 0011001b
  1180B480  3C02                      LDH     .D1    *A4, A3
  1180B482  3382                      MVK     .S2    36, B4
  1180B484  4192                      ADD     .L2X   B4, A4, B4
  1180B486  2707                      MVK     .L2    0, B6
  1180B488  A706                      MVK     .L2    0, B5
  1180B48A  A611                      CMPLT   .L1    0, A3, A0
  1180B48C  CE81              ||      MV      .S1    A3, A4
  1180B48E  FA25                [!A0] BNOP    .S1    loc_1180B4AE, 1  ; XREF OUT: 0x1180B4AE:loc_1180B4AE
  1180B490  E40290C1          ||[A0]  LDW     .D2    *B4, A3
  1180B494  A21390C6            [A0]  MVC     .S2    A4, ILC
  1180B498  D81F98C2            [A0]  MV      .L1X   B6, A5
  1180B49C  A080E3E1          .fphead n, l, W, HU, br, nosat, 0001111b
  1180B4A0  6E2C                      NOP            2
  1180B4A2  660C                      SPLOOP         1
  1180B4A4  D81F1402          ||      MV      .L1X   B5, A4
  1180B4A8  74378C02                  STNDW   .D1    A5:A4, *A3++(8)
  1180B4AC  671C                      SPKERNEL        1,0
loc_1180B4AE:
  ; XREF IN: 0x1180B48E(Code_Near_Jump)
  1180B4AE  EFA1                      BNOP    .S2    B3, 5
