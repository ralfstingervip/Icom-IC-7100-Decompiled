; ============================================================================
; Function: sub_11800AAC
; Address:  0x11800AAC - 0x11800AEC (size=64 bytes, chunks=1)
; Callees (1):
;   -> 0x118004D8 (sub_118004D8) [Code_Near_Call]
; ============================================================================

sub_11800AAC:
  11800AAC  F694BC01                  STW     .D2    B3, *B15--(10h)
  11800AB0  DA0F1000                  MV      .L2    B4, B0
  11800AB4  20A12230            [!B0] BNOP    .S1    loc_11800AE4, 5  ; XREF OUT: 0x11800AE4:loc_11800AE4
  11800AB8  E6020002                  LDW     .D2    *B0, B4
  11800ABC  0480F0E0          .fphead p, l, W, BU, br, nosat, 0000111b
  11800AC0  F6223C02                  STW     .D2    B4, *B15(4)
  11800AC4  E6220002                  LDW     .D2    *B0(4), B4
  11800AC8  F6423C02                  STW     .D2    B4, *B15(8)
  11800ACC  C6820002                  LDH     .D2    *B0(8), B4
  11800AD0  D6C23C02                  STH     .D2    B4, *B15(0Ch)
  11800AD4  1043FF0F                  B       .S1    sub_118004D8  ; XREF OUT: 0x118004D8:sub_118004D8
  11800AD8  5A803C02                  ADD     .L2    4, B15, B4
  11800ADC  000010E0          .fphead p, l, W, BU, nobr, nosat, 0000000b
  11800AE0  62618101                  ADDKPC  .S2    loc_11800AE4, B3, 3  ; XREF OUT: 0x11800AE4:loc_11800AE4
loc_11800AE4:
  ; XREF IN: 0x11800AB4(Code_Near_Jump), 0x11800AE0(Code_Near_Jump)
  11800AE4  E692BC01                  LDW     .D2    *++B15(10h), B3
  11800AE8  6E6C                      NOP            4
  11800AEA  EFA1                      BNOP    .S2    B3, 5
