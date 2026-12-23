; ============================================================================
; Function: vec_RSVD2
; Address:  0x1182DC40 - 0x1182DC60 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815FE0 (isr_default) [Code_Far_Jump]
; ============================================================================

vec_RSVD2:
  1182DC40  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DC44  2AF02F00                  MVK     .S2    5FE0h, B0
  1182DC48  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC4C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815FE0:isr_default
  1182DC50  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DC54  6E2C                      NOP            2
  1182DC56  6E0C                      NOP
  1182DC58  00000000                  NOP
  1182DC5C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
