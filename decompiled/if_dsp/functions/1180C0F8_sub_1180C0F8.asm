; ============================================================================
; Function: sub_1180C0F8
; Address:  0x1180C0F8 - 0x1180C1B4 (size=188 bytes, chunks=1)
; Callers (1):
;   <- 0x1180DF50 (sub_1180DAC0) [Code_Near_Call]
; Callees (1):
;   -> 0x1180082C (sub_1180082C) [Code_Near_Call]
; ============================================================================

sub_1180C0F8:
  ; XREF IN: 0x1180DF50(Code_Near_Call)
  1180C0F8  F731                      STW     .D2    B3, *B15--(8)
  1180C0FA  519A                      SUB     .L2X   B4, A4, B5
  1180C0FC  002094ED          .fphead p, l, DW/NDW, W, nobr, nosat, 1101100b
  1180C100  1313              ||      MVK     .S2    16, B6
  1180C102  309A              ||      SUB     .L1X   A4, B4, A3
  1180C104  F71B              ||      MVK     .D2    0, B7
  1180C106  568A              ||      MV      .D1    A4, A20
  1180C108  A8666609          ||      MVK     .S1    0FFFFCCCDh, A18
  1180C10C  FBAA9802                  CMPLT   .L2    B5, B6, B5
  1180C110  6B90A003          ||      MVKH    .S2    41200000h, B7
  1180C114  2988370C          ||      MVK     .S1    6F10h, A24
  1180C118  43808000          ||      MVK     .D2    4, B1
  1180C11C  0F0060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  1180C120  465E              ||      MV      .L1X   B4, A26
  1180C122  566A              ||      MV      .D1    A4, A19
  1180C124  F97A9801                  CMPLT   .L1X   A3, B6, A3
  1180C128  69E61E09          ||      MVKH    .S1    3DCC0000h, A18
  1180C12C  C740              ||      MV      .L2    B1, B2
  1180C12E  8876                      AND     .L1X   A3, B5, A0
  1180C130  E9C0080C          ||      MVKH    .S1    11810000h, A24  ; XREF OUT: 0x11816F10:unk_11816F10
  1180C134  F008C808          ||      MV      .D1    A18, A17
  1180C138  3A6C                [!A0] BNOP    .S1    loc_1180C180, 3  ; XREF OUT: 0x1180C180:loc_1180C180
  1180C13A  C6DB              ||      MV      .L1X   B7, A22
  1180C13C  81B020E9          .fphead n, l, W, BU, br, nosat, 1001001b
  1180C140  F008E00B          ||      MV      .D1    A24, A23
  1180C144  C6BB                      MV      .L1X   B7, A21
  1180C146  463E                      MV      .L1X   B4, A25
loc_1180C148:
  ; XREF IN: 0x1180C174(Code_Near_Jump)
  1180C148  6436D001                  LDW     .D1    *A20++(4), A3
  1180C14C  068C                      MV      .L1    A24, A4
  1180C14E  6E4C                      NOP            3
  1180C150  014E8E01                  MPYSP   .M1    A18, A3, A3
  1180C154  90DDE80F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180C158  62618901                  ADDKPC  .S2    loc_1180C164, B3, 3  ; XREF OUT: 0x1180C164:loc_1180C164
  1180C15C  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
  1180C160  DA1F0C02                  MV      .L2X   A3, B4
loc_1180C164:
  ; XREF IN: 0x1180C158(Code_Near_Jump)
  1180C164  00CE9201                  MPYSP   .M1    A22, A4, A3
  1180C168  00400000                  NOP            3
  1180C16C  7436E801                  STW     .D1    A3, *A26++(4)
  1180C170  5AE00B01                  SUB     .L2    B2, 1, B2
  1180C174  10FDFF6F            [B2]  B       .S1    loc_1180C148  ; XREF OUT: 0x1180C148:loc_1180C148
  1180C178  20811470            [!B2] BNOP    .S1    loc_1180C1B0, 4  ; XREF OUT: 0x1180C1B0:loc_1180C1B0
  1180C17C  00000000                  NOP
loc_1180C180:
  ; XREF IN: 0x1180C138(Code_Near_Jump), 0x1180C1AC(Code_Near_Jump)
  1180C180  6436CC01                  LDW     .D1    *A19++(4), A3
  1180C184  868B                      MV      .L1    A23, A4
  1180C186  6E4C                      NOP            3
  1180C188  012E8E01                  MPYSP   .M1    A17, A3, A3
  1180C18C  90D5E80F          ||      B       .S1    sub_1180082C  ; XREF OUT: 0x1180082C:sub_1180082C
  1180C190  62618601                  ADDKPC  .S2    loc_1180C198, B3, 3  ; XREF OUT: 0x1180C198:loc_1180C198
  1180C194  DA1F0C02                  MV      .L2X   A3, B4
loc_1180C198:
  ; XREF IN: 0x1180C190(Code_Near_Jump)
  1180C198  00AE9201                  MPYSP   .M1    A21, A4, A3
  1180C19C  000040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  1180C1A0  00400000                  NOP            3
  1180C1A4  7436E401                  STW     .D1    A3, *A25++(4)
  1180C1A8  5AE08700                  SUB     .L2    B1, 1, B1
  1180C1AC  20A1F04F            [B1]  BNOP    .S1    loc_1180C180, 5  ; XREF OUT: 0x1180C180:loc_1180C180
loc_1180C1B0:
  ; XREF IN: 0x1180C178(Code_Near_Jump)
  1180C1B0  F771                      LDW     .D2    *++B15(8), B3
  1180C1B2  EFA1                      BNOP    .S2    B3, 5
