; ============================================================================
; Function: _args_main
; Address:  0x11815E80 - 0x11815EC0 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x11815D44 (_c_int00) [Code_Near_Call]
; Callees (1):
;   -> 0x118145E0 (main) [Code_Near_Jump]
; ============================================================================

_args_main:
  ; XREF IN: 0x11815D44(Code_Near_Call), 0x11815D3C(Data_Offset)
  11815E80  A8FFFF02                  MVK     .S1    0FFFFFFFFh, A5
  11815E84  E9FFFF02                  MVKH    .S1    0FFFF0000h, A5
  11815E88  2AF0A202          ||      MVK     .S2    45E0h, B5
  11815E8C  EBC08802                  MVKH    .S2    11810000h, B5  ; XREF OUT: 0x118145E0:main
  11815E90  27FE              ||      MVK     .L2    31, B4
  11815E92  E996                      CMPEQ   .L2X   B4, A5, B0
  11815E94  C662              ||      MV      .L1    A5, A3
  11815E96  EF02              ||      BNOP    .S2    B5, 0  ; XREF OUT: 0x118145E0:main
  11815E98  65020C32            [!B0] LDW     .D1    *A3, A4
  11815E9C  000600E6          .fphead n, l, W, BU, nobr, nosat, 0110000b
  11815EA0  58A30002          ||      MVK     .L1    0, A4
  11815EA4  58A38001                  MVK     .L1    0, A3
  11815EA8  58809431            [!B0] ADD     .L1    4, A5, A3
  11815EAC  00000000                  NOP
  11815EB0  DA1F0C02                  MV      .L2X   A3, B4
  11815EB4  00000000                  NOP
  11815EB8  00000000                  NOP
  11815EBC  00000000                  NOP
