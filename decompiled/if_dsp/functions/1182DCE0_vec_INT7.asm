; ============================================================================
; Function: vec_INT7
; Address:  0x1182DCE0 - 0x1182DD00 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11810D58 (isr_INT7) [Code_Far_Jump]
; ============================================================================

vec_INT7:
  1182DCE0  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DCE4  2AAC0600                  MVK     .S2    0D58h, B0
  1182DCE8  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11810D58:isr_INT7
  1182DCEC  62030000                  B       .S2    B0  ; XREF OUT: 0x11810D58:isr_INT7
  1182DCF0  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DCF4  6E2C                      NOP            2
  1182DCF6  6E0C                      NOP
  1182DCF8  00000000                  NOP
  1182DCFC  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
