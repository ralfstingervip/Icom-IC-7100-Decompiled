; ============================================================================
; Function: vec_NMI
; Address:  0x1182DC20 - 0x1182DC40 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_NMI:
  1182DC20  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DC24  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DC28  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC2C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC30  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DC34  6E2C                      NOP            2
  1182DC36  6E0C                      NOP
  1182DC38  00000000                  NOP
  1182DC3C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
