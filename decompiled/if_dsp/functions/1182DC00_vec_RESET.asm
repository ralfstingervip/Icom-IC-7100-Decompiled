; ============================================================================
; Function: vec_RESET
; Address:  0x1182DC00 - 0x1182DC20 (size=32 bytes, chunks=1)
; Callees (1):
;   -> 0x11815D00 (_c_int00) [Code_Far_Jump]
; ============================================================================

vec_RESET:
  ; XREF IN: 0x1181207C(Data_Offset)
  1182DC00  F6303C00                  STW     .D2    B0, *--B15(4)
  1182DC04  2A802E00                  MVK     .S2    5D00h, B0
  1182DC08  EAC00800                  MVKH    .S2    11810000h, B0  ; XREF OUT: 0x11815D00:_c_int00
  1182DC0C  62030000                  B       .S2    B0  ; XREF OUT: 0x11815D00:_c_int00
  1182DC10  E6363C00                  LDW     .D2    *B15++(4), B0
  1182DC14  6E2C                      NOP            2
  1182DC16  6E0C                      NOP
  1182DC18  00000000                  NOP
  1182DC1C  000000E4          .fphead n, l, W, BU, nobr, nosat, 0100000b
