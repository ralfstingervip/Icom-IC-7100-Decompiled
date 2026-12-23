; ============================================================================
; Function: sub_11813A88
; Address:  0x11813A88 - 0x11813AEC (size=100 bytes, chunks=1)
; Callees (1):
;   -> 0x11813938 (sub_11813938) [Code_Near_Call]
; ============================================================================

sub_11813A88:
  11813A88  F694BC01                  STW     .D2    B3, *B15--(10h)
  11813A8C  45AC                      STW     .D2    A8, *-B15(4)
  11813A8E  3DAC                      LDW     .D2    *-B15(4), A7
  11813A90  2626                      MVK     .L1    1, A4
  11813A92  6E4C                      NOP            3
  11813A94  E06C9001                  SHL     .S1    A4, A3, A3
  11813A98  F442BC01                  STW     .D2    A3, *B15(8)
  11813A9C  000000E3          .fphead n, l, W, BU, nobr, nosat, 0011000b
  11813AA0  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813AA4  C7B1                      MV      .L2X   A3, B5
  11813AA6  6E4C                      NOP            3
  11813AA8  52340802                  ADDK    .S2    4200, B4
  11813AAC  4D10                      LDW     .D2    *B4, B4
  11813AAE  6E6C                      NOP            4
  11813AB0  7AAF1000                  AND     .L2    B5, B4, B0
  11813AB4  10080020            [B0]  B       .S1    loc_11813AE0  ; XREF OUT: 0x11813AE0:loc_11813AE0
  11813AB8  00800000                  NOP            5
  11813ABC  000040E1          .fphead n, l, W, BU, nobr, nosat, 0001010b
loc_11813AC0:
  ; XREF IN: 0x11813AD0(Code_Near_Jump)
  11813AC0  00000000                  NOP
  11813AC4  6E560102                  LDW     .D2    *B14(558h), B4  ; XREF OUT: 0x1182DA60:pEDMA3CC_REGS
  11813AC8  52340802                  ADDK    .S2    4200, B4
  11813ACC  4D10                      LDW     .D2    *B4, B4
  11813ACE  09A6                      AND     .L2    B5, B4, B0
  11813AD0  10000030            [!B0] B       .S1    loc_11813AC0  ; XREF OUT: 0x11813AC0:loc_11813AC0
  11813AD4  6E8C                      NOP            5
  11813AD6  6E0C              ||      NOP
  11813AD8  00000000          ||      NOP
  11813ADC  000C10E5          .fphead p, l, W, BU, nobr, nosat, 0101000b
loc_11813AE0:
  ; XREF IN: 0x11813AB4(Code_Near_Jump)
  11813AE0  9BE5                      CALLP   .S2    sub_11813938, B3  ; XREF OUT: 0x11813938:sub_11813938
  11813AE2  4DAC              ||      LDW     .D2    *-B15(4), A8
  11813AE4  E692BC01                  LDW     .D2    *++B15(10h), B3
  11813AE8  6E6C                      NOP            4
  11813AEA  EFA1                      BNOP    .S2    B3, 5
