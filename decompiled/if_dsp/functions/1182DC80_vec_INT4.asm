; ============================================================================
; Function: vec_INT4
; Address:  0x1182DC80 - 0x1182DCA0 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_INT4:
  1182DC80  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DC84  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DC88  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC8C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC90  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DC94  6E2C                      NOP            2
  1182DC96  6E0C                      NOP
  1182DC98  00000000                  NOP
  1182DC9C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
