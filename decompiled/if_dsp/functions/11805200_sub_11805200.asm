; ============================================================================
; Function: sub_11805200
; Address:  0x11805200 - 0x118052B0 (size=176 bytes, chunks=1)
; Callers (1):
;   <- 0x11805348 (sub_118052B0) [Code_Near_Call]
; Callees (5):
;   -> 0x118140C4 (sub_118140C4) [Code_Near_Call]
;   -> 0x11813D00 (sub_11813D00) [Code_Near_Call]
;   -> 0x11813EA4 (sub_11813EA4) [Code_Near_Call]
;   -> 0x11813D00 (sub_11813D00) [Code_Near_Jump]
;   -> 0x1180532C (sub_118052B0) [Code_Near_Jump]
; ============================================================================

sub_11805200:
  ; XREF IN: 0x11805348(Code_Near_Call)
  11805200  F727                      STW     .D2    A15, *B15--(8)
  11805202  7735                      STW     .D2    B10, *B15--(8)
  11805204  F731                      STW     .D2    B3, *B15--(8)
  11805206  7727                      STW     .D2    A14, *B15--(8)
  11805208  7786                      STDW    .D2    A13:A12, *B15--(8)
  1180520A  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180520C  28B4B606                  MVK     .S1    6D68h, A13
  11805210  E8C08806                  MVKH    .S1    11810000h, A13  ; XREF OUT: 0x11816D68:unk_11816D68
  11805214  59A38007                  MVK     .L1    0, A15
  11805218  28800007          ||      MVK     .S1    100h, A14
  1180521C  0000E0E0          .fphead n, l, W, BU, nobr, nosat, 0000111b
  11805220  DB1F3405                  MV      .L2X   A13, B10
  11805224  8831BE07          ||      SET     .S1    A15, 17, 17, A15
  11805228  58A38005                  MVK     .L1    0, A11
  1180522C  A00C2E05                  SHL     .S1    A11, 10h, A10
  11805230  90D41D00                  B       .S1    sub_118140C4  ; XREF OUT: 0x118140C4:sub_118140C4
  11805234  0685                      MV      .L1    A10, A4
  11805236  2706                      MVK     .L2    0, B4
  11805238  8A101202                  SET     .S2    B4, 16, 16, B4
  1180523C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
  11805240  62218101                  ADDKPC  .S2    loc_11805244, B3, 1  ; XREF OUT: 0x11805244:loc_11805244
loc_11805244:
  ; XREF IN: 0x11805240(Code_Near_Jump)
  11805244  10581D00                  B       .S1    sub_11813D00  ; XREF OUT: 0x11813D00:sub_11813D00
  11805248  78E02902                  ADD     .L1    A15, A10, A4
  1180524C  D80F3803                  MV      .L1    A14, A6
  11805250  DA0F2802                  MV      .L2    B10, B4
  11805254  D80F3806                  MV      .L1    A14, A12
loc_11805258:
  ; XREF IN: 0x11805274(Code_Near_Jump)
  11805258  63018801                  ADDKPC  .S2    loc_11805260, B3, 0  ; XREF OUT: 0x11805260:loc_11805260
  1180525C  00000000          ||      NOP
loc_11805260:
  ; XREF IN: 0x11805258(Code_Near_Jump)
  11805260  93881D10                  CALLP   .S2    sub_11813EA4, B3  ; XREF OUT: 0x11813EA4:sub_11813EA4
  11805264  8686              ||      MV      .L1    A13, A4
  11805266  0795              ||      MV      .L2X   A10, B4
  11805268  A0063803          ||      MV      .S1    A14, A6
  1180526C  50800005                  ADDK    .S1    256, A10
  11805270  58E03300                  SUB     .L1    A12, 1, A0
  11805274  10FFFFCF            [A0]  B       .S1    loc_11805258  ; XREF OUT: 0x11805258:loc_11805258
  11805278  10541DC0            [A0]  B       .S1    sub_11813D00  ; XREF OUT: 0x11813D00:sub_11813D00
  1180527C  0C0040E0          .fphead n, l, W, BU, nobr, nosat, 0000010b
  11805280  58E03306                  SUB     .L1    A12, 1, A12
  11805284  78E029C2            [A0]  ADD     .L1    A15, A10, A4
  11805288  D80F38C3            [A0]  MV      .L1    A14, A6
  1180528C  DA0F28C2            [A0]  MV      .L2    B10, B4
  11805290  5820AC05                  ADD     .L1    1, A11, A11
  11805294  D8492C00                  CMPGTU  .L1    2, A11, A0
  11805298  AAB5                [A0]  BNOP    .S1    loc_1180532C, 5  ; XREF OUT: 0x1180532C:loc_1180532C
  1180529A  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180529C  008000E8          .fphead n, l, W, BU, br, nosat, 1000000b
  118052A0  77C6                      LDDW    .D2    *++B15(8), A13:A12
  118052A2  7767                      LDW     .D2    *++B15(8), A14
  118052A4  F771                      LDW     .D2    *++B15(8), B3
  118052A6  7775                      LDW     .D2    *++B15(8), B10
  118052A8  F767                      LDW     .D2    *++B15(8), A15
  118052AA  6E2C                      NOP            2
  118052AC  62A38C00                  BNOP    .S2    B3, 5
