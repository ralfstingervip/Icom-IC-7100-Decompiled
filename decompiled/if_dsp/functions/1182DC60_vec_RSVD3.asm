; ============================================================================
; Function: vec_RSVD3
; Address:  0x1182DC60 - 0x1182DC80 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_RSVD3:
  1182DC60  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DC64  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DC68  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC6C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC70  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DC74  6E2C                      NOP            2
  1182DC76  6E0C                      NOP
  1182DC78  00000000                  NOP
  1182DC7C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
