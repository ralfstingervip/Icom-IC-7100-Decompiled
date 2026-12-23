; ============================================================================
; Function: pinit_ctor_7
; Address:  0x11811AC4 - 0x11811AE0 (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0x11815E40 (sub_11815E40) [Code_Near_Call]
; ============================================================================

pinit_ctor_7:
  ; XREF IN: 0x1182DB74(Data_Offset)
  11811AC4  F654BC01                  STW     .D2    B3, *B15--(8)
  11811AC8  286A3D02                  MVK     .S1    7AD4h, A4
  11811ACC  13700810                  CALLP   .S2    sub_11815E40, B3  ; XREF OUT: 0x11815E40:sub_11815E40
  11811AD0  E8C00802          ||      MVKH    .S1    11810000h, A4  ; XREF OUT: 0x11817AD4:unk_11817AD4
  11811AD4  F771                      LDW     .D2    *++B15(8), B3
  11811AD6  EFA1                      BNOP    .S2    B3, 5
  11811AD8  6E0C              ||      NOP
  11811ADA  6E0C              ||      NOP
  11811ADC  001810EC          .fphead p, l, W, BU, nobr, nosat, 1100000b
