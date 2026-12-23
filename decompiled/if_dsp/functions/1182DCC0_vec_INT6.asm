; ============================================================================
; Function: vec_INT6
; Address:  0x1182DCC0 - 0x1182DCE0 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_INT6:
  1182DCC0  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DCC4  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DCC8  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DCCC  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DCD0  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DCD4  6E2C                      NOP            2
  1182DCD6  6E0C                      NOP
  1182DCD8  00000000                  NOP
  1182DCDC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
