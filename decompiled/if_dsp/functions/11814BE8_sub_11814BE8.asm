; ============================================================================
; Function: sub_11814BE8
; Address:  0x11814BE8 - 0x11814C20 (size=56 bytes, chunks=1)
; Callers (5):
;   <- 0x11814AEC (sub_11814A60) [Code_Near_Call]
;   <- 0x11814B04 (sub_11814A60) [Code_Near_Jump]
;   <- 0x11814B44 (sub_11814A60) [Code_Near_Jump]
;   <- 0x11814B50 (sub_11814A60) [Code_Near_Jump]
;   <- 0x11814B64 (sub_11814A60) [Code_Near_Jump]
; ============================================================================

sub_11814BE8:
  ; XREF IN: 0x11814AEC(Code_Near_Call), 0x11814B04(Code_Near_Jump), 0x11814B44(Code_Near_Jump), 0x11814B50(Code_Near_Jump), 0x11814B64(Code_Near_Jump)
  11814BE8  DA1FBC0F                  MV      .L2X   A15, B31
  11814BEC  E640FC01                  LDW     .D2    *-B31(8), B3
  11814BF0  64813C06                  LDDW    .D1    *-A15(20h), A13:A12
  11814BF4  64A13C05                  LDDW    .D1    *-A15(28h), A11:A10
  11814BF8  E6417C06                  LDDW    .D2    *-B31(10h), B13:B12
  11814BFC  64203C07                  LDW     .D1    *-A15(4), A14
  11814C00  62030C00                  B       .S2    B3
  11814C04  D91F2C02                  MV      .L1X   B11, A4
  11814C08  E7617C05          ||      LDDW    .D2    *-B31(18h), B11:B10
  11814C0C  DB1FBC07          ||      MV      .L2X   A15, B15
  11814C10  6402BC07          ||      LDW     .D1    *A15, A15
  11814C14  00600000                  NOP            4
  11814C18  00000000                  NOP
  11814C1C  00000000                  NOP
