; ============================================================================
; Function: sub_11804F74
; Address:  0x11804F74 - 0x11804FA4 (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0x11815F20 (sub_11815F20) [Code_Near_Call]
; ============================================================================

sub_11804F74:
  ; XREF IN: 0x11817ADC(Data_Offset), 0x1182BC80(Data_Offset)
  11804F74  F731                      STW     .D2    B3, *B15--(8)
  11804F76  4602                      MV      .L1    A4, A0
  11804F78  3AA7                [!A0] BNOP    .S1    loc_11804F98, 5  ; XREF OUT: 0x11804F98:loc_11804F98
  11804F7A  A605                      MVK     .L1    0, A3
  11804F7C  00A080EE          .fphead n, l, W, BU, br, nosat, 1110100b
  11804F80  5A2F1000          ||      AND     .L2    1, B4, B0
  11804F84  75228001                  STW     .D1    A3, *A0(4)
  11804F88  10040030          ||[!B0] B       .S1    loc_11804FA0  ; XREF OUT: 0x11804FA0:loc_11804FA0
  11804F8C  E652BC31            [!B0] LDW     .D2    *++B15(8), B3
  11804F90  10F42100                  B       .S1    sub_11815F20  ; XREF OUT: 0x11815F20:sub_11815F20
  11804F94  62818601                  ADDKPC  .S2    loc_11804F98, B3, 4  ; XREF OUT: 0x11804F98:loc_11804F98
loc_11804F98:
  ; XREF IN: 0x11804F78(Code_Near_Jump), 0x11804F94(Code_Near_Jump)
  11804F98  E652BC01                  LDW     .D2    *++B15(8), B3
  11804F9C  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
loc_11804FA0:
  ; XREF IN: 0x11804F88(Code_Near_Jump)
  11804FA0  62A38C00                  BNOP    .S2    B3, 5
