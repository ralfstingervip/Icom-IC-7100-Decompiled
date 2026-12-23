; ============================================================================
; Function: vec_INT9
; Address:  0x1182DD20 - 0x1182DD40 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_INT9:
  1182DD20  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DD24  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DD28  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DD2C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DD30  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DD34  6E2C                      NOP            2
  1182DD36  6E0C                      NOP
  1182DD38  00000000                  NOP
  1182DD3C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
