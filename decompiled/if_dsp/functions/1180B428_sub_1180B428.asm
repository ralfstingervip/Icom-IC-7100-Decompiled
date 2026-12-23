; ============================================================================
; Function: sub_1180B428
; Address:  0x1180B428 - 0x1180B474 (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0x1180F778 (sub_1180F498) [Code_Near_Call]
; Callees (1):
;   -> 0x11813D00 (sub_11813D00) [Code_Near_Call]
; ============================================================================

sub_1180B428:
  ; XREF IN: 0x1180F778(Code_Near_Call)
  1180B428  F731                      STW     .D2    B3, *B15--(8)
  1180B42A  7785                      STDW    .D2    A11:A10, *B15--(8)
  1180B42C  D80F9005                  MV      .L1    A4, A11
  1180B430  64822C05                  LDW     .D1    *A11(10h), A10
  1180B434  6EDF0002                  LDW     .D2    *B14(37Ch), B4  ; XREF OUT: 0x1182D884:dword_1182D884
  1180B438  00600000                  NOP            4
  1180B43C  0000A0E0          .fphead n, l, W, BU, nobr, nosat, 0000101b
  1180B440  7A9A2800                  CMPEQ   .L2X   B4, A10, B0
  1180B444  20A10B20            [B0]  BNOP    .S1    loc_1180B46C, 5  ; XREF OUT: 0x1180B46C:loc_1180B46C
  1180B448  5AA30402                  MVK     .L2    1, B4
  1180B44C  36C22C02                  STB     .D1    B4, *A11(6)
  1180B450  10181100                  B       .S1    sub_11813D00  ; XREF OUT: 0x11813D00:sub_11813D00
  1180B454  C09EAC01                  ADDAD   .D1    A11, 4, A3
  1180B458  62418901                  ADDKPC  .S2    loc_1180B464, B3, 2  ; XREF OUT: 0x1180B464:loc_1180B464
  1180B45C  D90F2802                  MV      .L1    A10, A4
  1180B460  120B              ||      MVK     .S1    8, A6
  1180B462  C791              ||      MV      .L2X   A3, B4
loc_1180B464:
  ; XREF IN: 0x1180B458(Code_Near_Jump)
  1180B464  7CDF0005                  STW     .D2    A10, *B14(37Ch)  ; XREF OUT: 0x1182D884:dword_1182D884
  1180B468  74A22C05                  STW     .D1    A10, *A11(14h)
loc_1180B46C:
  ; XREF IN: 0x1180B444(Code_Near_Jump)
  1180B46C  77C5                      LDDW    .D2    *++B15(8), A11:A10
  1180B46E  F771                      LDW     .D2    *++B15(8), B3
  1180B470  6E6C                      NOP            4
  1180B472  EFA1                      BNOP    .S2    B3, 5
