; ============================================================================
; Function: sub_1180C040
; Address:  0x1180C040 - 0x1180C0F8 (size=184 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DF48 (sub_1180DAC0) [Code_Near_Call]
; Callees (1):
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180C040:
  ; XREF IN: 0x1180DF48(Code_Near_Call)
  1180C040  F654BC01                  STW     .D2    B3, *B15--(8)
  1180C044  2800B001                  MVK     .S1    6000h, A3
  1180C048  E8C08801                  MVKH    .S1    11810000h, A3  ; XREF OUT: 0x11816000:unk_11816000
  1180C04C  64028C01                  LDW     .D1    *A3, A3
  1180C050  A0898D02                  SHRU    .S1    A3, 0Ch, A5
  1180C054  A2D98C02                  SHRU    .S2X   A3, 6, B5
  1180C058  9ABF9402                  ANDN    .L2X   B5, A5, B5
  1180C05C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  1180C060  5A2F1400                  AND     .L2    1, B5, B0
  1180C064  20A14530            [!B0] BNOP    .S1    loc_1180C0EA, 5  ; XREF OUT: 0x1180C0EA:loc_1180C0EA
  1180C068  F9929001                  SUB     .L1X   B4, A4, A3
  1180C06C  FB921003          ||      SUB     .L2X   A4, B4, B6
  1180C070  41800001          ||      MVK     .D1    4, A2
  1180C074  29703D09          ||      MVK     .S1    7AE0h, A18
  1180C078  9312              ||      MVK     .S2    16, B5
  1180C07A  9313                      MVK     .S2    16, B7
  1180C07C  002000E8          .fphead n, l, W, BU, nobr, nosat, 1000000b
  1180C080  467A              ||      MV      .L1X   B4, A19
  1180C082  5621              ||      MV      .D1    A2, A1
  1180C084  E9C00809          ||      MVKH    .S1    11810000h, A18  ; XREF OUT: 0x11817AE0:unk_11817AE0
  1180C088  4716              ||      MV      .L2X   A4, B8
  1180C08A  469A                      MV      .L1X   B4, A20
  1180C08C  FBB88C02          ||      CMPGT   .L2X   B5, A3, B5
  1180C090  A006C808          ||      MV      .S1    A18, A17
  1180C094  FBCA1C02                  CMPLT   .L2    B6, B7, B4
  1180C098  4FF2              ||      MV      .S2X   A4, B7
  1180C09A  09A6                      AND     .L2    B5, B4, B0
  1180C09C  2300A0E8          .fphead n, l, W, BU, nobr, nosat, 1000101b
  1180C0A0  20A10A30            [!B0] BNOP    .S1    loc_1180C0C8, 5  ; XREF OUT: 0x1180C0C8:loc_1180C0C8
loc_1180C0A4:
  ; XREF IN: 0x1180C0BC(Code_Near_Jump)
  1180C0A4  90F1E80F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180C0A8  E6362002                  LDW     .D2    *B8++(4), B4
  1180C0AC  62418501                  ADDKPC  .S2    loc_1180C0B4, B3, 2  ; XREF OUT: 0x1180C0B4:loc_1180C0B4
  1180C0B0  D80F4802                  MV      .L1    A18, A4
loc_1180C0B4:
  ; XREF IN: 0x1180C0AC(Code_Near_Jump)
  1180C0B4  74365002                  STW     .D1    A4, *A20++(4)
  1180C0B8  58E00B01                  SUB     .L1    A2, 1, A2
  1180C0BC  900000A0            [A2]  B       .S1    loc_1180C0A4  ; XREF OUT: 0x1180C0A4:loc_1180C0A4
  1180C0C0  20810DB0            [!A2] BNOP    .S1    loc_1180C0F4, 4  ; XREF OUT: 0x1180C0F4:loc_1180C0F4
  1180C0C4  00000000                  NOP
loc_1180C0C8:
  ; XREF IN: 0x1180C0A0(Code_Near_Jump), 0x1180C0E0(Code_Near_Jump)
  1180C0C8  90EDE80F                  B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180C0CC  E6361C02                  LDW     .D2    *B7++(4), B4
  1180C0D0  62418601                  ADDKPC  .S2    loc_1180C0D8, B3, 2  ; XREF OUT: 0x1180C0D8:loc_1180C0D8
  1180C0D4  D80F4402                  MV      .L1    A17, A4
loc_1180C0D8:
  ; XREF IN: 0x1180C0D0(Code_Near_Jump)
  1180C0D8  74364C02                  STW     .D1    A4, *A19++(4)
  1180C0DC  58E08700                  SUB     .L1    A1, 1, A1
  1180C0E0  10FDFF8F            [A1]  B       .S1    loc_1180C0C8  ; XREF OUT: 0x1180C0C8:loc_1180C0C8
  1180C0E4  20810A90            [!A1] BNOP    .S1    loc_1180C0F4, 4  ; XREF OUT: 0x1180C0F4:loc_1180C0F4
  1180C0E8  6E0C                      NOP
loc_1180C0EA:
  ; XREF IN: 0x1180C064(Code_Near_Jump)
  1180C0EA  7C00                      LDNDW   .D1    *A4, A7:A6
  1180C0EC  7500                      STNDW   .D2    A7:A6, *B4
  1180C0EE  5C08                      LDNDW   .D1    *A4(10h), A5:A4
  1180C0F0  F4239002                  STNDW   .D2    A5:A4, *B4(8)
loc_1180C0F4:
  ; XREF IN: 0x1180C0C0(Code_Near_Jump), 0x1180C0E4(Code_Near_Jump)
  1180C0F4  F771                      LDW     .D2    *++B15(8), B3
  1180C0F6  EFA1                      BNOP    .S2    B3, 5
