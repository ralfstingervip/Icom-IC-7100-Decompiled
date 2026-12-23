; ============================================================================
; Function: sub_11807F04
; Address:  0x11807F04 - 0x11807F8C (size=136 bytes, chunks=1)
; Callees (1):
;   -> 0x11807338 (sub_11807338) [Code_Near_Call]
; ============================================================================

sub_11807F04:
  ; XREF IN: 0x1181691C(Data_Offset), 0x1182B6CC(Data_Offset)
  11807F04  F731                      STW     .D2    B3, *B15--(8)
  11807F06  7785                      STDW    .D2    A11:A10, *B15--(8)
  11807F08  D80F9001                  MV      .L1    A4, A3
  11807F0C  2806B005                  MVK     .S1    600Ch, A11
  11807F10  E8C08805                  MVKH    .S1    11810000h, A11  ; XREF OUT: 0x1181600C:unk_1181600C
  11807F14  6402AC02                  LDW     .D1    *A11, A5
  11807F18  2A523602                  MVK     .S2    6CA4h, B4
  11807F1C  000060E0          .fphead n, l, W, BU, nobr, nosat, 0000011b
  11807F20  EAC00802                  MVKH    .S2    11810000h, B4  ; XREF OUT: 0x11816CA4:unk_11816CA4
  11807F24  6E2C                      NOP            2
  11807F26  5500                      STW     .D2    A5, *B4
  11807F28  7402AC01                  STW     .D1    A3, *A11
  11807F2C  E866                      CMPEQ   .L1    A3, A5, A0
  11807F2E  AAAC                [A0]  BNOP    .S1    loc_11807F84, 5  ; XREF OUT: 0x11807F84:loc_11807F84
  11807F30  58A37C05                  MVK     .L1    -1, A10
  11807F34  09DF1602                  EXTU    .S1    A5, 22, 31, A4
  11807F38  26FF              ||      MVK     .L1    31, A6
  11807F3A  68A7                      CMPEQ   .L1    A5, A6, A0
  11807F3C  00A040E9          .fphead n, l, W, BU, br, nosat, 1001010b
  11807F40  08DF8E0F          ||      EXTU    .S1    A3, 22, 31, A31
  11807F44  234109C0            [A0]  BNOP    .S2    loc_11807F64, 2  ; XREF OUT: 0x11807F64:loc_11807F64
  11807F48  09BF96D2          ||[!A0] EXTU    .S1    A5, 21, 31, A5
  11807F4C  79EA9300          ||      CMPEQ   .L1    A31, A4, A1
  11807F50  40200002          ||      MVK     .D1    1, A4
  11807F54  08BF0ED3            [!A0] EXTU    .S1    A3, 21, 31, A6
  11807F58  78CA14D0            [!A0] CMPEQ   .L1    A6, A5, A0
  11807F5C  58A30090            [!A1] MVK     .L1    0, A0
  11807F60  58A300C2            [A0]  MVK     .L1    0, A4
loc_11807F64:
  ; XREF IN: 0x11807F44(Code_Near_Jump)
  11807F64  107BFE0F                  B       .S1    sub_11807338  ; XREF OUT: 0x11807338:sub_11807338
  11807F68  08BF8E01                  EXTU    .S1    A3, 21, 31, A3
  11807F6C  48188F01                  EXT     .S1    A3, 24, 24, A3
  11807F70  62018601                  ADDKPC  .S2    loc_11807F78, B3, 0  ; XREF OUT: 0x11807F78:loc_11807F78
  11807F74  C791                      MV      .L2X   A3, B4
  11807F76  6E0C                      NOP
loc_11807F78:
  ; XREF IN: 0x11807F70(Code_Near_Jump)
  11807F78  5880AF01                  SUB     .L1    A11, 4, A3
  11807F7C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11807F80  74020C05                  STW     .D1    A10, *A3
loc_11807F84:
  ; XREF IN: 0x11807F2E(Code_Near_Jump)
  11807F84  77C5                      LDDW    .D2    *++B15(8), A11:A10
  11807F86  F771                      LDW     .D2    *++B15(8), B3
  11807F88  6E6C                      NOP            4
  11807F8A  EFA1                      BNOP    .S2    B3, 5
